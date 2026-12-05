El desbalanceo de clases de la clase objetivo aparece cuando unas clases tienen muchas más observaciones que otras.

Por ejemplo, si queremos predecir si una reserva se cancelará y tenemos:

|Clase|Reservas|Proporción|
|---|---|---|
|No cancelada — mayoritaria|900|90 %|
|Cancelada — minoritaria|100|10 %|
Bajo estas circunstancias , el modelo puede favorecer a la clase mayoritaria. El motivo es que, durante el entrenamiento, normalmente cada observación contribuye al error que el modelo intenta minimizar. Como hay muchas más reservas en este caso no canceladas, sus errores pueden tener más peso sobre el error total . Además , el modelo dispone de menos ejemplos para aprender los patrones de las cancelaciones.

Esto puede llevar al modelo a predecir "no cancelada" con demasiada frecuencia. Como consecuencia, puede tener un accuracy alto y detectar muy pocos casos de la clase minoritaria.

En este ejemplo, un modelo que siempre diga "no cancelada":

* Tiene un accuracy del 90%: acierta las 900 reservas no canceladas.
* Un recall de cancelaciones del 0%: no detecta ninguna de las 100 cancelaciones.

Por eso debemos observar la matriz de confusión y las métricas por clase.

Favorecer la clase mayoritaria puede conducir (aunque no siempre) a sobreajuste. El sobreajuste ocurre cuando el modelo aprende particularidades del entrenamiento que no generalizan a datos nuevos.

> **El desbalanceo puede sesgar las predicciones hacia la clase mayoritaria y dificultar el aprendizaje y la detección de la clase minoritaria.**

El efecto depende también del número absoluto de ejemplos, de lo bien que se distingan las clases y del modelo; **tener clases desbalanceadas no garantiza que el modelo vaya a funcionar mal**.

Para mitigar los efectos del desbalanceo, tenemos dos técnicas principales:

* Dar mas peso a la clase minoritaria
* Modificar el número de ejemplos mediante remuestreo (submuestreo o sobremuestreo) para equilibrar el número de muestras.

## Dar Más Peso a la Clase Minoritaria

Con esta técnica, mantenemos las 1000 observaciones pero hacemos que cada ejemplo de cancelación tenga mayor influencia en el entrenamiento.

Por ejemplo:
* No Cancelada: w = 1
* Cancelada: w = 9

El peso total de cada clase, sería el mismo: 900 x 1 = 100 x 9 = 900
Así, los errores en las cancelaciones dejan de estar diluidos por la abundancia de reservas no canceladas.

Esto cambia la importancia de las observaciones pero no crea ni elimina filas.

Los pesos de clase permiten dar más importancia a unas clases durante el entrenamiento , sin eliminar ni añadir observaciones.

Muchos clasificadores de scikit-learn ofrecen el parámetro **class_weight** 

Tenemos tres opciones para hacer esto:

* **Pesos Automáticos**
La opción 'balanced' que asigna mayor peso a las clases menos frecuentes. Normalmente, de manera inversamente proporcional a las frecuencias de las clases. Cuanto más rara es la clase, más peso obtiene:

![[Pasted image 20261126204712.png|181]]

Donde N es el número total de observaciones, K es el número de clases y nj son las observaciones de la clase j.

Con **900 ejemplos de clase 0 y 100 de clase 1**:

