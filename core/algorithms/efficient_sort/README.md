# Efficient Sort — REXX

Implementación de la especificación [08_Efficient_Sort](../../../../docs/core/algorithms/08_Efficient_Sort.md) en **REXX** (Open Object Rexx, ooRexx), con **ooRexxUnit** como framework de pruebas unitarias.

Implementa manualmente cuatro ordenamientos por comparación —Quick Sort (partición de Hoare), Merge Sort (top-down estable), Heap Sort (max-heap plano con `sift_down` iterativo) y ordenamiento mediante un árbol rojo-negro LLRB 2-3 con contador de duplicados—, el nodo propio `RedBlackNode` y la superficie de prueba de la Vía B. No se delega el ordenamiento ni el árbol balanceado en la biblioteca estándar.

**EN:** Implementation of specification [08_Efficient_Sort](../../../../docs/core/algorithms/08_Efficient_Sort.md) in **REXX** (Open Object Rexx, ooRexx), with **ooRexxUnit** as the unit test framework.

It hand-implements four comparison sorts —Quick Sort (Hoare partition), Merge Sort (stable top-down), Heap Sort (flat max-heap with iterative `sift_down`) and sorting through a counted 2-3 LLRB red-black tree—, the module's own `RedBlackNode`, and the Path B test surface. Neither sorting nor the balanced tree is delegated to the standard library.

---

## 📂 Archivos y estructura / Files & Structure

| Archivo / Directory | Propósito / Purpose |
|---|---|
| [`src/efficient_sort.rexx`](src/efficient_sort.rexx) | Módulo: `EfficientSort` (métodos de clase del contrato y de la superficie de prueba), `RedBlackTree` (árbol LLRB con raíz privada) y `RedBlackNode` (nodo propio). |
| [`test/efficient_sort_tests.rexx`](test/efficient_sort_tests.rexx) | Suite ooRexxUnit: subclase `TestCase` con 21 métodos `test*` y helpers compartidos (`checkSort`, `buildTree`, `checkTree`, `validate`, `isHeap`, `suffixOk`). |
| [`.gitignore`](.gitignore) | Artefactos de ooRexx excluidos (`*.rxo`, `*.bin`). |
| [`README.md`](README.md) | Documentación de Nivel 3 del módulo. |

**Estructura de directorios real / Real directory structure:**

```text
efficient_sort/
├── .gitignore
├── src/
│   └── efficient_sort.rexx
├── test/
│   └── efficient_sort_tests.rexx
└── README.md
```

> **ES:** La especificación propone `src/efficient_sort.ext`, `test/efficient_sort_test.ext` y `test/run_tests.ext`. En REXX el layout es `src/` + `test/` con la extensión `.rexx`, y no hay `run_tests`: la propia suite de ooRexxUnit ejecuta y resume (ver _Adaptaciones idiomáticas_).
> **EN:** The specification proposes `src/efficient_sort.ext`, `test/efficient_sort_test.ext`, and `test/run_tests.ext`. In REXX the layout is `src/` + `test/` with the `.rexx` extension, and there is no `run_tests`: the ooRexxUnit suite itself runs and summarises (see _Idiomatic adaptations_).

---

## 🛠️ Enfoque y construcción / Approach & Build

**ES:** El proyecto se escribió a mano (`mkdir -p src test`), sin manifiesto ni configuración de build: ooRexx interpreta los `.rexx` directamente. El módulo declara tres clases en un solo archivo: `EfficientSort` con **métodos de clase** (`.EfficientSort~quick_sort(arr)`), `RedBlackTree` pública con `rb_empty` de clase y el resto de métodos de instancia, y `RedBlackNode` (no pública) con los atributos `key`, `count`, `color`, `left` y `right`. La suite es una subclase de `TestCase` que carga el módulo con `::requires "src/efficient_sort.rexx"` y el framework con `::requires "OOREXXUNIT.CLS"`.

**EN:** The project was written by hand (`mkdir -p src test`), with no manifest or build configuration: ooRexx interprets `.rexx` files directly. The module declares three classes in one file: `EfficientSort` with **class methods** (`.EfficientSort~quick_sort(arr)`), public `RedBlackTree` with a class `rb_empty` and instance methods for the rest, and non-public `RedBlackNode` with attributes `key`, `count`, `color`, `left`, and `right`. The suite is a `TestCase` subclass that loads the module with `::requires "src/efficient_sort.rexx"` and the framework with `::requires "OOREXXUNIT.CLS"`.

### Inicialización / Initialization

```bash
mkdir -p rexx/core/algorithms/efficient_sort/{src,test}
# Escribir src/efficient_sort.rexx y test/efficient_sort_tests.rexx
# Requisito: OOREXXUNIT.CLS instalado por usuario (ver rexx/README.md)
```

---

## 📄 Configuración clave / Key Configuration

**ES:** No hay archivos de build ni manifiestos. La configuración se reduce a tres convenciones de ooRexx:

- **Carga del módulo:** `::requires "src/efficient_sort.rexx"` en la suite; la ruta es relativa al **directorio de trabajo**, así que la suite se ejecuta desde la raíz del módulo.
- **Framework de pruebas:** `::requires "OOREXXUNIT.CLS"`, resuelto por `REXX_PATH` (`~/.rexx/oorexxunit`), no versionado.
- **`.gitignore`:** mínimo (`*.rxo`, `*.bin`); ooRexx interpreta los fuentes y no genera artefactos de compilación.

**EN:** There are no build files or manifests. Configuration reduces to three ooRexx conventions:

- **Module loading:** `::requires "src/efficient_sort.rexx"` in the suite; the path is relative to the **working directory**, so the suite runs from the module root.
- **Test framework:** `::requires "OOREXXUNIT.CLS"`, resolved through `REXX_PATH` (`~/.rexx/oorexxunit`), not versioned.
- **`.gitignore`:** minimal (`*.rxo`, `*.bin`); ooRexx interprets the sources and produces no build artefacts.

---

## 🚀 Compilación y ejecución / Build & Run

### Requisitos / Requirements

- **Open Object Rexx** (`rexx`; versión 5.2.0 en esta ejecución).
- **ooRexxUnit** instalado por usuario (`REXX_PATH`), ver [`rexx/README.md`](../../../README.md).

```bash
rexx -v
```

### Ejecutar las pruebas / Run tests

```bash
cd rexx/core/algorithms/efficient_sort
rexx test/efficient_sort_tests.rexx
```

**Salida real / Actual output:**

