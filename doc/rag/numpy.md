# NumPy: hoja de consulta textual

## Procedencia y alcance

Adaptación textual en castellano del PDF **Python For Data Science - NumPy Cheat Sheet**, publicado por **DataCamp** (1 página).

Fuente local: `/Users/dsotovazquez/Documents/projects/cifo-ml/Numpy/class_notes_numpy_cheat_sheet.pdf`.

Autor/editor indicado en el original: DataCamp, https://www.datacamp.com/.

Esta adaptación convierte diagramas en ejemplos textuales, restaura el código afectado por la extracción del PDF y reorganiza el contenido para edición con nano y búsqueda con un LLM local. No es una transcripción literal. Las notas **Precisión** y **Nota añadida** distinguen correcciones y explicaciones complementarias.

Los ejemplos de cada sección parten de los arrays definidos en la sección 2, salvo indicación contraria. No deben ejecutarse todos como un solo script: hay ejemplos que modifican objetos y otros que leen o escriben archivos.

## 1. Qué es NumPy

NumPy es una biblioteca de cálculo numérico para Python. Su estructura central es el array multidimensional `ndarray`, con herramientas para crear, transformar y operar sobre conjuntos de valores.

Importación convencional:

```python
import numpy as np
```

- Una dimensión: secuencia de valores.
- Dos dimensiones: filas y columnas.
- Tres dimensiones: por ejemplo, bloques de matrices.
- Un array tiene un tipo de datos común, `dtype`, que determina cómo representa sus elementos.

## 2. Arrays de referencia

```python
import numpy as np

a = np.array([1, 2, 3])
b = np.array([(1.5, 2, 3), (4, 5, 6)], dtype=float)
c = np.array(
    [
        [(1.5, 2, 3), (4, 5, 6)],
        [(3, 2, 1), (4, 5, 6)],
    ],
    dtype=float,
)
d = np.arange(10, 25, 5)
e = np.full((2, 2), 7)
f = np.eye(2)
```

Formas y valores:

```text
a: shape (3,)
[1 2 3]

b: shape (2, 3)
[[1.5 2.  3. ]
 [4.  5.  6. ]]

c: shape (2, 2, 3)
[[[1.5 2.  3. ]
  [4.  5.  6. ]]

 [[3.  2.  1. ]
  [4.  5.  6. ]]]

d: [10 15 20]
e: [[7 7], [7 7]]
f: [[1. 0.], [0. 1.]]
```

## 3. Crear arrays

Palabras clave: array, ceros, unos, constantes, identidad, secuencia, aleatorios, memoria sin inicializar.

```python
np.zeros((3, 4))                  # 3 filas, 4 columnas, valores cero.
np.ones((2, 3, 4), dtype=np.int16) # 2 bloques de 3 x 4, valores uno.
np.arange(10, 25, 5)              # [10, 15, 20].
np.linspace(0, 2, 9)              # 9 valores equiespaciados entre 0 y 2.
np.full((2, 2), 7)                # Matriz 2 x 2 llena de sietes.
np.eye(2)                        # Identidad 2 x 2.
np.random.random((2, 2))          # Decimales aleatorios en [0, 1).
np.empty((3, 2))                  # Reserva un array 3 x 2 sin inicializar sus valores.
```

- `arange(inicio, fin, paso)`: el final queda excluido.
- `linspace(inicio, fin, cantidad)`: incluye ambos extremos por defecto.
- `zeros`, `ones` y `empty` utilizan flotantes por defecto.

**Precisión:** `empty` no crea un array sin elementos ni garantiza ceros. Sus valores no inicializados no deben utilizarse antes de asignarles datos válidos.

**Nota añadida:** para código nuevo puedes crear un generador local de aleatorios:

```python
rng = np.random.default_rng(42)
valores = rng.random((2, 2))
```

La semilla permite repetir la secuencia al recrear el generador con ella y las mismas llamadas. No necesitas este añadido para seguir los ejemplos del PDF.

