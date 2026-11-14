# Python: fundamentos y referencia de bolsillo

## Procedencia y uso

Adaptación textual en castellano del PDF **Real Python Pocket Reference** (3 páginas), publicado por **Real Python**.

Fuente local: `/Users/dsotovazquez/Documents/projects/cifo-ml/Python/class-notes__python-pocket-reference.pdf`.

- Recursos del autor: https://realpython.com/start-here/
- Búsqueda de tutoriales: https://realpython.com/search
- Primeros pasos: https://realpython.com/python-first-steps/
- Instalación: https://realpython.com/installing-python/
- Aplicaciones de Python: https://realpython.com/what-can-i-do-with-python/

Esta versión reorganiza el contenido para edición con nano, búsqueda textual y consulta con un LLM local. Los ejemplos son independientes, no un script que deba ejecutarse de principio a fin. Los comandos de terminal se separan del código Python. Se omite el texto promocional repetido. Las notas **Precisión** y **Nota añadida** aclaran puntos del original.

## 1. Intérprete y ejecución de scripts

Palabras clave: consola, shell, REPL, terminal, script, modo interactivo.

Desde la terminal:

```bash
python
python my_script.py
python -i my_script.py
```

- `python`: abre el intérprete interactivo.
- `python my_script.py`: ejecuta un archivo.
- `python -i my_script.py`: ejecuta el archivo y permanece en modo interactivo.
- En el intérprete, `exit()` termina la sesión.

**Nota añadida:** en algunos sistemas el ejecutable se llama `python3`. Los indicadores `$`, `>>>` y `PS>` del PDF son prompts; no forman parte de los comandos.

## 2. Comentarios

Un comentario comienza con `#`. Se recomienda un espacio después del símbolo y explicar el motivo del código cuando sea útil.

```python
# Esto es un comentario.
# print("Esta instrucción está comentada y no se ejecuta.")
print("Esta sí se ejecuta.")  # Comentario al final de una línea.
```

## 3. Tipos de datos y conversiones

Python tiene tipado dinámico: los objetos tienen un tipo y los nombres pueden referirse a objetos de distintos tipos durante la ejecución.

```python
type(42)                 # int
type(3.14)               # float
type("Hola")             # str
type(True)               # bool
type(None)               # NoneType
isinstance(3.14, float)   # True
issubclass(int, object)   # True
```

- `type(objeto)`: consulta el tipo.
- `isinstance(objeto, tipo)`: comprueba el tipo, considerando herencia.
- `issubclass(clase, base)`: comprueba relaciones entre clases.
- `None`: representa ausencia de valor, por ejemplo en un parámetro opcional.

Conversiones:

```python
int("42")       # 42
float("3.14")   # 3.14
str(42)         # "42"
bool(1)         # True
list("abc")     # ["a", "b", "c"]
```

**Nota añadida:** no todas las conversiones son válidas: `int("hola")` lanza `ValueError`. Para comprobar ausencia usa `valor is None`.

## 4. Variables y asignación

Palabras clave: snake_case, referencias, asignación múltiple, asignación aumentada.

Utiliza nombres descriptivos, normalmente en `snake_case`.

```python
name = "Leo"
age = 7
height = 5.6
is_cat = True
flaws = None

x, y = 10, 20
a = b = c = 0

counter = 0
counter += 1

numbers = [1, 2, 3]
numbers += [4, 5]

permissions = 1
write = 2
permissions |= write
```

- `+=`: suma o extensión, según el tipo.
- `|=`: asignación con OR; con enteros opera sobre bits y con conjuntos representa unión.

**Precisión:** la asignación encadenada no crea copias independientes. Con objetos mutables, por ejemplo `a = b = []`, ambos nombres se refieren a la misma lista. Una asignación aumentada puede modificar un objeto existente, según su tipo.

## 5. Cadenas de texto: str

### 5.1. Crear texto y secuencias de escape

```python
single = 'Hola'
double = "Mundo"
multi = """Texto de
varias líneas"""

salto = "Primera línea\nSegunda línea"
tabulacion = "Texto:\tvalor"
barra = "Una barra: \\"
raw = r"Texto:\tvalor"
```

- `\n`: salto de línea.
- `\t`: tabulación.
- `\\`: barra invertida literal en una cadena normal.
- Prefijo `r`: cadena raw; conserva las barras de secuencias como `\t`.

**Precisión:** las comillas simples y dobles son válidas. Usar dobles es una recomendación de estilo del original, no una obligación de Python.