```text
$ rexx test/efficient_sort_tests.rexx
nr of test runs:             22
nr of successful assertions: 660
nr of failures:              0
nr of errors:                0
```

> **ES:** 22 test runs = 21 métodos `test*` + la suite; 660 aserciones = casos de tabla por los cuatro algoritmos + ausencia + invariantes del heap y del árbol + aislamiento. El intérprete sale con código 0 aunque haya fallos, así que el resultado se lee en el resumen (`nr of failures` / `nr of errors`) y en las líneas `[failure]` / `[error]`. No hay analizador estático en ooRexx (`rexxc` solo imprime el banner y sale con 0): la comprobación real es cargar el módulo ejecutando la suite. Acta de evidencia: [`docs/evidence/algorithms/efficient_sort/rexx.md`](../../../../docs/evidence/algorithms/efficient_sort/rexx.md).
> **EN:** 22 test runs = 21 `test*` methods + the suite; 660 assertions = table cases for the four algorithms + absence + heap and tree invariants + isolation. The interpreter exits with code 0 even on failures, so the result is read from the summary (`nr of failures` / `nr of errors`) and the `[failure]` / `[error]` lines. There is no static analyzer in ooRexx (`rexxc` only prints the banner and exits 0): the real check is loading the module by running the suite. Evidence record: [`docs/evidence/algorithms/efficient_sort/rexx.md`](../../../../docs/evidence/algorithms/efficient_sort/rexx.md).

---

## 🧠 Algoritmos y operaciones / Algorithms & Operations

| Operación / Operation | Entrada → salida / Input → output | Complejidad / Complexity | Notas / Notes |
|---|---|---|---|
| `quick_sort(arr)` | `.Array de enteros \| .Nil → .Array de enteros \| .Nil` | `O(n log n)` promedio, `O(n²)` peor; pila `O(log n)` | Hoare con pivote en el índice central, **1-based**; **in-place**: devuelve el mismo `.Array` (`identityHash` igual). |
| `merge_sort(arr)` | `.Array de enteros \| .Nil → .Array de enteros \| .Nil` | `O(n log n)` en todos los casos; buffer `O(n)` | Top-down estable (la izquierda gana en igualdad); devuelve un `.Array` nuevo y no altera la entrada. |
| `heap_sort(arr)` | `.Array de enteros \| .Nil → .Array de enteros \| .Nil` | `O(n log n)` peor; `O(1)` auxiliar | Max-heap plano **1-based** sobre el propio `.Array`, construcción bottom-up `O(n)` y `sift_down` iterativo; **in-place**. |
| `red_black_tree_sort(arr)` | `.Array de enteros \| .Nil → .Array de enteros \| .Nil` | Construcción `O(n log(d + 1))`, emisión `Θ(n)`; árbol de `O(d)` nodos | LLRB 2-3 con contador por clave; devuelve un `.Array` nuevo y no altera la entrada. |
| `heap_build(arr)` | `.Array \| .Nil → .Array \| .Nil` | `O(n)` | Superficie de prueba (Vía B): construye el max-heap sobre el mismo `.Array` y lo devuelve. |
| `sift_down(arr, n, root)` | `.Array, Int, Int \| .Nil → .Array \| .Nil` | `O(log n)` | Superficie de prueba: desciende la raíz 1-based `root` sobre el prefijo `[1, n]`; límites inválidos → `.Nil` sin mutar. |
| `RedBlackTree`: `rb_empty`, `rb_insert`, `rb_to_sequence`, `rb_snapshot` | árbol ↔ árbol / `.Array` | `rb_insert` `O(log(d + 1))`; `rb_to_sequence` `Θ(n)` | Superficie de prueba del árbol: árbol vacío, inserción completa que repara y ennegrece la raíz, emisión in-order y snapshot estructural. |

**ES:** `d` es el número de claves distintas y `n` el de valores insertados. Las cotas suponen comparaciones y operaciones de almacenamiento de coste constante. En ooRexx los `.Array` son mutables y se pasan por referencia, de modo que quick y heap ordenan el contenedor recibido y devuelven esa misma identidad; merge y rojo-negro construyen contenedores nuevos.

**EN:** `d` is the number of distinct keys and `n` the number of inserted values. The bounds assume constant-cost comparisons and storage operations. In ooRexx `.Array` objects are mutable and passed by reference, so quick and heap sort the received container and return that same identity; merge and red-black build new containers.

### Quick Sort: separar antes de ordenar / Separate before sorting

**ES:** La partición de Hoare no coloca el pivote en su posición final: deja a la izquierda valores `<= pivot` y a la derecha valores `>= pivot`, con una región pendiente en medio. Los dos índices avanzan, intercambian lo que está en el lado equivocado y vuelven a avanzar incluso en igualdad, así que los duplicados no detienen el proceso. Cuando se cruzan, `j` es una frontera con `low <= j < high` (en índices 1-based de REXX): todo lo izquierdo es `<=` todo lo derecho, las dos partes se ordenan por separado y no hace falta fusionarlas. El pivote se toma del índice central y se elige de nuevo en cada subproblema.

**EN:** Hoare's partition does not place the pivot at its final position: it leaves values `<= pivot` on the left and `>= pivot` on the right, with a pending region in between. Both indices advance, swap whatever sits on the wrong side, and advance again even on equality, so duplicates cannot stall the process. When they cross, `j` is a boundary with `low <= j < high` (REXX 1-based indices): everything on the left is `<=` everything on the right, both parts are sorted separately, and no merge is needed. The pivot is taken from the middle index and chosen anew for each subproblem.

**ES:** La invariante del rango es «`[low, j]` y `[j + 1, high]` cubren el rango y todo valor izquierdo es `<=` todo valor derecho». Cada llamada reduce el subproblema, por lo que se llega a cero o un elemento. Para acotar la pila, `quick_range` recurre solo la partición menor e itera la mayor: la profundidad es `O(log n)`. Ejemplo razonado con la salida real: `quick_sort(.array~of(2, 3, 1))` elige el pivote `3` (índice 2); tras la partición queda `[2, 1 | 3]` y solo se ordena `[2, 1]`, que produce `[1, 2]`; el resultado es `1 2 3`. El coste real es una partición `O(n)` por nivel; con divisiones comparables hay `log₂ n` niveles (`O(n log n)`) y una parte de tamaño `n - 1` repetida acumula `O(n²)`.

