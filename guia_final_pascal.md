# Guía de Referencia Rápida — Final de Pascal

Material de consulta dividido por tema para practicar simulacros de examen en papel.

---

## 0. Base de Pascal y "Ojo de Compilador" (Lápiz y Papel)

### Estructura obligatoria del programa
```pascal
program nombre_programa;

const
  MAXIMO = 10;

type
  { Definición de tipos propios: vectores, matrices, registros, archivos }

var
  { Declaración de TODAS las variables usadas en el programa }

begin
  { Instrucciones }
end.
```
*Nota: si no se usan constantes o tipos propios, omitir la palabra `const` o `type` (nunca dejar un bloque vacío).*

### Tipos de datos principales
| Tipo | Uso | Detalle clave |
|---|---|---|
| `integer` | Enteros chicos | Rango en modo estándar: `-32768` a `32767` |
| `longint` | Enteros grandes | Usar para DNI, códigos largos o sumas grandes |
| `real` | Decimales | Imprimir con formato `:0:2` (2 decimales) |
| `string[30]` | Texto con largo fijo | Obligatorio con largo fijo en archivos binarios |
| `char` | Un solo carácter | Va entre comillas simples (`'a'`, `'S'`) |
| `boolean` | Lógico | Valores `true` o `false` |

### Operadores
- **Aritméticos:** `+` (suma), `-` (resta), `*` (multiplicación), `/` (división real — **siempre devuelve `real`**), `div` (división entera, sin decimales), `mod` (resto de la división entera).
  - *Ejemplo:* `135 div 60` = `2` (horas); `135 mod 60` = `15` (minutos).
  - *Paridad:* `(num mod 2) = 0` es par; `(num mod 2) <> 0` es impar.
- **Asignación vs Comparación:** `:=` asigna (guarda valor); `=` compara (en `if` o `while`).
- **Relacionales:** `=`, `<>` (distinto), `<`, `>`, `<=`, `>=`.
- **Lógicos:** `and`, `or`, `not`. **Siempre usar paréntesis** alrededor de cada condición:
  `while (i <= contador) and (not encontrado) do`

### Estructuras de control
- **`for`:** cuando se conoce la cantidad exacta de vueltas (`for i := 1 to N do`, o al revés `downto`).
- **`while`:** pregunta **antes** de entrar (puede ejecutarse 0 veces). Ideal para carga con corte y búsquedas.
- **`repeat ... until condicion;`:** pregunta **al final** (se ejecuta al menos 1 vez). No requiere `begin ... end;` adentro. Ideal para menús.
- **`case opcion of ... end;`**: selección múltiple por valores exactos (`1:`, `'a':`, etc.).

### Checklist de "Ojo de Compilador" (revisar en la hoja antes de entregar)
1. ¿Están **todas** las variables declaradas en `var` con su tipo correcto?
2. ¿Se usó `:=` para asignar y `=` para comparar?
3. ¿Se inicializaron en `0` todos los **contadores** y **acumuladores**, y en `false` todas las **banderas** `encontrado`?
4. ¿Todos los `if`, `else`, `for` y `while` con **2 o más instrucciones** tienen `begin ... end;`?
5. ¿NO hay punto y coma `;` justo antes de ningún `else`?
6. ¿Cada `Reset`, `Rewrite` y `Append` tiene su correspondiente `Close`?
7. ¿El programa cierra con `end.` (con punto)?

---

## 1. Arreglos (Vectores)

- **Definición:** colección **homogénea** (todos los elementos del mismo tipo) y de **tamaño fijo**.
- **Declaración:**
  ```pascal
  const
    MAXIMO = 10;
  type
    TVector = array[1..MAXIMO] of integer;
  var
    lista: TVector;
    i, contador: integer;
  ```
- **Regla de índices:** adentro de `[...]` siempre va una **posición** (`i` o `contador`); a la derecha de `:=` va el **dato**.

