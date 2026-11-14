# Pandas: hoja de consulta textual

## Procedencia y alcance

Versión textual reorganizada y explicada en castellano a partir de `3.3.Pandas_cheat_sheet.pdf` (2 páginas), titulado **Data Wrangling with pandas Cheat Sheet**.

Fuente local: `/Users/dsotovazquez/Documents/projects/cifo-ml/pandas/Teoria/3.3.Pandas_cheat_sheet.pdf`.

El original atribuye la autoría inicial a **Irv Lustig, Princeton Consultants**, con inspiración en **RStudio Data Wrangling Cheatsheet**.

Documentación enlazada en el original:
- Sitio de pandas: https://pandas.pydata.org/
- Referencia de API: https://pandas.pydata.org/docs/reference/index.html
- Guía de usuario: https://pandas.pydata.org/docs/user_guide/index.html

Esta adaptación no es una transcripción literal: convierte los diagramas en explicaciones y tablas de texto, normaliza comillas del código y aclara formulaciones imprecisas. Las notas marcadas como **Precisión** son aclaraciones añadidas. Los ejemplos son independientes: `df`, las columnas, `n`, `value` y `function` representan objetos que deben existir según cada ejemplo.

## 1. Datos ordenados: tidy data

- Cada variable ocupa su propia columna.
- Cada observación ocupa su propia fila.
- Las operaciones vectorizadas permiten transformar columnas completas.
- Pandas alinea muchas operaciones por etiquetas de índice y columna; no debe suponerse siempre una correspondencia puramente posicional.

## 2. Crear DataFrames

Palabras clave: creación, diccionario, filas, columnas, índice, MultiIndex.

```python
import pandas as pd

# Diccionario: especificar los valores por columna.
df = pd.DataFrame(
    {"a": [4, 5, 6], "b": [7, 8, 9], "c": [10, 11, 12]},
    index=[1, 2, 3],
)

# Lista de listas: especificar los valores por fila.
df = pd.DataFrame(
    [[4, 7, 10], [5, 8, 11], [6, 9, 12]],
    index=[1, 2, 3],
    columns=["a", "b", "c"],
)
```

Ambos ejemplos producen:

```text
   a  b   c
1  4  7  10
2  5  8  11
3  6  9  12
```

Crear un índice jerárquico o MultiIndex:

```python
df = pd.DataFrame(
    {"a": [4, 5, 6], "b": [7, 8, 9], "c": [10, 11, 12]},
    index=pd.MultiIndex.from_tuples(
        [("d", 1), ("d", 2), ("e", 2)], names=["n", "v"]
    ),
)
```

## 3. Encadenar métodos: method chaining

Muchos métodos devuelven otro objeto pandas sobre el que se puede aplicar el siguiente método. No todos devuelven un DataFrame: algunas operaciones devuelven Series, escalares u otros objetos.

```python
resultado = (
    pd.melt(df)
    .rename(columns={"variable": "var", "value": "val"})
    .query("val >= 200")
)
```

## 4. Cambiar la estructura: melt, pivot y concat

Palabras clave: formato largo, formato ancho, concatenación, remodelado, reshape.

```python
pd.melt(df)
# Formato ancho a largo: reúne columnas en las columnas variable y value.

df.pivot(columns="var", values="val")
# Formato largo a ancho: los valores de var pasan a ser columnas.
# El índice existente participa en la reorganización.

pd.concat([df1, df2])
# Concatena filas (axis=0); alinea las columnas por sus etiquetas.

pd.concat([df1, df2], axis=1)
# Concatena columnas; alinea las filas por sus etiquetas de índice.
```

**Precisión:** `concat` concatena objetos; `merge` combina tablas mediante claves. No son operaciones equivalentes. `pivot` requiere combinaciones únicas de índice y columna: no agrega duplicados.

## 5. Ordenar, renombrar y eliminar columnas

```python
df.sort_values("mpg")                    # Orden ascendente por mpg.
df.sort_values("mpg", ascending=False)   # Orden descendente por mpg.
df.rename(columns={"y": "year"})         # Renombrar y como year.
df.sort_index()                          # Ordenar por el índice.
df.reset_index()                         # Convertir el índice en columnas y crear uno nuevo.
df.drop(columns=["Length", "Height"])    # Eliminar columnas.
```

Estos ejemplos devuelven un resultado; guarda el resultado si quieres conservarlo, por ejemplo `df = df.sort_values("mpg")`.