### 5.2. Operaciones y métodos de cadenas

```python
"me" + "ow!"                 # "meow!"
"Meow!" * 3                  # "Meow!Meow!Meow!"
len("Python")                # 6
"a".upper()                  # "A"
"A".lower()                  # "a"
" a ".strip()                # "a"
"abc".replace("bc", "ha")     # "aha"
"a b".split()                # ["a", "b"]
"-".join(["a", "b"])         # "a-b"
```

### 5.3. Índices y slicing

```python
text = "Python"
text[0]      # "P"
text[-1]     # "n"
text[1:4]    # "yth"
text[:3]     # "Pyt"
text[3:]     # "hon"
text[::2]    # "Pto"
text[::-1]   # "nohtyP"
```

**Nota añadida:** los índices empiezan en cero; el límite final del slicing queda excluido. Las cadenas son inmutables.

### 5.4. Formatear texto: f-strings y format

```python
name = "Aubrey"
age = 2
f"Hello, {name}!"
f"{name} is {age} years old"
f"Debug: {age=}"  # "Debug: age=2"

template = "Hello, {name}! You're {age}."
template.format(name="Aubrey", age=2)
```

**Nota añadida:** para controlar los decimales mostrados:

```python
valor = 3.14159
f"{valor:.2f}"  # "3.14"
```

## 6. Números y operaciones matemáticas

| Expresión | Resultado o significado |
|---|---|
| `10 + 3` | 13, suma |
| `10 - 3` | 7, resta |
| `10 * 3` | 30, multiplicación |
| `10 / 3` | Aproximadamente 3.3333333333333335 |
| `10 // 3` | 3, división con redondeo hacia menos infinito |
| `10 % 3` | 1, resto |
| `2 ** 3` | 8, potencia |

```python
abs(-5)             # 5
round(3.7)          # 4
round(3.14159, 2)   # 3.14
min(3, 1, 2)        # 1
max(3, 1, 2)        # 3
sum([1, 2, 3])      # 6
```

**Nota añadida:** `//` no trunca siempre hacia cero: `-10 // 3` es `-4`. `round` utiliza desempate al par en los casos de mitad exacta y los flotantes tienen precisión limitada.

## 7. Condicionales, comparaciones y lógica

La indentación define los bloques; se recomiendan cuatro espacios por nivel.

```python
age = 18
if age < 13:
    category = "child"
elif age < 20:
    category = "teenager"
else:
    category = "adult"
```

| Operador | Significado |
|---|---|
| `==` | Igualdad |
| `!=` | Desigualdad |
| `<`, `<=` | Menor, menor o igual |
| `>`, `>=` | Mayor, mayor o igual |
| `and` | Conjunción |
| `or` | Disyunción |
| `not` | Negación |

```python
age = 20
has_car = True
is_weekend = False
is_holiday = True
is_raining = False

if age >= 18 and has_car:
    print("Roadtrip!")
if is_weekend or is_holiday:
    print("No work today.")
if not is_raining:
    print("You can go outside.")
```

**Nota añadida:** `and` y `or` cortocircuitan y devuelven uno de sus operandos, no necesariamente un booleano. Para máscaras de arrays NumPy o Series pandas se utilizan normalmente `&`, `|` y `~`, con comparaciones entre paréntesis.

## 8. Bucles: for, range, enumerate y while

```python
for i in range(5):  # 0, 1, 2, 3, 4
    print(i)

fruits = ["apple", "banana"]
for fruit in fruits:
    print(fruit)

for i, fruit in enumerate(fruits):
    print(f"{i}: {fruit}")
```

`range` excluye el límite final. `enumerate` produce pares de índice y elemento; comienza en cero por defecto.

```python
while True:
    user_input = input("Escribe 'quit' para salir: ")
    if user_input == "quit":
        break
    print(f"Has escrito: {user_input}")
```

Control de bucles:

```python
for i in range(10):
    if i == 3:
        continue
    if i == 7:
        break
    print(i)
# Imprime: 0, 1, 2, 4, 5, 6.
```

- `continue`: pasa a la siguiente iteración.
- `break`: sale del bucle más interno.
- Evita condiciones de `while` que nunca permitan terminar, salvo que exista una salida deliberada.

## 9. Funciones y valores de retorno

```python
def greet():
    return "Hello!"


def greet_person(name):
    return f"Hello, {name}!"


def add(x, y=10):
    return x + y


greet()                  # "Hello!"
greet_person("Bartosz")  # "Hello, Bartosz!"
add(5, 3)                # 8
add(7)                   # 17
```

