**Clasificación: primeros pasos**

Realiza los siguientes ejercicios utilizando el dataset de donantes de sangre (_blood transfusion_).

El flujo es el mismo que en regresión, pero ahora la variable objetivo es una clase binaria y cambian la forma de dividir los datos en entrenamiento/test, la validación cruzada y el cálculo de las métricas.

**Análisis exploratorio de datos**

Crea un notebook nuevo y explora los datos de forma muy similar a como lo hicimos en el ejercicio de regresión.

**1. Cargar los datos**

Asegúrate de que los datos se cargan correctamente.

Examina las primeras filas para comprender su estructura y contenido.

**2. Visualizar los datos**

Realiza un análisis similar al que hicimos en regresión.

**Machine Learning (ML)**

Crea un notebook nuevo para aplicar ML. Al tratarse de un dataset sencillo, no hace falta crear un notebook específico para una primera limpieza y preprocesamiento: puedes hacerlo en este mismo.

Puedes inspirarte en el notebook de ejemplo `Classification_example.ipynb` —con `titanic`—, que sigue unos pasos muy similares.

**3. Ingeniería de características**

Define las transformaciones de preprocesamiento mediante un pipeline para los modelos que lo requieran. Por ejemplo, `LogisticRegression` necesita variables numéricas y escaladas.

**4. División en entrenamiento y test**

Decide la proporción de tu división entre entrenamiento y test.

Como las clases de la variable objetivo están desbalanceadas, estratifica la división mediante el parámetro `stratify` de `train_test_split()`. Así, entrenamiento y test mantienen aproximadamente la misma proporción de clases que el dataset original. Sin estratificación, el test podría tener, por azar, una proporción muy diferente.

Después de realizar la división, deja el conjunto de test aparte. No lo utilices ni lo examines hasta que los mejores modelos estén preparados para la evaluación final.

**5. Validación cruzada**

Define una estrategia de validación cruzada una sola vez y reutilízala para que todos los modelos se validen con las mismas particiones.

Estratifica también las particiones de la validación cruzada. Consulta `StratifiedKFold()` de scikit-learn: funciona como K-fold, pero mantiene aproximadamente la proporción de clases en cada partición.

Elige las métricas de evaluación que consideres adecuadas para el problema. La accuracy puede resultar engañosa con clases desbalanceadas: un modelo que siempre prediga la clase mayoritaria puede obtener una accuracy muy alta sin detectar ningún caso de la minoritaria. Por eso, examina también la balanced accuracy, la precisión y el recall.

Ten en cuenta que la plataforma utilizará **balanced accuracy** en el leaderboard.

**6. Modelo de referencia (_baseline_)**

Establece un modelo de referencia sencillo, por ejemplo, `DummyClassifier`. Esto te proporcionará un rendimiento inicial que debes superar.

Realiza validación cruzada sobre este modelo y registra los resultados.

**7. Regresión logística**

Recuerda que necesita las columnas escaladas y transformadas para contener únicamente datos numéricos.

Utiliza `solver='saga'`: es el único solver que permite ElasticNet, con `l1_ratio` entre 0 y 1.

Realiza una búsqueda de hiperparámetros —aleatoria o en cuadrícula— modificando únicamente:

- **`C`:** inversa de la intensidad de regularización. Cuanto menor sea, mayor será la regularización.
- **`l1_ratio`:** combinación entre L1 y L2. Con 0 es L2 pura; con 1, L1 pura; y entre ambos valores, ElasticNet.

Establece los rangos que consideres más adecuados.

Si recibes advertencias de convergencia relacionadas con `max_iter`, aumenta su valor.

Según la versión de scikit-learn, puede ser necesario indicar `penalty='elasticnet'` para que `l1_ratio` tenga efecto. A partir de la versión 1.8, `penalty` está deprecado y basta con utilizar `l1_ratio`.

**8. Random Forest y Gradient Boosting —opcionalmente, también árboles de decisión—**

Realiza una búsqueda aleatoria o en cuadrícula de hiperparámetros, estableciendo los rangos que consideres más adecuados.

Examina las características más importantes en los modelos que lo permitan.

**9. Modelos fundacionales tabulares (TFM)**

Prueba alguno de los más comunes: Kumo-Tabular, TabFM o TabPFN. Puedes seguir el notebook de ejemplo del tema `11.TFM`.