## 4. Guardar y cargar arrays: formatos binarios

Palabras clave: persistencia, disco, npy, npz, save, savez, load.

```python
np.save("my_array", a)    # Crea my_array.npy.
np.savez("array.npz", a, b)
recuperado = np.load("my_array.npy")
```

**Nota añadida:** cuando no se especifican nombres en `savez`, los arrays se guardan como `arr_0`, `arr_1`, etc.

```python
with np.load("array.npz") as archivo:
    primero = archivo["arr_0"]
    segundo = archivo["arr_1"]
```

## 5. Leer y escribir texto o CSV

```python
datos = np.loadtxt("myfile.txt")
datos_csv = np.genfromtxt("my_file.csv", delimiter=",")
np.savetxt("myarray.txt", a, delimiter=" ")
```

- `loadtxt`: lectura de datos tabulares de texto con formato regular.
- `genfromtxt`: lectura con opciones para datos ausentes y formatos de columnas.
- `savetxt`: escritura de arrays de una o dos dimensiones en texto.

**Nota añadida:** delimitadores, cabeceras y tipos deben corresponder al archivo. Las rutas relativas dependen del directorio de trabajo del proceso o kernel.

## 6. Pedir ayuda

```python
np.info(np.ndarray.dtype)
help(np.reshape)
```

El primer ejemplo aparece en el original; el segundo es una alternativa añadida con la función integrada de Python.

## 7. Inspeccionar arrays y convertir tipos

```python
a.shape        # (3,): longitud de cada eje.
len(a)         # 3: longitud del primer eje.
b.ndim         # 2: número de dimensiones.
e.size         # 4: número total de elementos.
b.dtype        # Tipo de los elementos.
b.dtype.name   # Nombre del tipo.
b.astype(int)  # Conversión a enteros; devuelve un array convertido.
```

**Precisión:** `len` no equivale al número total de elementos de una matriz. Para `b`, `len(b)` es 2 y `b.size` es 6. `len` no se aplica a un array de dimensión cero.

**Nota añadida:** al convertir los valores positivos de `b` a enteros, `1.5` pasa a `1`; `astype(int)` no redondea al entero más cercano.

## 8. Tipos de datos: dtype

El PDF contiene nombres históricos. Para una referencia actual, utiliza nombres explícitos:

| Tipo o dtype | Significado |
|---|---|
| `np.int64` | Entero con signo de 64 bits |
| `np.int16` | Entero con signo de 16 bits |
| `np.float32` | Flotante de 32 bits, precisión simple |
| `np.float64` | Flotante de 64 bits, precisión doble |
| `np.complex128` | Complejo de 128 bits totales: dos componentes de 64 bits |
| `np.bool_` | Booleano de NumPy |
| `object` o `np.object_` | Referencias a objetos Python |
| `np.bytes_` o dtype `S` | Cadenas de bytes de longitud fija |
| `np.str_` o dtype `U` | Cadenas Unicode de longitud fija |

**Correcciones del original:**

- Describe `np.float32` como doble precisión; corresponde a precisión simple.
- Utiliza `np.complex`, `np.object`, `np.string_` y `np.unicode_`, nombres antiguos que no deben utilizarse como referencia portable entre versiones.
- Para booleanos, `np.bool_` evita depender de la historia del alias `np.bool`.

## 9. Operaciones aritméticas y broadcasting

```python
g = a - b
np.subtract(a, b)
b + a
np.add(b, a)
a / b
np.divide(a, b)
a * b
np.multiply(a, b)
```

Ejemplos de resultados:

```text
a - b:
[[-0.5  0.   0. ]
 [-3.  -3.  -3. ]]

b + a:
[[2.5 4.  6. ]
 [5.  7.  9. ]]

a / b:
[[0.66666667 1.         1.        ]
 [0.25       0.4        0.5       ]]

a * b:
[[ 1.5  4.   9. ]
 [ 4.  10.  18. ]]
```