**EN:** The range invariant is “`[low, j]` and `[j + 1, high]` cover the range and every left value is `<=` every right value.” Each call shrinks the subproblem, so zero or one element is reached. To bound the stack, `quick_range` recurses only on the smaller partition and iterates over the larger: depth is `O(log n)`. Worked example from real output: `quick_sort(.array~of(2, 3, 1))` picks pivot `3` (index 2); after partitioning it becomes `[2, 1 | 3]` and only `[2, 1]` is sorted, yielding `[1, 2]`; the result is `1 2 3`. Actual cost is one `O(n)` partition per level; comparable splits give `log₂ n` levels (`O(n log n)`), while a repeated `n - 1` part accumulates `O(n²)`.

### Merge Sort: ordenar antes de unir / Sort before joining

**ES:** Merge no adivina un pivote: divide por tamaño hasta partes trivialmente ordenadas y resuelve el problema de unir dos secuencias ya ordenadas. Entre las dos cabezas, la menor es el menor valor pendiente global, porque cada cabeza es el mínimo de su parte. La invariante de fusión dice que la salida escrita está ordenada y contiene exactamente los elementos consumidos; tomar la menor cabeza conserva ambas propiedades y agotar las dos partes prueba orden y multiplicidad.

**EN:** Merge does not guess a pivot: it divides by size down to trivially sorted pieces and solves joining two already sorted sequences. Of the two heads, the smaller is the global remaining minimum, since each head is its own part's minimum. The merge invariant says the written output is ordered and contains exactly the consumed items; taking the smaller head preserves both properties, and exhausting both parts proves order and multiplicity.

**ES:** `merge_combine` compara `left[i] <= right[j]`, de modo que en igualdad gana la izquierda y la fusión es estable. `merge_sorted` divide con `mid = n % 2`, copia cada mitad con `slice` y reconstruye con un `.Array` nuevo en cada nivel; el caso base también devuelve un `.Array` nuevo, incluso para cero o un elemento. Ejemplo razonado con la salida real: `merge_sort(.array~of(4, 1, 3, 2))` se divide en `[4, 1]` y `[3, 2]`, que se ordenan a `[1, 4]` y `[2, 3]`; la fusión elige `1`, `2`, `3`, `4`. Cada nivel consume `O(n)` valores y hay `O(log n)` niveles con independencia del orden inicial; el buffer auxiliar añade `O(n)` memoria.

**EN:** `merge_combine` compares `left[i] <= right[j]`, so ties prefer the left and the merge is stable. `merge_sorted` splits with `mid = n % 2`, copies each half with `slice`, and rebuilds a new `.Array` at each level; the base case also returns a new `.Array`, even for zero or one element. Worked example from real output: `merge_sort(.array~of(4, 1, 3, 2))` splits into `[4, 1]` and `[3, 2]`, sorted to `[1, 4]` and `[2, 3]`; the merge picks `1`, `2`, `3`, `4`. Each level consumes `O(n)` values and there are `O(log n)` levels regardless of input order; the auxiliary buffer adds `O(n)` memory.

### Heap Sort: conservar solo el orden necesario / Retain only the needed order

**ES:** El heap no ordena todos los valores entre sí: solo garantiza que cada padre sea `>=` sus hijos. Por transitividad la raíz es un máximo global, y los hermanos no tienen orden obligatorio. El árbol es completo, lo que permite guardarlo implícitamente en el `.Array` sin objetos `Node`; con índices 1-based de REXX los hijos de `i` son `2i` y `2i + 1`, y el acceso y el intercambio son `O(1)`. `sift_down` recibe subárboles hijos que ya son heaps; si el padre es menor que el **mayor** de sus hijos, intercambiarlos repara ese nivel y deja el posible defecto solo más abajo. Elegir el menor no lo garantizaría. La construcción `heap_build` empieza en `n % 2` y baja hasta `1`, de modo que los hijos ya están preparados; su coste es `O(n)` por la suma de alturas, no `n log n`.

**EN:** A heap does not order all values against one another: it only ensures each parent is `>=` its children. By transitivity the root is a global maximum, and siblings need no particular order. The tree is complete, so it can be stored implicitly in the `.Array` with no `Node` objects; with REXX 1-based indices the children of `i` are `2i` and `2i + 1`, and access and swapping are `O(1)`. `sift_down` receives child subtrees that are already heaps; if the parent is smaller than the **larger** child, swapping repairs that level and leaves any defect only below. Choosing the smaller child would not guarantee it. `heap_build` starts at `n % 2` and moves down to `1`, so children are ready when needed; its cost is `O(n)` by the height-weighted sum, not `n log n`.

**ES:** Al ordenar se intercambia la raíz máxima con el último elemento activo y se reduce el heap. La invariante es «prefijo `[1, n]` es un heap, sufijo `[n + 1, elems]` está ordenado y todo valor del prefijo es `<=` todo valor del sufijo». Cada extracción desciende a lo sumo la altura (`O(log n)`) y hay `O(n)` extracciones. Ejemplo razonado con la salida real: `heap_build(.array~of(2, 1, 3))` produce `3 1 2` (raíz máxima, hijos sin orden entre sí); `heap_sort(.array~of(2, 1, 3))` intercambia `3` al final, repara `[2, 1]` y termina en `1 2 3`. No se usa in-order: el heap `3 1 2` daría `1 3 2`.

**EN:** While sorting, the maximum root is swapped with the last active item and the heap shrinks. The invariant is “prefix `[1, n]` is a heap, suffix `[n + 1, elems]` is sorted, and every prefix value is `<=` every suffix value.” Each extraction descends at most the height (`O(log n)`) and there are `O(n)` extractions. Worked example from real output: `heap_build(.array~of(2, 1, 3))` produces `3 1 2` (maximum root, siblings unordered); `heap_sort(.array~of(2, 1, 3))` swaps `3` to the end, repairs `[2, 1]`, and ends at `1 2 3`. In-order is not used: heap `3 1 2` would yield `1 3 2`.

### Rojo-negro y LLRB: ordenar enlaces sin formar una cadena / Order links without forming a chain

**ES:** Un ABB impone orden entre subárboles, pero una secuencia creciente puede convertirlo en una cadena y costar `O(n²)`. El rojo-negro añade reglas que acotan la altura: los caminos tienen la misma altura negra y no hay dos rojos encadenados, así que un camino tiene como máximo el doble de pasos que su altura negra y la altura es `O(log(d + 1))` con `d` claves distintas. La variante LLRB 2-3 interpreta un enlace rojo izquierdo como la unión de dos nodos binarios en un nodo lógico de dos claves, como en un árbol 2-3; los enlaces negros separan esos nodos lógicos. Insertar un nodo rojo conserva la altura negra aunque cree temporalmente un enlace derecho rojo o dos rojos seguidos; rotar a la izquierda normaliza el enlace derecho, rotar a la derecha reorganiza dos rojos izquierdos y cambiar colores divide un nodo lógico temporal y propaga la reparación hacia arriba. Terminada la inserción, `rb_insert` pinta la raíz de negro.