- `def`: define una función.
- Los paréntesis realizan la llamada.
- `return`: devuelve un resultado y termina la función.
- Sin un `return` con valor, el resultado es `None`.

Devolver varios resultados mediante una tupla y desempaquetarlos:

```python
def get_min_max(numbers):
    return min(numbers), max(numbers)


minimum, maximum = get_min_max([1, 5, 3])
```

## 10. Funciones integradas de inspección

| Función | Uso |
|---|---|
| `callable(obj)` | Comprueba si el objeto es invocable |
| `dir(obj)` | Lista nombres de atributos disponibles; sin argumento lista nombres del ámbito actual |
| `globals()` | Diccionario del espacio global actual |
| `locals()` | Mapeo que representa los nombres del ámbito local |
| `hash(obj)` | Hash de un objeto hashable |
| `id(obj)` | Identidad del objeto durante su vida |
| `repr(obj)` | Representación orientada a inspección y depuración |

**Precisión:** un hash no identifica de forma única un objeto. `id` puede reutilizarse cuando un objeto deja de existir.

## 11. Lambda, map y filter

```python
square = lambda x: x**2
result = square(5)  # 25

numbers = [1, 2, 3, 4]
squared = list(map(lambda x: x**2, numbers))  # [1, 4, 9, 16]
evens = list(filter(lambda x: x % 2 == 0, numbers))  # [2, 4]
```

- `lambda`: función anónima formada por una expresión.
- `map`: aplica una función a elementos de un iterable.
- `filter`: conserva elementos cuyo predicado es verdadero.
- `list` materializa los iteradores de estos ejemplos.

## 12. Clases, instancias, atributos y métodos

Una clase define comportamiento y datos para sus instancias. `self` es el nombre convencional del primer parámetro de los métodos de instancia.

```python
class Dog:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def bark(self):
        return f"{self.name} says Woof!"


my_dog = Dog("Frieda", 3)
print(my_dog.bark())  # Frieda says Woof!
```

**Precisión:** el original llama constructor a `__init__`. Más exactamente, inicializa una instancia ya creada; `__new__` participa en su creación.

Atributos de clase, atributos de instancia y métodos de clase:

```python
class Cat:
    species = "Felis catus"

    def __init__(self, name):
        self.name = name

    def meow(self):
        return f"{self.name} says Meow!"

    @classmethod
    def create_kitten(cls, name):
        return cls(f"Baby {name}")
```

- `species`: atributo de clase.
- `name`: atributo de cada instancia.
- `@classmethod`: recibe la clase como primer argumento, convencionalmente `cls`.

Herencia y redefinición de métodos:

```python
class Animal:
    def __init__(self, name):
        self.name = name

    def speak(self):
        pass


class Dog(Animal):
    def speak(self):
        return f"{self.name} barks!"
```

`pass` no realiza ninguna operación; permite un bloque vacío sintácticamente válido.

## 13. Excepciones y manejo de errores

```python
try:
    number = int(input("Introduce un número: "))
    result = 10 / number
except ValueError:
    print("No es un número entero válido.")
except ZeroDivisionError:
    print("No se puede dividir entre cero.")
else:
    print(f"Resultado: {result}")
finally:
    print("Se ha intentado el cálculo.")
```

- `except`: trata un tipo de excepción.
- `else`: se ejecuta si el bloque `try` termina normalmente sin una excepción.
- `finally`: se ejecuta al abandonar el bloque durante el flujo normal de Python, incluso al propagarse una excepción.

**Precisión:** «finally siempre se ejecuta» no cubre terminaciones abruptas del proceso, como un cierre forzado del sistema.

| Excepción | Causa típica |
|---|---|
| `ValueError` | Valor no admisible |
| `TypeError` | Tipo u operación incompatible |
| `IndexError` | Índice fuera de rango |
| `KeyError` | Clave inexistente |
| `FileNotFoundError` | Archivo o ruta inexistentes |

Lanzar una excepción:

```python
def validate_age(age):
    if age < 0:
        raise ValueError("La edad no puede ser negativa")
    return age
```

## 14. Colecciones: visión general

Las colecciones almacenan varios elementos; las colecciones tratadas aquí permiten iterar y consultar su longitud con `len`. Las cadenas también son secuencias.

| Tipo | Características |
|---|---|
| `list` | Secuencia mutable, admite repetidos |
| `tuple` | Secuencia inmutable |
| `set` | Elementos hashables sin duplicados y sin orden de iteración garantizado |
| `dict` | Pares clave-valor; claves hashables y únicas; conserva orden de inserción |