**Nota añadida:** `a` tiene forma `(3,)` y `b` forma `(2, 3)`. El broadcasting permite aplicar el vector a cada fila de la matriz. No se exige igualdad de formas, sino compatibilidad de dimensiones. `*` multiplica elemento a elemento; no es el producto matricial.

## 10. Funciones matemáticas y producto matricial

```python
np.exp(b)     # Exponencial e elevado a cada elemento.
np.sqrt(b)    # Raíz cuadrada elemento a elemento.
np.sin(a)     # Seno; ángulos en radianes.
np.cos(b)     # Coseno; ángulos en radianes.
np.log(a)     # Logaritmo natural.
e.dot(f)      # Producto matricial para estas dos matrices.
```

```text
e.dot(f):
[[7. 7.]
 [7. 7.]]
```

**Nota añadida:** para matrices también puedes escribir `e @ f`. El comportamiento general de `dot` depende del número de dimensiones.

## 11. Comparar valores y arrays completos

```python
a == b
# [[False True True]
#  [False False False]]

a < 2
# [True False False]

np.array_equal(a, b)
# False: no tienen la misma forma ni los mismos elementos.
```

- Operadores como `==` y `<`: comparación elemento a elemento, con broadcasting cuando corresponde.
- `array_equal`: un único booleano para igualdad de formas y elementos.

## 12. Agregaciones, estadística y ejes

```python
a.sum()              # 6: suma total.
a.min()              # 1: mínimo global.
b.max(axis=0)        # [4., 5., 6.]: máximo por columna.
b.cumsum(axis=1)     # Suma acumulada dentro de cada fila.
a.mean()             # 2.0: media.
np.median(b)         # 3.5: mediana global.
np.corrcoef(a)       # Para una sola variable no produce una comparación entre variables.
np.std(b)            # Desviación estándar global; divisor N por defecto.
```

```text
b.cumsum(axis=1):
[[ 1.5  3.5  6.5]
 [ 4.   9.  15. ]]
```

- En una matriz, `axis=0` reduce entre filas y devuelve un resultado por columna.
- `axis=1` reduce entre columnas y devuelve un resultado por fila.
- Sin eje, estas agregaciones suelen utilizar todos los elementos.

**Precisión:** el original describe `b.max(axis=0)` como máximo de una fila; realmente devuelve los máximos por columna.

**Nota añadida:** un ejemplo informativo de correlación entre dos variables es `np.corrcoef(x, y)`, con dos vectores de observaciones emparejadas. No interpretes `corrcoef(a)` como una correlación de cada elemento consigo mismo.

## 13. Vistas y copias

```python
h = a.view()   # Nuevo objeto array que comparte los datos.
k = np.copy(a)
h = a.copy()   # Copia de los datos.
```

**Precisión:** el original llama copia profunda a `a.copy()`. Copia el buffer del array, pero si `dtype=object`, los objetos Python contenidos pueden seguir compartidos: no equivale a una copia recursiva con `deepcopy`.

Modificar datos compartidos mediante una vista puede afectar al array original. Copiar resulta útil cuando se necesita independencia de los datos numéricos.

## 14. Ordenar arrays

```python
a.sort()          # Modifica a, ordenando sus elementos.
c.sort(axis=0)    # Modifica c, ordenando a lo largo del primer eje.
```

**Nota añadida:** los métodos anteriores modifican el array y devuelven `None`. Si necesitas conservarlo:

```python
ordenado = np.sort(a)
```

## 15. Acceder a elementos y hacer slicing

```python
a[2]           # 3: tercer elemento.
b[1, 2]        # 6.0: segunda fila y tercera columna.
a[0:2]         # [1, 2].
b[0:2, 1]      # [2., 5.].
b[:1]          # Primera fila, conservando forma (1, 3).
c[1, ...]      # Equivale a c[1, :, :].
a[::-1]        # [3, 2, 1]: recorrido inverso.
```

