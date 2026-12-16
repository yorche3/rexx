/* efficient_sort — quick_sort, merge_sort, heap_sort, red_black_tree_sort
 *
 * Especificación: 08_Efficient_Sort
 *
 * Las secuencias presentes son arrays densos de enteros; .Nil indica ausencia.
 * Quick y heap ordenan el array recibido; merge y red-black devuelven una
 * copia nueva. Los cuerpos son esqueletos, no implementaciones.
 */

::class EfficientSort public

::method quick_sort class
  use arg arr
  return .Nil

::method merge_sort class
  use arg arr
  return .Nil

::method heap_sort class
  use arg arr
  return .Nil

::method red_black_tree_sort class
  use arg arr
  return .Nil

/* Superficie de prueba del heap: ambos devuelven arr tras mutarlo; una
 * entrada ausente o limites invalidos devuelven .Nil sin mutar. root usa
 * indices desde 1: sift_down requiere 1 <= root <= n <= arr~items.
 */
::method heap_build class
  use arg arr
  return .Nil

::method sift_down class
  use arg arr, n, root
  return .Nil

/* Arbol opaco de prueba: rb_empty crea un arbol; rb_insert lo modifica,
 * completa el balance, ennegrece la raiz y devuelve el mismo arbol.
 * rb_to_sequence devuelve un array nuevo. rb_snapshot devuelve .Nil para
 * una hoja ausente o un array independiente [key, count, is_red, left,
 * right], con is_red igual a 1 o 0 y los hijos en el mismo formato.
 */
::class RedBlackTree public

::attribute root private

::method rb_empty class
  return .Nil

::method rb_insert
  use arg value
  return .Nil

::method rb_to_sequence
  return .Nil

::method rb_snapshot
  return .Nil

/* Nodo propio del LLRB; no se exporta como API de dominio. */
::class RedBlackNode

::attribute key
::attribute count
::attribute color
::attribute left
::attribute right

::method init
  use arg value
  return
