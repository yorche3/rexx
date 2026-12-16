# Algorithms Pure — REXX

Implementaciones de la [Fase 1 — Algoritmos Puros](https://yorche3.github.io/programming_languages/ROADMAP/#fase-1--algoritmos-puros--algorithms-pure-) en **REXX** (Open Object Rexx): ordenamientos elementales, estructuras de datos propias, ordenamientos óptimos y distribuidos, y búsqueda.

Los módulos de esta fase trabajan sobre `.Array` de ooRexx: unos ordenan *in-place* y devuelven el mismo objeto y otros devuelven un `.Array` nuevo; el caso nulo se representa con `.Nil` como indicador de fallo (no hay excepciones) y el array vacío es `.array~new`. `efficient_sort` añade además la superficie de prueba de la Vía B (`heap_build`, `sift_down` y el árbol `RedBlackTree`).

**EN:** The modules of this phase work on ooRexx `.Array` objects: some sort *in place* and return the same object, others return a new `.Array`; the null case is represented by `.Nil` as the failure indicator (no exceptions are thrown) and the empty array is `.array~new`. `efficient_sort` also adds the Path B test surface (`heap_build`, `sift_down`, and the `RedBlackTree` tree).

---

## 📂 Módulos / Modules

| Módulo | Especificación | Enfoque | Tests | Estado |
|--------|---------------|---------|:-----:|:------:|
| [`naive_sort/`](naive_sort/) | [05_Naive_Sort](https://yorche3.github.io/programming_languages/core/algorithms/05_Naive_Sort/) | `rexx test/naive_sort_tests.rexx` (ooRexxUnit) | 24 | ✅ |
| [`data_structures_basics/`](data_structures_basics/) | [06_Data_Structures_Basics](https://yorche3.github.io/programming_languages/core/algorithms/06_Data_Structures_Basics/) | `rexx test/data_structures_basics_tests.rexx` (ooRexxUnit) | 23 | ✅ |
| [`data_structures_advanced/`](data_structures_advanced/) | [07_Data_Structures_Advanced](https://yorche3.github.io/programming_languages/core/algorithms/07_Data_Structures_Advanced/) | `rexx test/data_structures_advanced_tests.rexx` (ooRexxUnit) | 24 | ✅ |
| [`efficient_sort/`](efficient_sort/) | [08_Efficient_Sort](https://yorche3.github.io/programming_languages/core/algorithms/08_Efficient_Sort/) | `rexx test/efficient_sort_tests.rexx` (ooRexxUnit) | 22 | ✅ |

---

## 📁 Estructura / Structure

```text
algorithms/
├── naive_sort/                      # 05_Naive_Sort
│   ├── src/
│   │   └── naive_sort.rexx          # Módulo: clase NaiveSort con 3 métodos de clase
│   ├── test/
│   │   └── naive_sort_tests.rexx    # Suite: 3 tests × 8 casos + helper compartido
│   └── README.md
├── data_structures_basics/          # 06_Data_Structures_Basics
│   ├── src/
│   │   └── data_structures_basics.rexx # Módulo: clases Node, LinkedList, Stack, Queue
│   ├── test/
│   │   └── data_structures_basics_tests.rexx # Suite: 23 tests (106 aserciones)
│   └── README.md
├── data_structures_advanced/        # 07_Data_Structures_Advanced
│   ├── src/
│   │   └── data_structures_advanced.rexx # Módulo: clases Node, TreeNode, BinaryTree, GraphNode, Graph
│   ├── test/
│   │   └── data_structures_advanced_tests.rexx # Suite: 24 test runs (156 aserciones)
│   └── README.md
└── efficient_sort/                  # 08_Efficient_Sort
    ├── .gitignore
    ├── src/
    │   └── efficient_sort.rexx      # Módulo: clases EfficientSort, RedBlackTree, RedBlackNode
    ├── test/
    │   └── efficient_sort_tests.rexx # Suite: 22 test runs (660 aserciones)
    └── README.md
```

---

## 🛠️ Patrón común / Common Pattern

| Característica | Descripción |
|---------------|-------------|
| **Runtime** | Open Object Rexx (`rexx`), intérprete directo de los `.rexx` |
| **CLI** | `rexx test/<suite>.rexx`, ejecutado desde la raíz del proyecto |
| **Andamiaje** | ✅ Estructura manual (`mkdir -p src test`), la que ya usa [`foundations/numbers/`](../foundations/numbers/); sin manifiesto ni configuración de build |
| **Framework de tests** | ooRexxUnit: subclases de `TestCase` con métodos `test*`, cargado con `::requires "OOREXXUNIT.CLS"` (vía `REXX_PATH`) |
| **Runner** | `.TestSuite~new(.XTest)~execute` + `~print`; no hay archivo `run_tests` |
| **Separación** | `src/` (módulo) ↔ `test/` (suites) |
| **Módulo fuente** | Una clase ooRexx (`::class`) con métodos de clase: `.NaiveSort~selection_sort(arr)` |
| **API** | Una función por algoritmo, con el `.Array` recibido y devuelto; `efficient_sort` añade la superficie de prueba de la Vía B (`heap_build`, `sift_down`, `RedBlackTree~rb_empty/rb_insert/rb_to_sequence/rb_snapshot`) |
| **Naming** | `snake_case` idéntico al de la especificación (`selection_sort`, `quick_sort`); los métodos de test de la suite usan `camelCase` (`testSelectionSort`, `testUnorderedSequence`) |
| **Mutabilidad** | `.Array` mutable e 1-based: lectura `arr~at(i)`, escritura `arr[i] = v`; quick y heap ordenan *in-place* y devuelven el mismo objeto, merge y rojo-negro devuelven un `.Array` nuevo |
| **Nulabilidad** | `.Nil` como indicador de fallo (no se lanzan excepciones); el array vacío es `.array~new` y la ausencia se compara por identidad (`arr == .Nil`) |
| **Mensajes de aserción** | `assertEquals(expected, actual, message)` con el mensaje del contrato (`selection_sort should sort an unsorted array`) |
| **Verificación estática** | ❌ No hay analizador estático: `rexxc` no reporta errores de sintaxis y sale con 0; la comprobación real es cargar el módulo ejecutando la suite |
| **Artefactos** | Ninguno: ooRexx interpreta los fuentes y no genera salida |
| **Particularidades** | Sin cortocircuito en los operadores lógicos (`&` y `\|`); `if ... then do ... end` requiere el `do` explícito; una instancia no alcanza los métodos de clase con `self~...` |

---

## 🚀 Compilación rápida / Quick Build

```bash
# Naive Sort Tests
cd naive_sort
rexx test/naive_sort_tests.rexx

# Data Structures Basics Tests
cd data_structures_basics
rexx test/data_structures_basics_tests.rexx

# Data Structures Advanced Tests
cd data_structures_advanced
rexx test/data_structures_advanced_tests.rexx

# Efficient Sort Tests
cd ../efficient_sort
rexx test/efficient_sort_tests.rexx
```

---

## ▶️ Siguiente / Next

👉 Continúa con los módulos pendientes de esta fase en el [Roadmap](https://yorche3.github.io/programming_languages/ROADMAP/).
👉 Continue with the pending modules of this phase in the [Roadmap](https://yorche3.github.io/programming_languages/ROADMAP/).

---

*[← Volver a Core](../README.md)*

*🌐 [github.com/yorche3/programming_languages](https://github.com/yorche3/programming_languages) · [GitHub Pages](https://yorche3.github.io/programming_languages/)*