```text
c[1, ...]:
[[3. 2. 1.]
 [4. 5. 6.]]
```

**Precisión:** algunos resultados impresos del PDF añaden un nivel de corchetes o no coinciden con la definición inicial de `c`. Los resultados de esta adaptación parten de la sección 2.

**Nota añadida:** los índices empiezan en cero y el límite final del slicing queda excluido. El slicing básico suele devolver vistas.

## 16. Filtrado booleano

```python
a[a < 2]
# [1]
```

La condición crea una máscara de booleanos. El filtrado conserva los elementos donde la máscara es verdadera.

**Nota añadida:** seleccionar y modificar son operaciones distintas:

```python
seleccion = a[a < 2]  # Selecciona valores.
a[a < 2] *= 10        # Modifica esas posiciones del original.
```

La indexación booleana para lectura crea una copia de los datos seleccionados.

## 17. Indexación avanzada: fancy indexing

Coordenadas emparejadas:

```python
b[[1, 0, 1, 0], [0, 1, 2, 0]]
# [4., 2., 6., 1.5]
```

Selecciona `(1, 0)`, `(0, 1)`, `(1, 2)` y `(0, 0)`.

Selección sucesiva de filas y columnas:

```python
b[[1, 0, 1, 0]][:, [0, 1, 2, 0]]
```

```text
[[4.  5.  6.  4. ]
 [1.5 2.  3.  1.5]
 [4.  5.  6.  4. ]
 [1.5 2.  3.  1.5]]
```

**Nota añadida:** la indexación avanzada para lectura devuelve copias. Una expresión encadenada de este tipo no es una forma fiable de modificar `b` original.

## 18. Transponer arrays

```python
i = np.transpose(b)
i.T
```

```text
i:
[[1.5 4. ]
 [2.  5. ]
 [3.  6. ]]

i.T vuelve a tener los valores y forma de b.
```

En dos dimensiones, transponer intercambia filas y columnas. En más dimensiones, `transpose` permuta ejes. No equivale a un `reshape` que intercambie tamaños.

## 19. Aplanar y cambiar la forma

```python
b.ravel()
# [1.5, 2., 3., 4., 5., 6.]

g = a - b
g.reshape(3, -1)
# Forma (3, 2), con los mismos seis valores en orden de lectura por filas.
```

- `reshape`: conserva el número de elementos y cambia su organización.
- `-1`: calcula una dimensión a partir de las demás; solo se permite una dimensión inferida.
- `ravel`: devuelve una dimensión; copia solo si hace falta.

**Precisión:** el PDF escribe `reshape(3, -2)`. Esta adaptación utiliza el valor convencional y documentado `-1` para inferir una dimensión.

**Nota añadida:** `reshape` puede devolver una vista o una copia. Para aplanar con copia independiente del buffer utiliza `b.flatten()`.

## 20. Cambiar tamaño, añadir e insertar o eliminar elementos

### 20.1. Método resize

```python
h = a.copy()
h.resize((2, 6))
```

**Corrección:** `ndarray.resize` modifica el array en el sitio y devuelve `None`; no devuelve un nuevo array como afirma el comentario del PDF. En este ejemplo, al aumentar el tamaño de un array numérico propietario, rellena con ceros los elementos nuevos. Puede fallar si existen referencias o restricciones de memoria.

No confundir con `np.resize(a, forma)`, que devuelve otro array y puede repetir los datos originales para rellenar.

### 20.2. Crear arrays con elementos añadidos o eliminados

```python
g = a - b
np.append(h, g)       # Sin axis, aplana ambos y concatena sus valores.
np.insert(a, 1, 5)   # [1, 5, 2, 3]: inserta antes del índice 1.
np.delete(a, [1])    # [1, 3]: elimina el elemento de índice 1.
```

`append`, `insert` y `delete` devuelven nuevos arrays; no modifican los originales por sí solas. `np.append` no funciona como `list.append`.