## 6. Seleccionar filas

Palabras clave: filtrado booleano, duplicados, muestreo, mayores, menores.

```python
df[df["Length"] > 7]           # Filas que cumplen una condición.
df.drop_duplicates()          # Eliminar filas duplicadas según sus columnas; no usa el índice.
df.sample(frac=0.5)            # Muestra aleatoria de aproximadamente el 50 % de filas.
df.sample(n=10)                # Muestra aleatoria de 10 filas.
df.nlargest(n, "value")        # Las n filas con mayores valores, ordenadas.
df.nsmallest(n, "value")       # Las n filas con menores valores, ordenadas.
df.head(n)                    # Primeras n filas.
df.tail(n)                    # Últimas n filas.
```

## 7. Seleccionar columnas

```python
df[["width", "length", "species"]]  # Varias columnas: DataFrame.
df["width"]                         # Una columna: Series.
df.width                            # Acceso alternativo si el nombre lo permite.
df.filter(regex="regex")            # Columnas cuyas etiquetas coinciden con la expresión.
```

**Precisión:** los corchetes son más generales que el acceso con punto: funcionan con nombres con espacios y evitan conflictos con atributos como `shape`.

## 8. Seleccionar filas y columnas: loc, iloc, at e iat

El primer selector se refiere a filas y el segundo a columnas.

- `loc`: selecciona por etiquetas.
- `iloc`: selecciona por posiciones enteras, comenzando en cero.
- `at`: acceso a un valor por etiquetas de fila y columna.
- `iat`: acceso a un valor por posiciones de fila y columna.

```python
df.iloc[10:20]                       # Posiciones 10 a 19; 20 queda excluido.
df.iloc[:, [1, 2, 5]]                # Todas las filas y columnas en posiciones 1, 2 y 5.
df.loc[:, "x2":"x4"]                 # Desde la etiqueta x2 hasta x4, ambas incluidas.
df.loc[df["a"] > 10, ["a", "c"]]     # Condición sobre filas y selección de columnas.
df.iat[1, 2]                        # Segunda fila y tercera columna.
df.at[4, "A"]                       # Fila de etiqueta 4 y columna de etiqueta A.
```

**Precisión:** el PDF dice «rows 10-20» para `iloc[10:20]`; el límite final realmente queda excluido. Las etiquetas utilizadas con `loc` no son posiciones.

## 9. Filtrar con query

```python
df.query("Length > 7")
df.query("Length > 7 and Width < 8")
df.query('Name.str.startswith("abc")', engine="python")
```

`query` expresa el filtro de filas como texto. En estos ejemplos, los nombres representan columnas del DataFrame.

## 10. Comparaciones y lógica booleana

| Expresión | Significado |
|---|---|
| `<`, `>` | Menor que, mayor que |
| `==`, `!=` | Igual, distinto |
| `<=`, `>=` | Menor o igual, mayor o igual |
| `serie.isin(values)` | Pertenencia a una colección de valores |
| `pd.isnull(obj)` | Detectar datos ausentes |
| `pd.notnull(obj)` | Detectar datos presentes |
| `&` | Y lógico elemento a elemento |
| `\|` | O lógico elemento a elemento |
| `~` | Negación de una máscara booleana |
| `^` | O exclusivo entre máscaras booleanas |
| `.any()` | Comprobar si algún elemento cumple |
| `.all()` | Comprobar si todos cumplen |

En filtros booleanos con corchetes, encierra cada comparación entre paréntesis:

```python
df[(df["Length"] > 7) & (df["Width"] < 8)]
```

**Precisión:** `any` y `all` reducen según el eje elegido; sobre un DataFrame devuelven por defecto un resultado por columna.

## 11. Expresiones regulares para seleccionar columnas

Usar, por ejemplo, `df.filter(regex=patron)`.

| Patrón Python | Coincidencia |
|---|---|
| `r'\.'` | Etiquetas que contienen un punto literal |
| `'Length$'` | Etiquetas que terminan en Length |
| `'^Sepal'` | Etiquetas que empiezan por Sepal |
| `'^x[1-5]$'` | Exactamente x1, x2, x3, x4 o x5 |
| `'^(?!Species$).*'` | Cualquier etiqueta salvo Species exactamente |

## 12. Resumir e inspeccionar datos