**EN:** A BST orders subtrees, but increasing input can turn it into a chain costing `O(n²)`. Red-black rules bound height: paths have equal black height and no two reds are chained, so a path has at most twice its black height in steps and height is `O(log(d + 1))` for `d` distinct keys. The LLRB 2-3 variant treats a red left link as joining two binary nodes into a logical two-key node, as in a 2-3 tree; black links separate those logical nodes. Inserting a red node preserves black height though it may temporarily create a red right link or consecutive reds; left rotation normalizes the right link, right rotation reorganizes two left reds, and colour flipping splits a temporary logical node and propagates repair upward. Once insertion completes, `rb_insert` blackens the root.

**ES:** `RedBlackNode` es el nodo propio del módulo (`key`, `count`, `color`, `left`, `right`); no se importa de otro módulo. Cada clave distinta crea un nodo y un duplicado solo incrementa `count`, de modo que el recorrido in-order emite la clave tantas veces como se insertó. Las rotaciones y el cambio de colores reutilizan los subárboles intactos; el orden ABB se conserva porque las claves mantienen la misma secuencia in-order aunque cambien sus padres. Ejemplo razonado con la salida real: insertar `1` y luego `2` deja raíz negra `2` con hijo izquierdo rojo `1`; insertar `3` produce raíz negra `2` con dos hijos negros `1` y `3`; insertar `2, 2, 1, 3, 2` deja la clave `2` en la raíz con `count = 3` y emite `1 2 2 2 3`. Construir cuesta `O(n log(d + 1))`; emitir cuesta `Θ(n)`, no `O(log n)`.

**EN:** `RedBlackNode` is the module's own node (`key`, `count`, `color`, `left`, `right`); it is not imported from another module. Each distinct key creates a node and a duplicate only increments `count`, so the in-order traversal emits the key as many times as it was inserted. Rotations and colour flipping reuse untouched subtrees; BST order is preserved because keys keep the same in-order sequence even when parents change. Worked example from real output: inserting `1` then `2` yields black root `2` with red left child `1`; inserting `3` yields black root `2` with black children `1` and `3`; inserting `2, 2, 1, 3, 2` leaves key `2` at the root with `count = 3` and emits `1 2 2 2 3`. Construction costs `O(n log(d + 1))`; emission costs `Θ(n)`, not `O(log n)`.

### Por qué «eficiente» / Why “efficient”

**ES:** Con `n` valores distintos hay `n!` órdenes posibles y una decisión binaria por comparación exige al menos `log₂(n!) = Ω(n log n)` comparaciones en el peor caso. Merge, heap y árbol balanceado alcanzan ese orden; quick lo alcanza en promedio, no en todo caso. La cota no afirma que toda entrada con duplicados cueste eso ni que un algoritmo gane siempre en tiempo real: accesos, copias y asignaciones importan.

**EN:** With `n` distinct values there are `n!` possible orders, and a binary comparison decision needs at least `log₂(n!) = Ω(n log n)` comparisons in the worst case. Merge, heap, and balanced-tree sorting attain that order; quick attains it on average, not always. The bound neither forces that cost on every duplicate-heavy input nor makes one algorithm always fastest: accesses, copies, and allocations matter.

---

## 🧩 Decisiones de diseño / Design decisions

| Decisión / Decision | Alternativa considerada / Alternative | Razón / Reason |
|---|---|---|
| Quick y heap mutan el `.Array` recibido y devuelven ese mismo objeto; merge y rojo-negro devuelven un `.Array` nuevo | Copiar siempre la entrada y devolver una copia | La especificación prefiere in-place para quick/heap y preservación de la entrada para merge/rojo-negro. Mutar evita una copia `O(n)` en los dos primeros y hace observable la propiedad con `identityHash`. |
| Heap 1-based implícito en el `.Array` (`hijos 2i` y `2i + 1`) | Traducir el pseudocódigo 0-based a 1-based al llamar | El `.Array` de ooRexx es 1-based: usar sus índices evita cada conversión en el bucle interno y deja `sift_down` con la precondición `1 <= root <= n <= arr~items`, documentada y comprobada. |
| LLRB con nodos mutables (`RedBlackNode`) y raíz mutable en `RedBlackTree` | Reconstruir el camino y devolver una raíz nueva (persistente) | Los objetos de ooRexx son referencias: el pseudocódigo de referencia (`node~left = llrb_insert(...)`) se traduce directo, y `rb_snapshot` entrega a la suite una copia independiente para inspeccionar sin exponer el nodo. |
| Merge que divide en mitades nuevas (`slice`) y fusiona en un `.Array` nuevo | Buffer auxiliar único reutilizado entre niveles | Separa las dos mitades en `O(n)` por nivel sin reasignar índices ni mutar la entrada; el caso base copia también 0 y 1 elementos, que es lo que exige la preservación de la entrada. |
| Suite única de ooRexxUnit con helpers compartidos (`checkSort`, `buildTree`, `checkTree`, `validate`) | Un archivo de tests por algoritmo | Una sola suite comparte la tabla de casos y los verificadores de invariantes sin duplicar fixtures; `TestSuite~new(...)~execute` ejecuta los 21 métodos y resume en `nr of failures` / `nr of errors`. |
| Pivote central determinista en Hoare | Mediana de tres o pivote aleatorio | Es la referencia de la especificación; las alternativas son ejercicios del lector y no eliminan el peor caso. El pivote central permite razonar la partición sin estado aleatorio. |

---

## 🔀 Adaptaciones idiomáticas / Idiomatic adaptations