`in` comprueba pertenencia; en un diccionario comprueba claves.

## 15. Listas: list

```python
empty = []
nums = [5]
mixed = [1, "two", 3.0, True]

nums.append("x")        # Añadir un elemento al final.
nums.insert(0, "y")     # Insertar en una posición.
nums.extend(["z", 5])   # Añadir los elementos de un iterable.
nums.remove("x")        # Eliminar la primera coincidencia.
last = nums.pop()       # Extraer y devolver el último elemento.

fruits = ["banana", "apple", "orange"]
fruits[0]              # "banana"
fruits[-1]             # "orange"
"apple" in fruits      # True
len(fruits)            # 3
```

**Nota añadida:** `append` añade un objeto; `extend` añade cada elemento del iterable. Los métodos anteriores modifican la lista; `pop` devuelve el elemento extraído.

## 16. Tuplas y desempaquetado

```python
point = (3, 4)
single = (1,)
empty = ()

x, y = point
# x = 3; y = 4.

first, *rest = (1, 2, 3, 4)
# first = 1; rest = [2, 3, 4].
```

La coma crea la tupla de un elemento: `(1)` es un entero, `(1,)` es una tupla.

**Nota añadida:** una tupla es inmutable, pero puede contener objetos mutables, como una lista que sí puede modificarse.

## 17. Conjuntos: set

```python
a = {1, 2, 3}
b = set([3, 4, 4, 5])  # {3, 4, 5}

a | b  # Unión: {1, 2, 3, 4, 5}
a & b  # Intersección: {3}
a - b  # Diferencia: {1, 2}
a ^ b  # Diferencia simétrica: {1, 2, 4, 5}
```

**Nota añadida:** el orden mostrado puede variar. El conjunto vacío se crea con `set()`, no con `{}`, que crea un diccionario. Los elementos deben ser hashables.

## 18. Diccionarios: dict

```python
empty = {}
pet = {"name": "Leo", "age": 42}

pet["sound"] = "Purr!"   # Añadir.
pet["age"] = 7           # Actualizar.
age = pet.get("age", 0)  # Consultar con valor por defecto.
del pet["sound"]         # Eliminar.
removed_age = pet.pop("age")  # Eliminar y devolver.

pet = {"name": "Frieda", "sound": "Bark!"}
pet.keys()    # Vista de claves.
pet.values()  # Vista de valores.
pet.items()   # Vista de pares (clave, valor).
```

**Nota añadida:** `pet[clave]` lanza `KeyError` si la clave no existe; `get` puede devolver un valor por defecto. Las vistas reflejan los cambios posteriores del diccionario.

## 19. Comprensiones y expresiones generadoras

```python
squares = [x**2 for x in range(10)]
evens = [x for x in range(20) if x % 2 == 0]
matrix = [[i * j for j in range(3)] for i in range(3)]

word_lengths = {word: len(word) for word in ["hello", "world"]}
unique_lengths = {len(word) for word in ["who", "what", "why"]}

sum_squares = sum(x**2 for x in range(1000))
```

- Corchetes: comprensión de lista.
- Llaves con `clave: valor`: comprensión de diccionario.
- Llaves con una expresión: comprensión de conjunto.
- Expresión generadora: produce valores de manera diferida, sin crear la lista completa.

**Precisión:** las comprensiones suelen ser eficientes frente a un bucle equivalente que añade elementos a una lista, pero no son siempre más rápidas. La legibilidad y el trabajo realizado importan.

## 20. Leer y escribir archivos

Palabras clave: entrada/salida, I/O, open, with, UTF-8, context manager.

```python
# Leer todo el contenido.
with open("file.txt", mode="r", encoding="utf-8") as file:
    content = file.read()

# Leer línea a línea.
with open("file.txt", mode="r", encoding="utf-8") as file:
    for line in file:
        print(line.strip())

# Escribir; reemplaza el contenido existente.
with open("output.txt", mode="w", encoding="utf-8") as file:
    file.write("Hello, World!\n")

# Añadir al final.
with open("log.txt", mode="a", encoding="utf-8") as file:
    file.write("New log entry\n")
```

`with` gestiona el cierre del archivo al salir del bloque. `strip()` elimina espacios y saltos en ambos extremos, no solo el salto final. Las rutas relativas se interpretan desde el directorio de trabajo.

## 21. Imports, módulos y paquetes