### Patrones clave en vectores
1. **Carga fija:** `for i := 1 to MAXIMO do ReadLn(lista[i]);`
2. **Carga con `while` (tamaño físico `MAXIMO` vs tamaño lógico `contador`):**
   ```pascal
   contador := 0;
   ReadLn(valor);
   while (valor <> 0) and (contador < MAXIMO) do
   begin
     contador := contador + 1;
     lista[contador] := valor;
     if contador < MAXIMO then
       ReadLn(valor);
   end;
   ```
3. **Máximo y mínimo:** inicializar SIEMPRE con el **primer elemento real** (`maximo := lista[1]; pos_max := 1;`), nunca en `0`, y recorrer desde `2` hasta `contador`.
4. **Búsqueda secuencial:**
   ```pascal
   i := 1;
   encontrado := false;
   while (i <= contador) and (not encontrado) do
   begin
     if lista[i] = buscado then
       encontrado := true
     else
       i := i + 1;
   end;
   { Recien AFUERA del while evaluar: if encontrado then ... else ... }
   ```
5. **Modificación en posición `i`:** `lista[i] := nuevo_valor;`
6. **Baja física (corrimiento a la izquierda):**
   ```pascal
   for j := i to contador - 1 do
     lista[j] := lista[j + 1];
   contador := contador - 1;
   ```
7. **Apareo / Merge (teoría de examen):** combina dos vectores/archivos **previamente ordenados** por el mismo criterio para generar un tercero ordenado.

---

## 2. Matrices

- **Definición:** arreglo bidimensional (**filas y columnas**), homogéneo. Acceso siempre con **`tabla[fila, columna]`** (primero fila, después columna).
- **Declaración:**
  ```pascal
  const
    FILAS = 3;
    COLUMNAS = 4;
  type
    TMatriz = array[1..FILAS, 1..COLUMNAS] of integer;
  var
    tabla: TMatriz;
    f, c: integer;
  ```
- **Regla de oro:** el `for` de **afuera** fija el grupo que querés procesar por separado.

### Patrones clave en matrices
1. **Imprimir como tabla:**
   ```pascal
   for f := 1 to FILAS do
   begin
     for c := 1 to COLUMNAS do
       Write(tabla[f, c]:4);
     WriteLn; { siempre AFUERA del for c }
   end;
   ```
2. **Suma por fila (`f` afuera, `c` adentro):** reiniciar `suma_fila := 0;` al inicio de cada vuelta de `f`.
3. **Suma por columna (`c` afuera, `f` adentro):** reiniciar `suma_col := 0;` al inicio de cada vuelta de `c` (el acceso sigue siendo `tabla[f, c]`).
4. **Diagonal principal (matriz cuadrada `N x N`):** un solo `for f := 1 to N do` accediendo a **`tabla[f, f]`**.
5. **Máximo con coordenadas:** inicializar `valor_max := tabla[1, 1]; fila_max := 1; col_max := 1;` y actualizar las 3 juntas dentro de `if tabla[f, c] > valor_max then begin ... end;`.

---

## 3. Arreglos de Registros

- **Definición:** un **`record`** es una estructura **heterogénea** (agrupa campos de distintos tipos). Un arreglo de registros es un vector donde cada casillero guarda un `record` completo.
- **Declaración:**
  ```pascal
  const
    MAX_LIBROS = 10;
  type
    TLibro = record
      codigo: integer;
      titulo: string[30];
      precio: real;
    end;
    TListaLibros = array[1..MAX_LIBROS] of TLibro;
  var
    libros: TListaLibros;
    i, contador: integer;
  ```
- **Acceso:** primero el índice del arreglo, después el punto y el campo: `libros[i].codigo`, `libros[i].titulo`, `libros[i].precio`.
- **Operaciones:** idénticas a vectores (`for`, `while` con tamaño lógico, búsqueda con `encontrado`, máximos/promedios), reemplazando `lista[i]` por `libros[i].campo`.

---

## 4. Archivos (Persistencia en Disco)