| Especificación / Specification | Adaptación / Adaptation | Justificación / Justification |
|---|---|---|
| `src/efficient_sort.ext`, `test/efficient_sort_test.ext` y `test/run_tests.ext` | `src/efficient_sort.rexx` y `test/efficient_sort_tests.rexx`; sin `run_tests` | ooRexxUnit ejecuta con `.TestSuite~new(.EfficientSortTest)~execute` y resume con `~print`; la propia suite es el runner y no hay archivo aparte, como en los demás módulos REXX. |
| Índices 0-based del pseudocódigo | `.Array` 1-based: primero `arr[1]`, heap con hijos `2i` y `2i + 1`, `sift_down(arr, n, root)` con `1 <= root <= n <= arr~items` | El `.Array` de ooRexx es 1-based; la cota de la frontera de Hoare se lee `low <= j < high` con los mismos índices del array y la precondición de `sift_down` se comprueba antes de mutar. |
| `absent` como ausencia conceptual | `.Nil` (objeto nativo de ooRexx) devuelto por las cuatro operaciones y por las ayudas indexadas | `.Nil` es distinguible de `.array~new`, `[0]` y `[-1]` (`arr == .Nil` es identidad) y no se usa `-1` ni un booleano de éxito. No hizo falta `Option`/`Maybe`. |
| `if arr is absent return absent` antes de leer tamaño | `if arr == .Nil then return .Nil` al inicio de cada operación | La comprobación de ausencia precede a cualquier acceso a tamaño o contenido, como exige la especificación. |
| `swap(arr, i, j)` sobre un contenedor V1 | Tres asignaciones: `t = arr[i]; arr[i] = arr[j]; arr[j] = t` | ooRexx no tiene una primitiva `swap`; la asignación indexada con corchetes (`arr[i] = v`) delega en `put` y es la forma idiomática. |
| `sequence(size, 0)` y `result[k] = …` en merge | `slice` copia el tramo y `merge_combine` construye con `.array~new(n)` y `~append` | El `.Array` de ooRexx crece de forma amortizada; la salida total sigue siendo `Θ(n)` y se evita preasignar con un centinela que podría confundirse con datos. |
| Nodos con `color` `RED`/`BLACK` | `RedBlackNode` con `color = 1` (rojo) o `0` (negro); `rb_snapshot` expone `is_red` como `1`/`0` | `rb_snapshot` es el snapshot estructural que autoriza la Vía B; el indicador booleano 1/0 evita comparar cadenas y se prueba en la suite (`root[3]`, `child[3]`). |
| Inspectores de solo lectura de nodos (`rb_root`, `rb_is_red`, `rb_left`, `rb_right`) | `rb_snapshot` devuelve un array independiente `[key, count, is_red, left, right]` con los hijos en el mismo formato y `.Nil` en las hojas ausentes | `RedBlackNode` no se exporta como clase pública: el snapshot es la superficie mínima de inspección y mutar el snapshot no altera el árbol (probado en `testTreeSnapshotIndependence`). |
| `rb_insert(tree, value)` devuelve el árbol actualizado | `rb_insert(value)` muta la raíz privada, ennegrece la raíz y devuelve el mismo árbol | Los objetos de ooRexx son referencias; la suite comprueba que el objeto devuelto tiene el mismo `identityHash` que el árbol recibido. |
| Nombres `quick_sort`, `merge_sort`, `heap_sort`, `red_black_tree_sort`, `heap_build`, `sift_down`, `rb_empty`, `rb_insert`, `rb_to_sequence` | Se conservan tal cual (snake_case) como métodos de clase o de instancia | Los identificadores de REXX no distinguen mayúsculas, así que el nombre canónico de la especificación se mantiene sin conflicto; los métodos de test usan `camelCase` (`testUnorderedSequence`) por la convención REXX del repositorio. |

---

## 🚨 Indicadores de fallo / Failure indicators

| Operación / Operation | Situación de fallo / Failure situation | Indicador / Indicator | Ejemplo / Example |
|---|---|---|---|
| `quick_sort`, `merge_sort`, `heap_sort`, `red_black_tree_sort` | Entrada ausente | `.Nil` | `.EfficientSort~quick_sort(.Nil)` → `.Nil` |
| Entrada ausente (`absent`) | Cualquiera de las cuatro operaciones | `.Nil` (distinto de `.array~new` presente) | `quick_sort(.array~new)` → `.Array` de 0 elementos; `quick_sort(.Nil)` → `.Nil` |
| `heap_build` | `arr` ausente | `.Nil` | `.EfficientSort~heap_build(.Nil)` → `.Nil` |
| `sift_down` | `arr` ausente o límites inválidos (`n < 1`, `n > arr~items`, `root < 1`, `root > n`) | `.Nil`, sin mutar el array | `.EfficientSort~sift_down(.array~of(1, 2, 3), 3, 0)` → `.Nil` |
| `rb_empty` | — (no falla: crea un árbol vacío) | — | `.RedBlackTree~rb_empty` → árbol con raíz `.Nil` |
| `rb_snapshot` | Hoja ausente | `.Nil` (representación de hijo ausente, no fallo) | `.RedBlackTree~rb_empty~rb_snapshot` → `.Nil` |
| `rb_insert` | Receptor que no es un `RedBlackTree` | Error de mensaje de ooRexx (fuera del contrato) | — |

**ES:** El contrato no define excepciones de validación para las cuatro operaciones: la ausencia se comprueba con `arr == .Nil` (identidad), nunca por truthiness, para no confundir `.array~new`, `[0]` ni `[-1]` con ausencia. `.Nil` no colisiona con ninguna salida válida porque la salida siempre es un `.Array` presente. `.Array` comparado con `=` compara identidad, así que la suite normaliza las secuencias a texto antes de comparar.

**EN:** The contract defines no validation exceptions for the four operations: absence is checked with `arr == .Nil` (identity), never by truthiness, so `.array~new`, `[0]`, and `[-1]` are not confused with absence. `.Nil` collides with no valid output because the output is always a present `.Array`. `.Array` compared with `=` compares identity, so the suite normalises sequences to text before comparing.

---

## ✅ Cobertura de pruebas / Test coverage

**ES:** Agrupamiento: `unidad/variante → casos aplicables → grupo lógico → archivo/suite → runner`.

- `quick_sort` (in-place), `merge_sort` (copia), `heap_sort` (in-place) y `red_black_tree_sort` (copia) son **cuatro contratos** que comparten la tabla de casos; cada caso se ejecuta para los cuatro mediante el helper `checkSort` (`test/efficient_sort_tests.rexx:190`), que comprueba orden, longitud, frecuencias y la regla de propiedad (misma identidad en quick/heap; contenedor distinto y entrada intacta en merge/rojo-negro).
- El heap tiene métodos propios (`testHeapBuildAndExtractions`, `testHeapInvalidArguments`) con los verificadores `isHeap` y `suffixOk`.
- El árbol tiene un método por escenario (`testTreeEmpty`, `testTreeLeftRotation`, `testTreeRightRotation`, `testTreeCombinedRotations`, `testTreePropagation`, `testTreeReverseInsertion`, `testTreeCounts`, `testTreeSnapshotIndependence`) con los verificadores `buildTree`, `checkTree` y `validate`.
- Todo vive en `test/efficient_sort_tests.rexx` y lo ejecuta ooRexxUnit con `rexx test/efficient_sort_tests.rexx` desde la raíz del módulo.