Agrupa importaciones de biblioteca estándar, dependencias de terceros y módulos propios. Prefiere imports explícitos.

```python
import math
result = math.sqrt(16)

from math import sqrt
result = sqrt(16)

import numpy as np
array = np.array([1, 2, 3])
```

El original incluye `from math import *` como forma desaconsejada: introduce muchos nombres y puede producir conflictos.

Patrones de importación para un paquete existente:

```python
import package.module
from package import module
from package.subpackage import module
from package.module import function, Class
from package.module import name as alias
```

## 22. Entornos virtuales: venv

Los entornos virtuales separan los paquetes del proyecto de otros entornos y de la instalación global.

Terminal, creación:

```bash
python -m venv .venv
```

Activación en Linux o macOS:

```bash
source .venv/bin/activate
```

Activación en Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

Desactivación:

```bash
deactivate
```

**Nota añadida:** un `venv` no es una barrera de seguridad ni limita el acceso a archivos o la ejecución de comandos. En notebooks, selecciona también el kernel correspondiente al entorno.

## 23. Paquetes, pip y requirements

PyPI, Python Package Index, es el repositorio principal de paquetes de terceros para Python.

```bash
python -m pip install requests
python -m pip freeze > requirements.txt
python -m pip install -r requirements.txt
```

- `install`: instala en el entorno del intérprete elegido.
- `freeze`: escribe una lista de paquetes instalados con sus versiones.
- `-r`: instala desde un archivo de requisitos.

**Nota añadida:** `freeze` refleja el entorno, incluidas dependencias transitivas; no determina por sí mismo qué paquetes usa realmente el proyecto.

## 24. Valores verdaderos y falsos: truthy / falsy

| Verdaderos en contexto booleano | Falsos en contexto booleano |
|---|---|
| `-42` | `0` |
| `3.14` | `0.0` |
| `"John"` | `""` |
| `[1, 2, 3]` | `[]` |
| `("apple", "banana")` | `()` |
| `{"key": None}` | `{}` |
| | `None` |

**Nota añadida:** también son falsos `False` y un conjunto vacío. Un diccionario no vacío es verdadero aunque todos sus valores sean `None`. Las reglas booleanas de arrays NumPy de varios elementos son distintas: requieren una reducción explícita como `any` o `all`.

## 25. Construcciones prácticas

Intercambiar variables:

```python
a, b = 10, 20
a, b = b, a
```

Aplanar una lista de listas:

```python
matrix = [[1, 2, 3], [4, 5, 6], [7, 8, 9]]
flat = [item for sublist in matrix for item in sublist]
# [1, 2, 3, 4, 5, 6, 7, 8, 9]
```

Eliminar duplicados y contar frecuencias:

```python
from collections import Counter

my_list = [3, 1, 3, 2, 1]
unique_unordered = list(set(my_list))
unique = list(dict.fromkeys(my_list))  # [3, 1, 2], conserva la primera aparición.
counts = Counter(my_list)             # Frecuencias: 3 aparece 2 veces, 1 dos y 2 una.
```

Los ejemplos con conjuntos y claves de diccionario requieren elementos hashables.

## 26. Índice por tarea y términos de búsqueda

- Ejecutar Python, abrir consola, REPL o script: sección 1.
- Comentar código: sección 2.
- Consultar tipos, convertir valores, None: sección 3.
- Variables, asignación, snake_case, operadores aumentados: sección 4.
- Texto, cadenas, escapes, raw strings, slicing, f-strings: sección 5.
- Aritmética, potencias, división, resto, redondeo: sección 6.
- Condiciones, comparaciones, and, or, not: sección 7.
- Repetición, range, enumerate, break, continue, while: sección 8.
- Funciones, parámetros, return, desempaquetado: sección 9.
- Inspección, dir, callable, hash, identidad, repr: sección 10.
- Lambda, map y filter: sección 11.
- Clases, objetos, self, métodos, herencia, classmethod: sección 12.
- Errores, try, except, else, finally, raise: sección 13.
- Listas, tuplas, conjuntos y diccionarios: secciones 14-18.
- Comprensiones y generadores: sección 19.
- Archivos, lectura, escritura, UTF-8, with: sección 20.
- Importaciones, módulos y paquetes: sección 21.
- Entornos virtuales, activación, venv: sección 22.
- Instalar dependencias, pip, PyPI, requirements: sección 23.
- Truthy, falsy, booleanos: sección 24.
- Intercambiar variables, aplanar listas, duplicados, Counter: sección 25.