### Regla fundamental
- El **archivo** (`arch`) **NUNCA lleva punto `.`** (se usa en `Assign`, `Rewrite`, `Reset`, `Read`, `Write`, `Seek`, `EOF`, `Close`).
- El **registro** (`reg`) **SÍ lleva punto `.`** (`reg.codigo`, `reg.precio`).

### A. Archivos binarios (`file of Record`)
Permiten **acceso secuencial y directo**. Sus posiciones se numeran desde **`0`**.

```pascal
type
  TProducto = record
    codigo: integer;
    nombre: string[30];
    precio: real;
  end;
  TArchProductos = file of TProducto;
var
  arch: TArchProductos;
  prod: TProducto;
```

| Operación | Comandos |
|---|---|
| Conectar con disco | `Assign(arch, 'productos.dat');` |
| Crear desde cero (borra si existe) | `Rewrite(arch);` |
| Abrir existente (cursor en posición `0`) | `Reset(arch);` |
| Grabar registro | `Write(arch, prod);` |
| Leer siguiente registro (avanza cursor +1) | `Read(arch, prod);` |
| Fin de archivo | `eof(arch)` (`true` al final o si está vacío) |
| Cantidad total de registros | `FileSize(arch)` |
| Posición actual del cursor | `FilePos(arch)` |
| Mover cursor a posición `pos` | `Seek(arch, pos);` |
| Cerrar archivo (obligatorio) | `Close(arch);` |

#### Patrones fijos de examen en archivos binarios
1. **Recorrer completo:** `Reset(arch);` → `while not eof(arch) do begin Read(arch, prod); ... end;` → `Close(arch);`
2. **Agregar al final sin borrar:** `Reset(arch);` → `Seek(arch, FileSize(arch));` → `Write(arch, prod);` → `Close(arch);`
3. **Modificar registro en disco:**
   - Buscar con `while (not eof(arch)) and (not encontrado) do begin Read(arch, prod); if prod.codigo = buscado then encontrado := true; end;`
   - Afuera del `while`: si `encontrado`, cambiar el campo en `prod`, retroceder **`Seek(arch, FilePos(arch) - 1);`** *(porque `Read` avanzó el cursor +1)* y sobrescribir con **`Write(arch, prod);`**.
4. **Baja lógica:** igual a modificar, pero marcando la clave en `0` (`prod.codigo := 0;`) y grabando con `Seek(arch, FilePos(arch) - 1); Write(arch, prod);`. Al listar, filtrar con `if prod.codigo <> 0 then`.
5. **Consulta relacional entre 2 archivos:** buscar en Archivo 1 por clave (`enc1`) → si lo encuentra, usar el campo puente (ej. `reg1.id_cat`) para buscar en Archivo 2 (`enc2`) → mostrar campos combinados de ambos registros.

### B. Archivos de texto (`text`)
Legibles por humanos (`.txt`), acceso **100% secuencial** (NO tienen `Seek`, `FilePos` ni `FileSize`).
- Declaración: `arch: text;` y `linea: string;`
- Grabar línea: `WriteLn(arch, linea);`
- Leer línea del archivo: `ReadLn(arch, linea);` *(con 2 parámetros; `ReadLn(linea)` con 1 parámetro lee del teclado)*.
- Agregar líneas al final sin borrar: **`Append(arch);`** + `WriteLn(arch, linea);` + `Close(arch);`.

---

## 5. Extra rápido (Unidad 3 — por si aparece en el final)
- **`procedure`:** realiza una tarea, no devuelve valor por su nombre.
  - Parámetro con `var` (`procedure cargar(var v: TVector)`): **por referencia** (modifica el original).
  - Parámetro sin `var` (`procedure mostrar(v: TVector)`): **por valor** (recibe una copia).
- **`function`:** calcula y devuelve **un único valor** asignándolo a su propio nombre (`calcular := resultado;`). Se usa dentro de una asignación o `WriteLn`.