**EN:** Grouping: `unit/variant → applicable cases → logical group → file/suite → runner`.

- `quick_sort` (in-place), `merge_sort` (copy), `heap_sort` (in-place), and `red_black_tree_sort` (copy) are **four contracts** sharing the case table; each case runs for all four through the `checkSort` helper (`test/efficient_sort_tests.rexx:190`), which checks order, length, frequencies, and the ownership rule (same identity for quick/heap; different container and intact input for merge/red-black).
- The heap has its own methods (`testHeapBuildAndExtractions`, `testHeapInvalidArguments`) with the `isHeap` and `suffixOk` checkers.
- The tree has one method per scenario (`testTreeEmpty`, `testTreeLeftRotation`, `testTreeRightRotation`, `testTreeCombinedRotations`, `testTreePropagation`, `testTreeReverseInsertion`, `testTreeCounts`, `testTreeSnapshotIndependence`) with the `buildTree`, `checkTree`, and `validate` checkers.
- Everything lives in `test/efficient_sort_tests.rexx` and is run by ooRexxUnit with `rexx test/efficient_sort_tests.rexx` from the module root.

| Caso de la especificación / Specification case | Cubierto / Covered | Prueba / Test | Notas / Notes |
|---|---|:--:|---|
| Secuencia desordenada / Unordered sequence | Sí / Yes | `test/efficient_sort_tests.rexx:24` (`testUnorderedSequence`) | `[12, 11, 13, 5, 6, 7]` en los cuatro algoritmos vía `checkSort`. |
| Secuencia con duplicados / Sequence with duplicates | Sí / Yes | `test/efficient_sort_tests.rexx:27` (`testSequenceWithDuplicates`) | `[4, 10, 3, 5, 1, 4]`. |
| Todos iguales / All equal | Sí / Yes | `test/efficient_sort_tests.rexx:30` (`testAllEqual`) | `[5, 5, 5]`. |
| Ascendente / Ascending | Sí / Yes | `test/efficient_sort_tests.rexx:33` (`testAscending`) | `[1, 2, 3, 4, 5]`. |
| Secuencia ordenada inversamente / Reverse-ordered | Sí / Yes | `test/efficient_sort_tests.rexx:36` (`testReverseOrdered`) | `[9, 8, 7, 6, 5, 4]`. |
| Secuencia de tamaño impar y par / Odd and even sizes | Sí / Yes | `test/efficient_sort_tests.rexx:39` (`testOddAndEvenSized`) | `[3, 1, 2]` y `[4, 2, 1, 3]`. |
| Secuencia con negativos / Sequence with negatives | Sí / Yes | `test/efficient_sort_tests.rexx:43` (`testNegatives`) | `[0, -5, 7, -2, 3]`. |
| Dos elementos / Two elements | Sí / Yes | `test/efficient_sort_tests.rexx:46` (`testTwoElements`) | `[2, 1]`, `[1, 2]` y `[1, 1]`. |
| Negativos repetidos / Repeated negatives | Sí / Yes | `test/efficient_sort_tests.rexx:51` (`testRepeatedNegatives`) | `[-1, 0, -1]`. |
| Un solo elemento y vacía / Single element and empty | Sí / Yes | `test/efficient_sort_tests.rexx:54` (`testSingleAndEmpty`) | `[1]` y `.array~new`. |
| Entrada ausente / Absent input | Sí / Yes | `test/efficient_sort_tests.rexx:58` (`testAbsentInput`) | `.Nil` para los cuatro algoritmos, comprobado aparte de `.array~new`, `[0]` y `[-1]`. |
| Heap: padre >= hijos tras construir y tras cada extracción, sufijo ordenado, prefijo <= sufijo | Sí / Yes | `test/efficient_sort_tests.rexx:76` (`testHeapBuildAndExtractions`); verificadores `isHeap` (`:242`) y `suffixOk` (`:252`) | Seis fixtures, pares e impares (`[3, 1, 2, 4]`, `[2, 1]`), con `heap_build`, `sift_down` y comprobación de identidad del array. |
| Heap: límites inválidos y ausencia sin mutar | Sí / Yes | `test/efficient_sort_tests.rexx:103` (`testHeapInvalidArguments`) | `heap_build(.Nil)`, `sift_down(.Nil, 1, 1)` y cuatro pares `(n, root)` inválidos; comprueba que el array no cambia. |
| Árbol: invariantes tras cada inserción completa (orden ABB con límites, raíz negra, sin rojo-rojo, igual altura negra, contadores) | Sí / Yes | `test/efficient_sort_tests.rexx:262` (`buildTree`), `:277` (`checkTree`), `:290` (`validate`) | Seis escenarios: `[1, 2]`, `[3, 2, 1]`, `[3, 1, 2]`, `[1..7]`, `[7..1]` y `[2, 2, 1, 3, 2]`. |
| Árbol: ausencia de enlaces rojos derechos (LLRB) | Sí / Yes | `test/efficient_sort_tests.rexx:290` (`validate`) | Comprobado en cada nodo del snapshot. |
| Árbol: rotación izquierda, rotación derecha y rotaciones combinadas | Sí / Yes | `test/efficient_sort_tests.rexx:130`, `:143`, `:148` | Comprueban la forma resultante con `assertThreeNodes` (`:309`); `[1, 2]` deja raíz negra `2` con hijo izquierdo rojo `1`. |
| Árbol: propagación y contadores | Sí / Yes | `test/efficient_sort_tests.rexx:153`, `:158`, `:163` | `[1..7]` y `[7..1]` emiten in-order; `[2, 2, 1, 3, 2]` deja la clave `2` en la raíz con `count = 3`. |
| Inspección / helpers de paso (Vía B) | Sí / Yes | `test/efficient_sort_tests.rexx:76`, `:122`, `:130`, `:172` | `heap_build`, `sift_down`, `RedBlackTree~rb_empty`, `rb_insert`, `rb_to_sequence` y `rb_snapshot`; la lógica de invariantes vive en `test/`, no en `src/`. |

