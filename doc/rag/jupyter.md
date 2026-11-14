# Jupyter Notebook: hoja de consulta textual

## Procedencia y alcance

Adaptación textual en castellano de la imagen **Jupyter Notebook Cheat Sheet**, publicada por **Edureka** (https://www.edureka.co/).

Fuente local: `/Users/dsotovazquez/Documents/projects/cifo-ml/Jupyter Notebooks/Jupyter_Notebook_CheatSheet.png`.

La imagen muestra la interfaz de **Jupyter Notebook clásico**. Sus menús, ciertos tipos de celda y algunos atajos son históricos y pueden diferir en Notebook moderno, JupyterLab o VS Code. Esta referencia conserva el contenido conceptual, convierte las capturas en listas y distingue aclaraciones mediante **Precisión** o **Nota añadida**.

Los bloques `python` con magias IPython son para celdas de un notebook con kernel IPython, no para scripts Python normales. Los comandos y ejemplos son independientes.

## 1. Qué es Jupyter Notebook

Aplicación web de código abierto para crear y compartir documentos que combinan:

- Código ejecutable.
- Texto explicativo y Markdown.
- Fórmulas y ecuaciones.
- Resultados, tablas y visualizaciones.

Se utiliza para limpieza y transformación de datos, simulación, estadística, visualización y machine learning.

**Nota añadida:** el archivo `.ipynb` guarda celdas, metadatos y resultados guardados. El kernel es el proceso que ejecuta código y mantiene el estado de la sesión. Guardar el notebook no guarda automáticamente las variables del kernel como una sesión recuperable.

## 2. Crear, abrir, guardar y exportar notebooks

Menú histórico **File**:

| Acción | Función |
|---|---|
| New Notebook | Crear un notebook y elegir un kernel |
| Open | Abrir un notebook existente |
| Make a Copy | Crear una copia del notebook |
| Save as | Guardar con otro nombre o destino, según interfaz |
| Rename | Cambiar el nombre |
| Save and Checkpoint | Guardar y crear o actualizar un checkpoint |
| Revert to Checkpoint | Volver a un checkpoint disponible |
| Print Preview | Previsualizar una versión para imprimir |
| Download as | Exportar a otro formato |
| Close and Halt | Cerrar el notebook y detener su kernel |

Formatos de exportación mostrados: notebook IPython/Jupyter, Python, HTML, Markdown y PDF.

**Precisión:** formatos y opciones dependen de la interfaz y las herramientas instaladas. La exportación a PDF puede necesitar componentes adicionales. Un checkpoint no sustituye un historial de versiones con Git.

**Nota añadida:** cerrar una pestaña del navegador no garantiza detener el kernel o el servidor.

## 3. Editar y organizar celdas

Menú histórico **Edit**:

- Cortar y copiar celdas.
- Pegar celdas arriba, abajo o reemplazando la selección.
- Eliminar celdas y deshacer su eliminación.
- Dividir una celda en la posición del cursor.
- Combinar una celda con la anterior o la siguiente.
- Mover celdas arriba o abajo.
- Editar metadatos del notebook.
- Buscar y reemplazar.
- Cortar, copiar o pegar adjuntos de celdas.
- Insertar una imagen.

**Nota añadida:** el portapapeles de celdas y el de texto pueden tener comandos distintos. Los adjuntos incrustados forman parte del notebook; las imágenes enlazadas por ruta deben conservarse junto al proyecto.

## 4. Opciones de visualización

Menú histórico **View**:

| Opción | Uso |
|---|---|
| Toggle Header | Mostrar u ocultar la cabecera con nombre y logo |
| Toggle Toolbar | Mostrar u ocultar la barra de herramientas |
| Toggle Line Numbers | Mostrar u ocultar números de línea |
| Cell Toolbar | Elegir herramientas adicionales de celda |

En otras interfaces, estas funciones pueden estar en ajustes, menús contextuales o la paleta de comandos.

## 5. Insertar celdas

Menú histórico **Insert**:

- **Insert Cell Above**: insertar encima de la celda seleccionada.
- **Insert Cell Below**: insertar debajo.

Una celda nueva puede configurarse como código, Markdown o Raw según el contenido deseado.

## 6. Modos de interacción y atajos

Palabras clave: modo comando, modo edición, teclado, ejecutar, insertar, borrar.

- **Modo edición:** el cursor está dentro de una celda y se escribe contenido.
- **Modo comando:** las teclas controlan la celda o el notebook.
- `Enter`: entrar en edición desde modo comando.
- `Esc`: salir de edición y entrar en modo comando.

### 6.1. Atajos clásicos de celdas

| Atajo | Acción |
|---|---|
| `Shift + Enter` | Ejecutar la celda y seleccionar la siguiente; puede crearla si se está al final |
| `Ctrl + Enter` | Ejecutar la celda sin avanzar |
| `Alt + Enter` / `Option + Enter` | Ejecutar e insertar una celda debajo |
| `Esc`, luego `A` | Insertar celda arriba |
| `Esc`, luego `B` | Insertar celda abajo |
| `Esc`, luego `D`, luego `D` | Eliminar la celda seleccionada |
| `Esc`, luego `Y` | Convertir en celda de código |
| `Esc`, luego `M` | Convertir en celda Markdown |
| `Esc`, luego `R` | Convertir en celda Raw |
| `Shift + M` en modo comando | Combinar celdas seleccionadas o combinar con la siguiente, según selección |

**Precisión:** las secuencias como `Esc`, `D`, `D` se pulsan sucesivamente, no todas a la vez. Los atajos pueden cambiar por plataforma, interfaz, personalización o extensiones.

### 6.2. Atajos de texto y guardado de la imagen

La hoja utiliza notación de macOS:

| Atajo | Acción indicada |
|---|---|
| `Cmd + A` | Seleccionar todo el texto, según foco |
| `Cmd + C` | Copiar |
| `Cmd + V` | Pegar |
| `Cmd + Z` | Deshacer |
| `Cmd + Y` | Rehacer, según aplicación y configuración |
| `Cmd + S` | Guardar |
| `Cmd + ]` | Aumentar sangría, si está asignado |
| `Cmd + [` | Reducir sangría, si está asignado |

**Precisión:** la imagen también presenta `Cmd + A/B` como inserción de celdas. No conviene usarlo como referencia general: en modo comando clásico la inserción se hace con `A/B` sin Cmd. Para rehacer y sangrar, consulta los atajos reales de tu editor.

### 6.3. Encabezados Markdown

El original lista `Esc`, `1` y `Esc`, `n` para convertir a encabezados. Son referencias del flujo clásico/histórico.

Para una forma portable, usa una celda Markdown con:

```markdown
# Título de nivel 1
## Título de nivel 2
### Título de nivel 3
```

### 6.4. Nota específica para VS Code

**Nota añadida:** no se presupone que los atajos clásicos funcionen igual en VS Code. Consulta su editor de métodos abreviados y los comandos del notebook; la extensión Jupyter Keymaps puede añadir equivalencias. No necesitas instalar extensiones adicionales para comprender los conceptos de esta hoja.

## 7. Ejecutar celdas y gestionar resultados

Menú histórico **Cell**:

| Acción | Función |
|---|---|
| Run Cells | Ejecutar las celdas seleccionadas |
| Run Cells and Select Below | Ejecutar y seleccionar la celda siguiente |
| Run Cells and Insert Below | Ejecutar e insertar una celda debajo |
| Run All | Ejecutar todas las celdas |
| Run All Above | Ejecutar las anteriores a la actual |
| Run All Below | Ejecutar la actual y las posteriores, según interfaz |
| Cell Type | Cambiar entre código, Markdown y Raw |
| Current Outputs | Mostrar, contraer o borrar la salida de la celda |
| All Output | Operaciones sobre las salidas de todas las celdas |

**Corrección:** seleccionar la celda inferior no equivale siempre a insertar una nueva: la imagen mezcla ambas descripciones. Comprueba si el comando dice Select o Insert.

**Nota añadida:** borrar salidas no borra variables ni deshace cálculos. Ejecutar celdas fuera de orden puede dejar resultados incoherentes respecto al código visible.

## 8. Kernel: interrumpir, reiniciar y detener

Palabras clave: estado, memoria, variables, interrupt, restart, shutdown.

| Acción | Función |
|---|---|
| Interrupt | Solicitar la interrupción del cálculo actual |
| Restart | Reiniciar el kernel; se pierde su estado en memoria |
| Restart & Clear Output | Reiniciar el kernel y borrar las salidas del notebook |
| Restart & Run All | Reiniciar y ejecutar todas las celdas en orden |
| Reconnect | Volver a conectar la interfaz al kernel, cuando corresponda |
| Shutdown | Detener el kernel |
| Change Kernel | Seleccionar otro kernel o entorno de ejecución |

**Correcciones:**

- `Restart & Clear Output` reinicia, no solo interrumpe.
- `Shutdown` detiene el kernel, no necesariamente todos los notebooks del servidor.
- `Reconnect` no implica por sí mismo que el notebook sea remoto.

**Nota añadida:** `Interrupt` no revierte cambios ya realizados ni garantiza que cualquier operación se detenga inmediatamente. Reiniciar elimina variables del kernel, pero no deshace archivos escritos o peticiones externas.

Para comprobar reproducibilidad, guarda el trabajo y utiliza **Restart & Run All**: el notebook debería poder ejecutarse sin depender de variables de sesiones anteriores.

## 9. Widgets interactivos

Los widgets permiten introducir controles interactivos, como deslizadores, selectores o botones.

Menú histórico **Widgets**:

- **Save Notebook Widget State**: guardar el estado de widgets compatible con el notebook.
- **Clear Notebook Widget State**: borrar ese estado guardado.
- **Download Widget State**: descargar el estado/modelos de widgets.
- **Embed Widgets**: generar una representación incrustada compatible.

**Precisión:** guardar o incrustar un widget no garantiza que todos sus comportamientos funcionen sin un kernel. La interacción que necesita cálculos Python requiere un backend de ejecución; algunos comportamientos pueden funcionar solo con JavaScript.

## 10. Ayuda

Menú histórico **Help**:

- Tour de la interfaz.
- Consulta de atajos de teclado.
- Edición de atajos.
- Ayuda de Notebook y Markdown.
- Referencias de Python, IPython, NumPy, SciPy, Matplotlib, SymPy y pandas.
- Información sobre la aplicación: About.

La disponibilidad y ubicación de los enlaces cambia según interfaz y versión.

## 11. Comandos mágicos de IPython: concepto

Las magias son comandos del entorno **IPython**, no sintaxis general del lenguaje Python.

- `%nombre`: magia de línea.
- `%%nombre`: magia de celda, cuando la función la ofrece.

**Nota añadida:** su disponibilidad depende del kernel y del frontend. Un kernel que no sea IPython no tiene por qué reconocerlas.

## 12. Descubrir magias y ayuda rápida

| Comando | Uso |
|---|---|
| `%magic` | Mostrar documentación sobre el sistema de magias |
| `%automagic` | Activar o desactivar llamadas a ciertas magias sin escribir `%` |
| `%quickref` | Mostrar una referencia rápida de IPython |

```ipython
%magic
%automagic
%quickref
```

**Nota añadida:** escribir explícitamente `%` evita ambigüedades con nombres de variables y deja más claro que se trata de una magia.

## 13. Historial y publicación de fragmentos

```ipython
%hist
```

`%hist`, alias de `%history`, consulta el historial de entradas. No debe interpretarse como una impresión automática de todos los resultados calculados.

La hoja también presenta:

```ipython
%pastebin 3 18-20 ~1/1-5
```

**Corrección importante:** `%pastebin` no pega líneas dentro de la sesión: publica un fragmento del historial mediante un servicio externo, cuando esa función y su servicio están disponibles. No lo utilices con claves, datos privados ni código que no quieras compartir. Los argumentos seleccionan entradas o rangos del historial; no son datos de tu notebook por defecto.

## 14. Depuración interactiva

```ipython
%debug
%pdb
```

- `%debug`: abre el depurador, normalmente para examinar la última excepción si se usa sin argumentos.
- `%pdb`: activa o desactiva la entrada automática al depurador tras una excepción.

La interacción y compatibilidad dependen del frontend.

## 15. Pegar código con cpaste

```ipython
%cpaste
```

Abre un modo especial para pegar código, principalmente en IPython de terminal.

**Precisión:** no es una operación portable para todas las interfaces de notebook; normalmente se pega directamente dentro de una celda. La hoja mezcla funciones del shell IPython con funciones de la aplicación Notebook.

## 16. Limpiar el espacio de nombres e inspeccionar variables

```ipython
%reset
%who
%who_ls
%whos
%xdel variable
```

| Magia | Uso |
|---|---|
| `%reset` | Restablecer el espacio de nombres del usuario; normalmente pide confirmación |
| `%who` | Mostrar nombres de variables definidas por el usuario |
| `%who_ls` | Devolver una lista de esos nombres |
| `%whos` | Mostrar una tabla con información adicional |
| `%xdel variable` | Eliminar el nombre e intentar limpiar referencias internas de IPython a ese objeto |

**Precisión:** `%reset` no equivale a reiniciar el proceso del kernel. `%xdel` no garantiza eliminar todas las referencias que tu propio código pueda mantener al objeto.

## 17. Ejecutar scripts y medir tiempos

```ipython
%run script.py
%time resultado = sum(range(100000))
```

- `%run`: ejecutar un script desde IPython.
- `%time`: medir una ejecución de una instrucción; los campos reportados dependen del entorno.

**Nota añadida:** para comparar rendimiento suele ser más útil repetir las medidas:

```ipython
%timeit sum(range(100000))
```

`%timeit` no aparece en la imagen original y se añade como complemento. Las medidas en notebooks dependen de la carga del equipo y del trabajo medido; evita confundir una ejecución con un estudio de rendimiento estable.

## 18. Diferencias entre archivo, interfaz y kernel

**Nota añadida de síntesis:**

| Elemento | Función |
|---|---|
| Notebook `.ipynb` | Documento con celdas, metadatos y salidas guardadas |
| Interfaz Notebook, JupyterLab o VS Code | Editor y representación de las celdas |
| Kernel | Proceso que ejecuta código y conserva variables |
| Servidor Jupyter | Servicio que gestiona acceso y sesiones, según despliegue |

Guardar, borrar salidas, reiniciar el kernel y detener el servidor son acciones diferentes.

## 19. Índice de búsqueda por tarea

- Qué es Jupyter y qué guarda un notebook: secciones 1 y 18.
- Crear, abrir, guardar, copiar, exportar, checkpoints: sección 2.
- Cortar, copiar, pegar, mover, dividir y combinar celdas: sección 3.
- Cabecera, barra de herramientas y números de línea: sección 4.
- Insertar celdas: sección 5.
- Atajos, modo comando, modo edición, Markdown, diferencias con VS Code: sección 6.
- Ejecutar todas, ejecutar arriba/abajo, borrar resultados: sección 7.
- Interrumpir, reiniciar, cambiar o detener kernel, reproducibilidad: sección 8.
- Widgets y estado interactivo: sección 9.
- Ayuda y documentación: sección 10.
- Magias IPython, %, %%: sección 11.
- magic, automagic, quickref: sección 12.
- Historial y pastebin: sección 13.
- Debug y pdb: sección 14.
- Pegar código con cpaste: sección 15.
- Limpiar o inspeccionar variables, reset, who, whos, xdel: sección 16.
- Ejecutar scripts y medir tiempos, run, time, timeit: sección 17.