```python
df["w"].value_counts()   # Frecuencia de cada valor; excluye ausentes por defecto.
len(df)                  # Número de filas.
df.shape                 # Tupla (número de filas, número de columnas).
df["w"].nunique()        # Número de valores distintos; excluye ausentes por defecto.
df.describe()            # Resumen descriptivo; contenido según los tipos de datos.
```

Funciones de resumen del original, aplicables según el objeto y sus tipos:

| Método | Resultado |
|---|---|
| `sum()` | Suma |
| `count()` | Número de valores no ausentes |
| `median()` | Mediana |
| `quantile([0.25, 0.75])` | Cuantiles 25 % y 75 % |
| `min()` | Mínimo |
| `max()` | Máximo |
| `mean()` | Media |
| `var()` | Varianza |
| `std()` | Desviación estándar |
| `apply(function)` | Aplicar una función; el comportamiento depende del objeto y del eje |

**Precisión:** `DataFrame.apply` no significa necesariamente aplicar a cada elemento: por defecto pasa cada columna a la función. En pandas, `var()` y `std()` usan normalmente `ddof=1`, divisor N-1.

## 13. Agrupar datos: groupby

```python
df.groupby(by="col")       # Agrupar por los valores de una columna.
df.groupby(level="ind")    # Agrupar por un nivel del índice.
```

El resultado es un objeto `GroupBy`, al que se aplican agregaciones.

```python
df.groupby("col").size()                  # Número de filas de cada grupo.
df.groupby("col")["value"].count()      # Valores no ausentes por grupo.
df.groupby("col")["value"].mean()       # Media por grupo.
df.groupby("col")["value"].agg(function)
```

También se pueden aplicar funciones como `sum`, `min`, `max`, `median`, `std`, `var` y `quantile` a las columnas adecuadas.

**Precisión:** `size()` cuenta filas, incluso con datos ausentes; `count()` cuenta valores presentes por columna.

## 14. Ventanas: expanding y rolling

```python
df.expanding()   # Ventana acumulativa: incorpora las observaciones desde el inicio.
df.rolling(n)    # Ventana móvil de n observaciones.
```

Estos objetos necesitan una operación posterior para calcular un resultado:

```python
df["value"].expanding().mean()
df["value"].rolling(n).mean()
```

## 15. Datos ausentes: dropna y fillna

```python
df.dropna()       # Elimina filas que contienen algún valor ausente.
df.fillna(value)  # Sustituye valores ausentes por value.
```

**Precisión:** los ejemplos devuelven nuevos resultados; no modifican `df` automáticamente. Eliminar filas con cualquier ausente puede descartar información útil en otras columnas.

## 16. Crear columnas y agrupar por cuantiles

```python
df.assign(Area=lambda df: df.Length * df.Height)
# Devuelve un DataFrame con una nueva columna Area.

df["Volume"] = df.Length * df.Height * df.Depth
# Añade o sustituye Volume en df.

pd.qcut(df.col, n, labels=False)
# Divide los valores en n grupos basados en cuantiles y devuelve códigos.
```

**Precisión:** `qcut` busca grupos de tamaño aproximadamente igual, no intervalos de igual anchura. Los valores repetidos pueden impedir obtener los límites solicitados.

## 17. Transformaciones vectorizadas

```python
df.max(axis=1)                 # Máximo de cada fila, entre columnas compatibles.
df.min(axis=1)                 # Mínimo de cada fila, entre columnas compatibles.
df.clip(lower=-10, upper=10)   # Limita los valores al intervalo [-10, 10].
df.abs()                       # Valor absoluto de valores numéricos.
```

**Precisión:** el original llama a `max(axis=1)` y `min(axis=1)` «element-wise»; son reducciones por fila.

Desplazamientos, rangos y acumulados:

| Método | Efecto |
|---|---|
| `shift(1)` | Desplaza valores una posición hacia adelante en el orden de filas; introduce ausentes al inicio |
| `shift(-1)` | Desplaza valores una posición hacia atrás; introduce ausentes al final |
| `rank(method='dense')` | Ranking sin huecos entre grupos empatados |
| `rank(method='min')` | Los empates reciben la posición mínima del grupo |
| `rank(method='first')` | Desempata según el orden de aparición |
| `rank(pct=True)` | Ranking expresado como proporción |
| `cumsum()` | Suma acumulada |
| `cummax()` | Máximo acumulado |
| `cummin()` | Mínimo acumulado |
| `cumprod()` | Producto acumulado |

Muchas de estas transformaciones también pueden aplicarse dentro de grupos:

```python
df.groupby("col")["value"].cumsum()
```