---

## ⚠️ Limitaciones conocidas / Known limitations

| Limitación / Limitation | Impacto / Impact | Alternativa o plan / Workaround or plan |
|---|---|---|
| ooRexx no tiene analizador estático: `rexxc` solo imprime el banner y sale con 0 | Un error de sintaxis o de carga no se detecta hasta ejecutar | La comprobación real es cargar el módulo ejecutando la suite desde la raíz del módulo (`::requires` resuelve contra el directorio de trabajo). |
| Quick Sort con pivote central determinista conserva `O(n²)` en el peor caso | Entradas adversariales pueden ser más lentas que merge o heap | Es la cota de la especificación; mediana de tres o pivote aleatorio son alternativas del lector y no eliminan el peor caso. |
| ooRexx no garantiza optimización de recursión de cola | Una recursión profunda agotaría la pila | Las recursiones están acotadas por la estructura, no por `n`: `quick_range` solo recurre la partición menor (`O(log n)`), `merge_sorted` divide a la mitad (`O(log n)`) y el LLRB recurre la altura del árbol (`O(log(d + 1))`). |

---

## 📝 Notas de implementación / Implementation Notes

- **ES:** **Mutabilidad y propiedad.** Los `.Array` de ooRexx son mutables y se pasan por referencia. `quick_sort` y `heap_sort` reciben el `.Array`, lo ordenan en el propio contenedor y devuelven `arr`, la misma identidad (`identityHash`). `merge_sort` y `red_black_tree_sort` no escriben en la entrada: construyen `.Array` nuevos (incluso para cero o un elemento).
  **EN:** **Mutability and ownership.** ooRexx `.Array` objects are mutable and passed by reference. `quick_sort` and `heap_sort` take the `.Array`, sort it in the container itself, and return `arr`, the same identity (`identityHash`). `merge_sort` and `red_black_tree_sort` never write to the input: they build new `.Array` objects (also for zero or one element).

- **ES:** **Atributos sin inicializar.** Un `::attribute` de ooRexx que nunca se asigna evalúa a su propio nombre (`self~root` devolvía la cadena `"ROOT"`, no `.Nil`). Por eso `RedBlackTree` define `::method init` que fija `self~root = .Nil`, y `RedBlackNode~init` inicializa `key`, `count = 1`, `color = 1`, `left = .Nil` y `right = .Nil`.
  **EN:** **Uninitialised attributes.** An ooRexx `::attribute` that is never assigned evaluates to its own name (`self~root` returned the string `"ROOT"`, not `.Nil`). That is why `RedBlackTree` defines `::method init` setting `self~root = .Nil`, and `RedBlackNode~init` initialises `key`, `count = 1`, `color = 1`, `left = .Nil`, and `right = .Nil`.

- **ES:** **Ausencia.** Las cuatro operaciones reciben `arr` como `Mu` y comprueban `arr == .Nil` antes de leer tamaño o contenido; devuelven `.Nil` para ausencia. `.Nil == .Nil` es 1 y no colisiona con `.array~new`.
  **EN:** **Absence.** The four operations receive `arr` as `Mu` and check `arr == .Nil` before reading size or contents; they return `.Nil` for absence. `.Nil == .Nil` is 1 and does not collide with `.array~new`.

- **ES:** **Sin cortocircuito.** `&` y `|` de REXX evalúan ambos operandos, así que las condiciones compuestas se escriben con `if` anidados (por ejemplo `if self~is_red(h~left) then do ... if self~is_red(h~left~left)`), y el acceso a `h~left~left` solo ocurre cuando `h~left` es un nodo rojo.
  **EN:** **No short-circuit.** REXX `&` and `|` evaluate both operands, so compound conditions are written as nested `if` blocks (for example `if self~is_red(h~left) then do ... if self~is_red(h~left~left)`), and `h~left~left` is only read when `h~left` is a red node.

- **ES:** **Escritura indexada.** `arr~at(i) = v` no existe en ooRexx (`Error 97.1: does not understand message "AT="`): la escritura usa la forma de corchetes `arr[i] = v`; la lectura puede ser `arr[i]` o `arr~at(i)`.
  **EN:** **Indexed writing.** `arr~at(i) = v` does not exist in ooRexx (`Error 97.1: does not understand message "AT="`): writing uses the bracket form `arr[i] = v`; reading can be `arr[i]` or `arr~at(i)`.

- **ES:** **Cuerpos de método y bloques.** El cuerpo de un `::method` es una rutina que termina en `return` y no lleva `end` final; cada rama de más de una instrucción necesita su `do … end` explícito, y un `end` sobrante produce `Error 10: Unexpected or unmatched END` al **cargar** el módulo.
  **EN:** **Method bodies and blocks.** A `::method` body is a routine closed by `return` with no trailing `end`; every branch with more than one instruction needs its explicit `do … end`, and a surplus `end` raises `Error 10: Unexpected or unmatched END` when the module is **loaded**.

- **ES:** **Palabras clave.** Renombrar el parámetro `to` de `slice` a `first`/`last` era necesario: `do i = from to to` confunde la variable con la palabra clave del `do` (`Error 35.906: Missing expression following TO keyword`).
  **EN:** **Keywords.** Renaming `slice`'s `to` parameter to `first`/`last` was necessary: `do i = from to to` confuses the variable with the `do` keyword (`Error 35.906: Missing expression following TO keyword`).

- **ES:** **Clases y visibilidad.** `.EfficientSort~metodo(...)` y `.RedBlackTree~rb_empty` invocan métodos de clase mediante el objeto de clase (un nombre sin punto es una cadena en REXX). Una instancia no alcanza los métodos de clase con `self~...`, por eso los ayudantes que usan los métodos de instancia de `RedBlackTree` (`is_red`, `insert_node`, `rotate_left`, `rotate_right`, `flip_colors`, `emit`, `snapshot_node`) también son de instancia.
  **EN:** **Classes and visibility.** `.EfficientSort~method(...)` and `.RedBlackTree~rb_empty` invoke class methods through the class object (a bare name is a string in REXX). An instance cannot reach class methods via `self~...`, which is why the helpers used by `RedBlackTree` instance methods (`is_red`, `insert_node`, `rotate_left`, `rotate_right`, `flip_colors`, `emit`, `snapshot_node`) are instance methods too.