| Clase | Observaciones | Peso por observación        |
| ----- | ------------- | --------------------------- |
| 0     | 900           | 1000/(2 x 900 =(approx)0,56 |
| 1     | 100           | 1000/(2 x100)=5             |

Cada ejemplo de clase 1 recibe **9 veces el peso** de uno de clase 0. Así, ambas clases tienen el mismo peso total.

* ***Pesos Manuales**

Usamos un diccionario

`class_weight={0: 1, 1: 3}`

Significa que **cada observación de clase 1 pesa tres veces lo que una de clase 0**. Para una misma pérdida individual, su contribución al entrenamiento será triple.

* ***Elegir los Pesos por Validación (Ajuste de Hiperparámetros)***

Podemos comparar distintos pesos y seleccionar los que mejor funcionen para nuestra métrica. Dar más peso a la minoritaria puede aumentar su detección, pero también generar más falsos 
positivos; **un peso mayor no garantiza un modelo mejor**.


Ejemplo: class_weight

```
lr = LogisticRegression(class_weight='balanced')  # Pesos automáticos
lr = LogisticRegression(class_weight={0: 1, 1: 3})  # Pesos manuales
```

y para un ajuste de pesos por hiperparámetros:

```
param_distributions = {
    'class_weight': [
        'balanced',
        {0: 1, 1: 2},
        {0: 1, 1: 3},
        {0: 1, 1: 5}
    ]
}

search = RandomizedSearchCV(
    LogisticRegression(),
    param_distributions,
    n_iter=4,
    cv=kf,
    scoring='balanced_accuracy'
)
```



## Undersampling/Oversampling

Esta técnica se basa en la modificación del número de observaciones del dataset de entrenamiento. 

Podemos hacer esto de dos maneras:

### Submuestreo (undersampling): Reducir la mayoritaria

Seleccionamos una parte de las observaciones y descartamos el resto para ese entrenamiento. La clase minoritoria se mantiene.

Por ejemplo, de **900 no canceladas y 100 canceladas**, pasamos a **100 y 100**.

Las ventajas : Tenemos menos datos y el entrenamiento generalmente será más rapido.
Las desventajas: Podemos eliminar información útil de la clase mayoritaria.

En el submuestreo aletorio, las observaciones que conservamos se eligen al azar

![[Pasted image 20261126214218.png]]

### Sobremuestreo (oversampling): Aumentar la mayoritaria

En el ejemplo de la diapositiva, duplicamos observaciones de la clase minoritaria. La mayoritaria se mantiene.

De **900 no canceladas y 100 canceladas**, podemos pasar a **900 y 900**. Las 800 filas añadidas son repeticiones de las 100 cancelaciones originales.

Las ventajas: Conservamos todas las observaciones originales
Las desventajas: Las copias no aportan información nueva y pueden facilitar el sobreajuste, además aumenta el tamaño del entrenamiento (en tiempo y entonces en coste)

En el **sobremuestreo aleatorio**, elegimos al azar qué observaciones minoritarias repetir


> [!**No es obligatorio igualar las clases:** podemos probar distintas proporciones mediante validación. Y el remuestreo debe hacerse **solo en entrenamiento, dentro de cada partición de validación cruzada**, manteniendo validación y test sin remuestrear. Los datos de validación y test deben mantener su proporción original.
> 

![[Pasted image 20261126214240.png]]



### SMOTE

**SMOTE es una técnica de sobremuestreo que crea ejemplos sintéticos de la clase minoritaria**, en lugar de repetir filas existentes.

La idea es que, si dos observaciones de esa clase son cercanas, podemos generar una nueva observación **entre ellas**.

El procedimiento es:

- Selecciona una observación de la clase minoritaria.
- Busca sus vecinos más cercanos **de esa misma clase**.
- Elige uno de esos vecinos.
- Crea un punto en una posición aleatoria del segmento que los une.


Matemáticamente:

![[Pasted image 20261126214745.png]]
**Ejemplo:** dos observaciones minoritarias tienen estos valores para dos variables numéricas:

| Observación               | Variable 1 | Variable 2 |
| ------------------------- | ---------- | ---------- |
| A                         | 10         | 100        |
| B                         | 20         | 200        |
| Sintética, con lambda=0,3 | 13         | 130        |

Se utiliza **el mismo (lambda)**  para todas las variables** de esa nueva observación. Su etiqueta sigue siendo la clase minoritaria. No tiene por qué quedar exactamente en el punto medio.

![[Pasted image 20261126215043.png]]

En el dibujo:

- **Cuadrados:** observaciones de la clase mayoritaria.
- **Puntos negros:** observaciones originales de la minoritaria.
- **Puntos rojos:** observaciones sintéticas generadas entre puntos negros.

Esto da más presencia a la clase minoritaria, pero **no añade observaciones reales nuevas ni garantiza mejores resultados**. En el dibujo se aprecia un riesgo: algunos segmentos atraviesan zonas con cuadrados, por lo que pueden generarse ejemplos sintéticos en regiones donde ambas clases se mezclan.

SMOTE utiliza distancias: las escalas de las variables importan, y las variables categóricas requieren un tratamiento específico. Además, debe aplicarse **solo al entrenamiento, dentro de cada partición de validación cruzada**.

![[Pasted image 20261126215218.png]]

**Suele funcionar bien cuando:**

- Las muestras minoritarias forman **zonas compactas**, separadas de la clase mayoritaria.
- Las variables son **numéricas y continuas**.

**Puede funcionar mal cuando:**

- Hay **ruido o valores atípicos (_outliers_)**: puede amplificar su efecto.
- Las clases **se solapan**: puede crear puntos sintéticos dentro de zonas dominadas por la clase mayoritaria.
- Hay **variables categóricas** —que requieren un tratamiento específico— o muchas dimensiones, donde las distancias pueden perder capacidad para distinguir vecinos.
- Hay **muy pocas muestras de la clase minoritaria**.

## La biblioteca imblearn

La biblioteca imblearn nos ofrece herramientas para equilibrar clases. El Pipeline de scikit-learn no admite directamente pasos de remuestreo que modifiquen simultaneamente las observaciones X y sus etiquetas y.

Para incorporar estos pasos debemos usar el Pipeline de imblearn. Esto aplica el remuestreo unicamente al entrenamiento , no a validación ni a test tal y como necesitamos.

> El escalado y la imputación si se aplican a validación y a test utilizando los parámetros aprendidos en entrenamiento.Lo que se aplica exclusivamente al entrenamiento es el **remuestreo**

Este es un ejemplo de Submuestreo aleatorio:

![[Pasted image 20261126220423.png]]

Esto es un ejemplo de SMOTE:

![[Pasted image 20261126220522.png]]


Es posible hacer una mezcla de ambas técnicas: 

* Hacemos undersampling de una porcentaje de la clase mayoritaria
* Después, hacemos oversampling del porcentaje restante de la clase minoritaria

![[Pasted image 20261126221156.png]]

**`sampling_strategy`: proporción deseada entre el número de observaciones de la clase minoritaria y el de la mayoritaria.**

- **`0.8`:** eliminamos filas de la clase mayoritaria hasta que el número de observaciones de la minoritaria equivalga al **80 % del número de observaciones de la mayoritaria**.
- **`1.0`:** creamos filas sintéticas de la clase minoritaria hasta igualar el número de observaciones de la mayoritaria.

## Balanced Random Forest

**Balanced Random Forest es un bosque aleatorio que equilibra los datos de entrenamiento de cada árbol mediante submuestreo.**

En un Random Forest habitual, las muestras utilizadas para entrenar los árboles suelen conservar aproximadamente el desbalanceo original. En Balanced Random Forest, **cada árbol recibe una muestra equilibrada de las clases**.

Por ejemplo, tenemos **900 reservas no canceladas y 100 canceladas**:

|Árbol|No canceladas|Canceladas|
|---|---|---|
|1|100 seleccionadas aleatoriamente|100|
|2|Otra selección de 100|100|
|3|Otra selección de 100|100|

Es un ejemplo simplificado: según la configuración del muestreo, pueden repetirse observaciones.

La clave es que **el submuestreo se realiza de nuevo para cada árbol**. Así, aunque un árbol utiliza solo una parte de la clase mayoritaria, otros árboles pueden utilizar observaciones diferentes. El bosque aprovecha más variedad que si redujéramos el dataset una sola vez y entrenáramos todos los árboles sobre ese mismo subconjunto.

Después, se combinan las predicciones de los árboles para obtener el resultado final.

Su objetivo es **mejorar la detección de la clase minoritaria**, aunque puede aumentar los falsos positivos. Debemos comprobar el resultado mediante validación.

La implementación es **`BalancedRandomForestClassifier`**, de `imblearn`. Como ya incorpora el remuestreo internamente, no necesitas añadir un submuestreo externo para conseguir ese mecanismo.

![[Pasted image 20261127112943.png]]

## Mover el Umbral

La idea es **cambiar cuánta evidencia exigimos para predecir la clase positiva**, sin volver a entrenar el modelo.

Muchos clasificadores estiman una probabilidad para cada clase. Por ejemplo, para una reserva:

- Probabilidad de cancelación: **0,35**.
- Probabilidad de no cancelación: **0,65**.

El **umbral (_threshold_)** convierte esa probabilidad en una decisión:

![[Pasted image 20261127113146.png]]

Con un umbral de **0,5**, esa reserva se clasifica como «no cancelada». Si lo bajamos a **0,3**, se clasifica como «cancelada». **La probabilidad sigue siendo 0,35; solo cambia la decisión.**

Al mover el umbral:

| Cambio      | Consecuencia                                                                                                                |
| ----------- | --------------------------------------------------------------------------------------------------------------------------- |
| **Bajarlo** | Aceptamos más observaciones como positivas: podemos detectar más positivos reales, pero también generar más falsas alarmas. |
| **Subirlo** | Exigimos más evidencia: predecimos menos positivos y podemos dejar escapar más positivos reales.                            |
Por eso, al bajarlo, el **recall aumenta o se mantiene**. La **precisión suele disminuir**, aunque no es una regla estricta: depende de las observaciones que pasen a clasificarse como positivas.

Con clases desbalanceadas, cuando la clase positiva es minoritaria, puede haber casos relevantes con probabilidades inferiores a 0,5. Si queremos detectar más de esos casos, un umbral menor puede ser útil. **Esto no significa que todo dataset desbalanceado necesite bajar el umbral.**

**`class_weight` modifica el entrenamiento** y puede cambiar las probabilidades que aprende el modelo

**El umbral modifica la decisión posterior**, manteniendo las probabilidades y los datos.

Pueden conseguir efectos parecidos sobre el número de positivos predichos, pero **no son equivalentes**. El umbral se elige mediante validación o validación cruzada, según la métrica o el coste de los errores; **nunca se ajusta utilizando el test**.


Vemos aqui las mismas observaciones y probabilidades pero con tres umbrales diferentes. Solo cambia la decisión de clasificarlas como 0 o 1:

![[Pasted image 20261127113507.png]]

- **Color naranja:** positivo real, clase 1. Hay **5**.
- **Color azul:** negativo real, clase 0. Hay **7**.
- **Posición horizontal:** probabilidad de clase 1 estimada por el modelo.
- **Zona sombreada:** observaciones que clasificamos como positivas porque superan el umbral.

Dentro de la zona sombreada, los naranjas son **TP** y los azules **FP**. Fuera, los naranjas son **FN** y los azules **TN**.

Si recordamos:

![[Pasted image 20261127113709.png]]

| Umbral   | Positivos predichos | TP  | FP  | FN  | Precisión        | Recall          |
| -------- | ------------------- | --- | --- | --- | ---------------- | --------------- |
| **0,50** | 6                   | 4   | 2   | 1   | 4/6 = **66,7 %** | 4/5 = **80 %**  |
| **0,70** | 4                   | 3   | 1   | 2   | 3/4 = **75 %**   | 3/5 = **60 %**  |
| **0,25** | 9                   | 5   | 4   | 0   | 5/9 = **55,6 %** | 5/5 = **100 %** |

**Al subir de 0,50 a 0,70**, dejamos de considerar positivos un punto azul y uno naranja. Eliminamos una falsa alarma, pero perdemos un positivo real: mejora la precisión y empeora el recall.

**Al bajar de 0,50 a 0,25**, incorporamos un naranja y dos azules. Detectamos el positivo que faltaba, pero añadimos dos falsas alarmas: el recall llega al 100 % y la precisión baja.

El denominador del **recall siempre es 5**, porque los positivos reales no cambian. El de la **precisión cambia**, porque depende de cuántas observaciones anunciamos como positivas.

**Matiz:** al bajar el umbral, el recall aumenta o se mantiene; la precisión suele bajar, pero no tiene por qué hacerlo en cada movimiento del umbral.

Ahora consideremos:

![[Pasted image 20261127113854.png]]
Veamos **cómo elegir el umbral según lo que queremos conseguir**, en lugar de utilizar siempre 0,5.

El eje horizontal representa el **umbral** y el vertical, el **valor de cada métrica**:

- **Recall, verde:** baja al subir el umbral, porque exigimos más probabilidad para detectar un positivo.
- **Precisión, rojo:** en general aumenta, aunque al final disminuye. Esto muestra que no tiene por qué subir siempre.
- **Balanced accuracy, azul:** combina la detección de ambas clases:

![[Pasted image 20261127113945.png]]

En este ejemplo, la curva azul alcanza su máximo aproximadamente entre **0,3 y 0,4**. Si queremos maximizar esa métrica, elegiríamos un umbral de esa zona, aunque el habitual sea **0,5**

**El mejor umbral depende del objetivo.** Si queremos detectar casi todos los positivos, necesitaremos uno bajo, aceptando más falsas alarmas. Si queremos que las predicciones positivas sean más fiables, podemos exigir mayor precisión, vigilando cuántos positivos dejamos escapar.

Para elegirlo correctamente:

1. **Obtenemos probabilidades mediante validación cruzada sobre el entrenamiento.** Cada observación se predice con un modelo que no la haya utilizado para entrenar: son predicciones _fuera de muestra_.
2. Probamos diferentes umbrales sobre esas predicciones y seleccionamos el que mejor cumpla nuestro objetivo.
3. Entrenamos el modelo final con todo el entrenamiento y evaluamos en test usando **el umbral ya fijado**.

**“CV (train)” no significa medir las predicciones sobre los mismos ejemplos usados para ajustar cada modelo.** Significa hacer validación cruzada dentro del conjunto de entrenamiento.

Si eligiéramos el umbral mirando el test, estaríamos adaptando la decisión a ese conjunto y **su resultado dejaría de ser una evaluación independiente**.



## Desbalanceo en TFM's

La idea principal es que **usar un modelo fundacional tabular (TFM), como TabPFN o Kumo, no hace desaparecer el desbalanceo de clases**.

Estos modelos pueden utilizar ejemplos etiquetados como **contexto** para predecir nuevas observaciones. Si ese contexto contiene 900 ejemplos de clase 0 y 100 de clase 1, la diferencia de frecuencias puede influir en sus predicciones. Pero **no significa que siempre vayan a predecir un 90 % de clase 0**: también importan las variables y los patrones aprendidos.

Tenemos entonces tres formas de actuar:

|Técnica|¿Qué cambia?|
|---|---|
|**Ajustar el umbral**|La decisión final sobre las probabilidades estimadas.|
|**Submuestrear la mayoritaria**|La composición del contexto, reduciendo sus ejemplos.|
|**Equilibrar las probabilidades**|Las probabilidades de salida, mediante un ajuste posterior.|

El estudio citado obtuvo buenos resultados con **ajuste del umbral y submuestreo**. Reducir el contexto también puede disminuir el coste de inferencia. La afirmación «SMOTE no funciona» debe entenderse como un resultado de los experimentos estudiados, **no como una regla universal para cualquier dataset o TFM**. [Estudio de McDowell, Stromberg y Sankar](https://arxiv.org/abs/2605.21742).

En TabPFN, **`balance_probabilities=True`** ajusta las probabilidades considerando las frecuencias de las clases del entrenamiento. No genera ejemplos sintéticos ni equivale a aplicar `class_weight`: es un **posprocesamiento de las predicciones**. Puede favorecer la detección de clases minoritarias, pero debe evaluarse según la métrica que nos interese. [I](https://github.com/PriorLabs/TabPFN/blob/main/src/tabpfn/classifier.py)

Por tanto, debemos **comparar las alternativas mediante validación**, sin asumir que una técnica que ayuda a TabPFN tendrá el mismo efecto en Kumo.