**Precisión:** `shift` no rota circularmente como `np.roll`. El ranking porcentual no equivale a escalar los valores originales con min-max.

## 18. Gráficos

```python
df.plot.hist()                   # Histograma de las columnas numéricas seleccionadas.
df.plot.scatter(x="w", y="h")   # Dispersión: cada fila aporta un par de coordenadas.
```

## 19. Combinar tablas mediante claves: merge

Tablas de ejemplo de los diagramas del PDF:

```python
adf = pd.DataFrame({"x1": ["A", "B", "C"], "x2": [1, 2, 3]})
bdf = pd.DataFrame({"x1": ["A", "B", "D"], "x3": ["T", "F", "T"]})
```

### 19.1. Left join: conservar claves de la izquierda

```python
pd.merge(adf, bdf, how="left", on="x1")
```

```text
x1  x2  x3
A   1   T
B   2   F
C   3   NaN
```

### 19.2. Right join: conservar claves de la derecha

```python
pd.merge(adf, bdf, how="right", on="x1")
```

```text
x1  x2   x3
A   1    T
B   2    F
D   NaN  T
```

### 19.3. Inner join: solo claves presentes en ambas tablas

```python
pd.merge(adf, bdf, how="inner", on="x1")
```

```text
x1  x2  x3
A   1   T
B   2   F
```

### 19.4. Outer join: todas las claves de ambas tablas

```python
pd.merge(adf, bdf, how="outer", on="x1")
```

```text
x1  x2   x3
A   1    T
B   2    F
C   3    NaN
D   NaN  T
```

**Precisión:** las tablas de texto simplifican la representación de tipos. Un join con claves repetidas puede multiplicar filas; no implica una sola fila por clave.

## 20. Filtrar por coincidencia entre tablas: semi join y anti join

```python
adf[adf["x1"].isin(bdf["x1"])]
# Filas de adf cuya clave aparece en bdf: A y B.

adf[~adf["x1"].isin(bdf["x1"])]
# Filas de adf cuya clave no aparece en bdf: C.
```

Estas operaciones filtran filas de la izquierda; no incorporan columnas de la derecha.

## 21. Operaciones similares a conjuntos

Tablas del segundo diagrama:

```python
ydf = pd.DataFrame({"x1": ["A", "B", "C"], "x2": [1, 2, 3]})
zdf = pd.DataFrame({"x1": ["B", "C", "D"], "x2": [2, 3, 4]})
```

```python
pd.merge(ydf, zdf)
# Intersección para estas tablas: filas (B, 2) y (C, 3).

pd.merge(ydf, zdf, how="outer")
# Unión para estas tablas: (A, 1), (B, 2), (C, 3), (D, 4).

(
    pd.merge(ydf, zdf, how="outer", indicator=True)
    .query('_merge == "left_only"')
    .drop(columns=["_merge"])
)
# Diferencia: filas de ydf que no aparecen en zdf; aquí (A, 1).
```

**Precisión:** sin `on`, estos merges utilizan como claves las columnas comunes. Las equivalencias con conjuntos se ilustran con filas únicas; los merges no eliminan duplicados de forma general.

## 22. Índice de búsqueda por tarea

- Crear tabla: `DataFrame`, diccionario, MultiIndex (sección 2).
- Reorganizar ancho/largo: `melt`, `pivot` (sección 4).
- Juntar filas o columnas: `concat` (sección 4).
- Ordenar y renombrar: `sort_values`, `sort_index`, `rename` (sección 5).
- Seleccionar datos: filtros, `loc`, `iloc`, `at`, `iat`, `query` (secciones 6-10).
- Buscar columnas por patrón: `filter`, regex (sección 11).
- Frecuencias y estadística: `value_counts`, `nunique`, `describe`, `mean`, `std` (sección 12).
- Agrupar y agregar: `groupby`, `agg`, `size`, `count` (sección 13).
- Series móviles y acumuladas: `rolling`, `expanding`, `cumsum` (secciones 14 y 17).
- Limpiar ausentes: `dropna`, `fillna`, `isnull`, `notnull` (secciones 10 y 15).
- Crear variables: `assign`, asignación, `qcut` (sección 16).
- Gráficos: `hist`, `scatter` (sección 18).
- Combinar por claves: `merge`, left/right/inner/outer join (sección 19).
- Filtrar según otra tabla: `isin`, semi join, anti join (sección 20).
- Intersección, unión y diferencia de filas (sección 21).