Importante: el problema es de clasificación binaria, por lo que debes utilizar la versión de clasificación del modelo, no la de regresión. Si la clase del ejemplo está diseñada para regresión, adáptala a clasificación.

Como en los demás modelos, realiza la validación cruzada sobre el entrenamiento, utilizando el mismo `StratifiedKFold` y las mismas métricas, y deja el test intacto.

Recuerda que, para este ejercicio, estos modelos no necesitan ingeniería de características ni ajuste de hiperparámetros: pásales directamente `X_train`.

Si tu ordenador funciona demasiado lento, utiliza el tamaño más pequeño del modelo o ejecuta el notebook en Google Colab con una GPU.

**10. Matriz de confusión**

Representa la matriz de confusión de tus mejores modelos —baseline, LR, RF, GB, TFM…— para observar qué errores cometen: ¿falsos positivos (FP) o falsos negativos (FN)?

Necesitas una predicción para cada fila del entrenamiento, pero no sirve predecir con un modelo que ya haya visto esas filas. Utiliza `cross_val_predict()` de scikit-learn: realiza la misma validación cruzada, entrena el modelo con las demás particiones y predice la partición de validación. Así obtienes una predicción de validación para cada observación del conjunto de entrenamiento, realizada por un modelo que no la ha utilizado para entrenar.

Recuerda que, en la matriz de scikit-learn, las filas corresponden a los valores reales y las columnas a los predichos. Las casillas fuera de la diagonal representan los errores: FP y FN.

¿Qué tipo de error comete más cada modelo? ¿Cuál es más grave para tu problema?

**11. Probabilidades predichas**

Examina las probabilidades predichas por algunos de tus modelos. Puedes seguir el apartado «Probabilidades predichas y umbral» del notebook de ejemplo de clasificación, `Classification_example.ipynb`, con `titanic`.

Hay dos opciones sencillas:

- Utilizar `predict_proba()` en los modelos entrenados de scikit-learn que lo admitan. Devuelve las probabilidades estimadas para cada clase. En clasificación binaria, el umbral habitual para asignar la clase 1 es 0,5.
- Utilizar `cross_val_predict()` con `method="predict_proba"`. Devuelve las probabilidades de cada clase para cada fila del entrenamiento, calculadas por un modelo que no haya utilizado esa fila para entrenar. Esto permite examinar las probabilidades fuera de muestra.

¿Están estas probabilidades distribuidas entre 0 y 1 o concentradas alrededor de 0,5? ¿El modelo suele acertar? Es decir, ¿las probabilidades más altas corresponden realmente a la clase 1 y las más bajas a la clase 0?

**12. Comparación final**

Representa una comparación del rendimiento, en entrenamiento y validación, de todos tus mejores modelos, incluidos los modelos de referencia y el TFM.

Selecciona los modelos con mejor rendimiento en validación y calcula sus métricas sobre el conjunto de test una sola vez. ¿Qué modelo parece ser el mejor? ¿Existen diferencias importantes entre el rendimiento en validación y en test?

**13. Entrega al leaderboard**

Hay un nuevo dataset llamado `leaderboard`, sin la columna `torna`. Simula datos nuevos de producción sobre los que aplicarás el modelo elegido para comprobar su rendimiento.

1. Cárgalo y aplícale exactamente el mismo preprocesamiento que al dataset original. Las columnas y sus tipos deben coincidir con los que recibió el modelo durante el entrenamiento.
2. Predice la clase —0 o 1— de cada donante utilizando tu mejor modelo.
3. Guarda un CSV con dos columnas:
    - **`id`:** identificador de cada donante del leaderboard.
    - **`prediction`:** clase predicha, 0 o 1, no la probabilidad.
4. Entrégalo en la plataforma, en el apartado de retos. La puntuación se calculará mediante **balanced accuracy**.

Por ejemplo:

```
id,prediction
1,0
2,1
...
```

Antes de entregarlo, comprueba que el CSV contiene una fila por cada donante del leaderboard, sin valores nulos y con los identificadores en el mismo orden y formato que en el original.

Si ajustas el umbral de decisión del paso 11, elígelo utilizando las predicciones de validación cruzada sobre el entrenamiento, **nunca mirando el leaderboard**.