- **ES:** **Recursión y pila.** `quick_range` es recursivo solo sobre la partición menor e itera sobre la mayor, con pila `O(log n)`. `merge_sorted` es recursivo top-down con profundidad `O(log n)` y buffer `O(n)`. `sift_down`, `heap_build` y `heap_sort` son iterativos, sin pila adicional. `insert_node` y `emit` recurren la altura del árbol (`O(log(d + 1))`).
  **EN:** **Recursion and stack.** `quick_range` recurses only on the smaller partition and iterates over the larger, with `O(log n)` stack. `merge_sorted` is top-down recursive with `O(log n)` depth and an `O(n)` buffer. `sift_down`, `heap_build`, and `heap_sort` are iterative, with no extra stack. `insert_node` and `emit` recurse along the tree height (`O(log(d + 1))`).

- **ES:** **Árbol y snapshot.** `RedBlackTree` guarda la raíz en un atributo privado y expone `rb_insert`, `rb_to_sequence` y `rb_snapshot`. `rb_insert` aplica las tres reparaciones en orden (rotar izquierda, rotar derecha, invertir colores), ennegrece la raíz y devuelve el mismo árbol. `rb_snapshot` construye un array independiente `[key, count, is_red, left, right]` por nodo: la suite lo muta en `testTreeSnapshotIndependence` sin afectar al árbol.
  **EN:** **Tree and snapshot.** `RedBlackTree` keeps its root in a private attribute and exposes `rb_insert`, `rb_to_sequence`, and `rb_snapshot`. `rb_insert` applies the three repairs in order (rotate left, rotate right, flip colours), blackens the root, and returns the same tree. `rb_snapshot` builds an independent `[key, count, is_red, left, right]` array per node: the suite mutates it in `testTreeSnapshotIndependence` without affecting the tree.

- **ES:** **Organización de pruebas.** Una sola suite de ooRexxUnit (subclase `TestCase`) con 21 métodos `test*` y helpers de instancia. Cada caso recibe una copia nueva del fixture (`work = input~copy`), de modo que la mutación in-place no contamina otros casos. ooRexxUnit **aborta el método de prueba en la primera aserción fallida** y su resumen se lee en `nr of failures` / `nr of errors`.
  **EN:** **Test organisation.** A single ooRexxUnit suite (`TestCase` subclass) with 21 `test*` methods and instance helpers. Every case gets a fresh copy of the fixture (`work = input~copy`), so in-place mutation cannot leak into other cases. ooRexxUnit **aborts the test method at the first failing assertion**, and its summary is read from `nr of failures` / `nr of errors`.

- **ES:** **Emission cost.** `rb_to_sequence` recorre el árbol una vez y añade cada clave `count` veces a un `.Array` nuevo: `Θ(n)` con `append` amortizado, no concatenaciones repetidas. `emit` es el único recorrido in-order del módulo; el snapshot se construye aparte.
  **EN:** **Emission cost.** `rb_to_sequence` walks the tree once and appends each key `count` times to a new `.Array`: `Θ(n)` with amortised `append`, not repeated concatenation. `emit` is the module's only in-order walk; the snapshot is built separately.

**ES:** Este proyecto también está implementado en otros lenguajes. Explora el repositorio principal para consultar las demás versiones.

**EN:** This project is also implemented in other languages. Explore the main repository to see the other versions.

---

## 🔍 Checklist de validación / Validation checklist

- [x] **ES:** La suite nativa se ejecutó y su salida real está copiada en este README. / **EN:** The native suite ran and its real output is copied in this README.
- [x] **ES:** _Algoritmos y operaciones_ incluye explicación teórica (idea, invariantes, terminación, coste) y ejemplo razonado para un módulo de Core. / **EN:** _Algorithms & Operations_ includes theoretical explanation (idea, invariants, termination, cost) and a worked example for a Core module.
- [x] **ES:** Cada caso de la especificación tiene su fila en _Cobertura de pruebas_ (o `Omitido` con razón). / **EN:** Every specification case has its row in _Test coverage_ (or `Omitted` with a reason).
- [x] **ES:** Cada desviación del pseudocódigo, representación o ubicación esperada está en _Adaptaciones idiomáticas_. / **EN:** Every deviation from pseudocode, representation, or expected location is in _Idiomatic adaptations_.
- [x] **ES:** Cada operación con fallo posible y coste real/mutabilidad está en _Indicadores de fallo_ y _Algoritmos y operaciones_. / **EN:** Every fallible operation and actual cost/mutability is in _Failure indicators_ and _Algorithms & Operations_.
- [x] **ES:** No hay rutas absolutas del autor, credenciales ni salidas inventadas. / **EN:** No author absolute paths, credentials, or invented outputs.
- [x] **ES:** Los enlaces relativos resuelven dentro del repositorio y el documento es bilingüe. / **EN:** Relative links resolve inside the repository and the document is bilingual.
- [x] **ES:** Ninguna sección repite en bloque lo que ya dice la especificación. / **EN:** No section copies the specification verbatim.

---

## 📚 Referencias / References

| Tipo / Kind | Referencia / Reference |
|---|---|
| Especificación / Specification | [`08_Efficient_Sort.md`](../../../../docs/core/algorithms/08_Efficient_Sort.md) |
| Guía por familias / Family guide | [`implementations/08_Efficient_Sort.md`](../../../../docs/implementations/08_Efficient_Sort.md) |
| Acta de evidencia / Evidence record | [`docs/evidence/algorithms/efficient_sort/rexx.md`](../../../../docs/evidence/algorithms/efficient_sort/rexx.md) |
| Primera base del lenguaje / First language reference | `data_structures_basics` — [`../data_structures_basics/README.md`](../data_structures_basics/README.md) |
| Segunda base del lenguaje / Second language reference | `numbers` — [`../../foundations/numbers/README.md`](../../foundations/numbers/README.md) |
| Guía de inicialización / Initialisation guide | [`00_Project_Initialization_Guide.md`](../../../../docs/core/00_Project_Initialization_Guide.md) |
| Adaptaciones idiomáticas / Idiomatic adaptations | [`AGENT_Template.md`](../../../../docs/AGENT_Template.md) |
| Validación de la documentación / Documentation validation | [`WORKFLOW.md`](../../../../docs/WORKFLOW.md) |
| Documentación oficial del lenguaje / Official language docs | [Open Object Rexx](https://www.oorexx.org/) |

---

*[← Volver a Algoritmos Puros](../README.md)*

*🌐 [github.com/yorche3/programming_languages](https://github.com/yorche3/programming_languages) · [GitHub Pages](https://yorche3.github.io/programming_languages/)*