## 21. Concatenar y apilar arrays

```python
np.concatenate((a, d), axis=0)
# [1, 2, 3, 10, 15, 20]

np.vstack((a, b))
# [[1., 2., 3.], [1.5, 2., 3.], [4., 5., 6.]]

np.r_[e, f]
# Concatenación vertical para estas matrices 2D.

np.hstack((e, f))
# [[7., 7., 1., 0.], [7., 7., 0., 1.]]

np.column_stack((a, d))
# [[1, 10], [2, 15], [3, 20]]

np.c_[a, d]
# Para estos vectores, mismo resultado que column_stack.
```

- `concatenate`: une sobre un eje existente; deben coincidir las demás dimensiones.
- `vstack`: apilado vertical; convierte vectores 1D en filas.
- `hstack`: en matrices 2D, apilado horizontal; en vectores 1D, concatena sobre su único eje.
- `column_stack`: convierte vectores 1D en columnas y los une.
- `r_` y `c_`: utilidades de indexación para construir combinaciones de arrays.

## 22. Dividir arrays en bloques

```python
np.hsplit(a, 3)
# [array([1]), array([2]), array([3])]

np.vsplit(c, 2)
# Dos arrays de forma (1, 2, 3).
```

```text
Primer bloque de vsplit(c, 2):
[[[1.5 2. 3.]
  [4.  5. 6.]]]

Segundo bloque:
[[[3. 2. 1.]
  [4. 5. 6.]]]
```

**Corrección:** si el segundo argumento es un entero, indica el número de bloques iguales, no un índice de corte. El tamaño del eje debe ser divisible por ese número.

- `hsplit`: divide por el segundo eje en matrices; en un vector usa el único eje.
- `vsplit`: divide por el primer eje y requiere al menos dos dimensiones.
- Una secuencia de índices, en lugar de un entero, especifica posiciones de corte.

## 23. Correcciones del original para recordar

1. `float32` es precisión simple, no doble.
2. Algunos nombres de tipos son históricos; se ofrecen alternativas explícitas en la sección 8.
3. `empty` reserva datos no inicializados; no garantiza ceros.
4. `max(axis=0)` en una matriz devuelve un máximo por columna.
5. `copy` no copia recursivamente objetos de un array `dtype=object`.
6. `ndarray.resize` modifica en el sitio; `np.resize` tiene otro comportamiento.
7. Se utiliza `-1` como dimensión inferida de `reshape`.
8. Un entero en `hsplit` o `vsplit` indica cantidad de bloques, no índice de corte.
9. Los resultados de `c` se muestran de forma coherente con su definición inicial.

## 24. Índice de búsqueda por tarea

- Crear arrays, ceros, unos, identidad, secuencias, aleatorios: secciones 2-3.
- Guardar o leer archivos NPY, NPZ, texto y CSV: secciones 4-5.
- Ayuda y documentación de funciones: sección 6.
- Consultar shape, ndim, size, dtype; convertir con astype: secciones 7-8.
- Sumar, restar, multiplicar, dividir y broadcasting: sección 9.
- Exponencial, raíz, trigonometría, logaritmo, dot: sección 10.
- Comparaciones e igualdad completa: sección 11.
- Suma, mínimo, máximo, acumulados, media, mediana, correlación, desviación: sección 12.
- Vistas, memoria compartida y copias: sección 13.
- Ordenar: sección 14.
- Índices, slicing, elipsis y recorrido inverso: sección 15.
- Filtrado y modificación condicional: sección 16.
- Coordenadas emparejadas y selección avanzada: sección 17.
- Transpuesta e intercambio de ejes: sección 18.
- Aplanar, reshape, ravel y flatten: sección 19.
- Resize, append, insert y delete: sección 20.
- Concatenate, vstack, hstack, column_stack, r_, c_: sección 21.
- Separar en partes, hsplit y vsplit: sección 22.
