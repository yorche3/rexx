/* efficient_sort — quick_sort, merge_sort, heap_sort, red_black_tree_sort
 *
 * Especificación: 08_Efficient_Sort
 *
 * Las secuencias presentes son arrays densos de enteros; .Nil indica ausencia.
 * quick_sort y heap_sort ordenan in-place el array recibido y devuelven ese
 * mismo objeto; merge_sort y red_black_tree_sort devuelven un array nuevo sin
 * modificar la entrada, incluso con cero o un elemento.
 *
 * Costes: quick es Hoare con pivote central, O(n log n) promedio y O(n^2) peor,
 * con pila O(log n) al recurrir solo la partición menor; merge es O(n log n)
 * estable con buffer auxiliar O(n); heap es O(n log n) con sift_down iterativo
 * y construcción bottom-up O(n); el LLRB 2-3 guarda un contador por clave,
 * inserta en O(log(d + 1)) y emite in-order en Theta(n).
 *
 * Nota de ooRexx: `&` y `|` no cortocircuitan, así que las comprobaciones se
 * escriben con `if` anidados; el acceso indexado a .Array es 1-based y la
 * escritura usa la forma `arr[i] = v`.
 */

::class EfficientSort public

/* ===== Quick Sort: Hoare con pivote central ===== */

::method quick_sort class
  use arg arr
  if arr == .Nil then return .Nil
  n = arr~items
  if n > 1 then self~quick_range(arr, 1, n)
  return arr

/* Recurre solo la partición menor e itera la mayor: pila O(log n). */
::method quick_range class
  use arg arr, low, high
  do while low < high
    p = self~quick_partition(arr, low, high)
    if p - low < high - p - 1 then do
      self~quick_range(arr, low, p)
      low = p + 1
    end
    else do
      self~quick_range(arr, p + 1, high)
      high = p
    end
  end
  return

/* Partición de Hoare 1-based; devuelve la frontera j con low <= j < high. */
::method quick_partition class
  use arg arr, low, high
  pivot = arr[low + (high - low) % 2]
  i = low
  j = high
  do forever
    do while i < high
      if arr[i] >= pivot then leave
      i = i + 1
    end
    do while j > low
      if arr[j] <= pivot then leave
      j = j - 1
    end
    if i >= j then leave
    t = arr[i]
    arr[i] = arr[j]
    arr[j] = t
    i = i + 1
    j = j - 1
  end
  return j

/* ===== Merge Sort: división a la mitad y fusión estable ===== */

::method merge_sort class
  use arg arr
  if arr == .Nil then return .Nil
  return self~merge_sorted(arr)

/* Reconstruye por niveles; el caso base devuelve siempre un array nuevo. */
::method merge_sorted class
  use arg arr
  n = arr~items
  if n <= 1 then do
    out = .array~new(n)
    do i = 1 to n
      out~append(arr[i])
    end
    return out
  end
  mid = n % 2
  left = self~merge_sorted(self~slice(arr, 1, mid))
  right = self~merge_sorted(self~slice(arr, mid + 1, n))
  return self~merge_combine(left, right)

/* Copia el tramo [first, last] en un array nuevo. */
::method slice class
  use arg arr, first, last
  count = last - first + 1
  if count < 0 then count = 0
  out = .array~new(count)
  do i = first to last
    out~append(arr[i])
  end
  return out

/* Fusiona dos arrays ordenados; la izquierda gana en igualdad (estable). */
::method merge_combine class
  use arg left, right
  nl = left~items
  nr = right~items
  out = .array~new(nl + nr)
  i = 1
  j = 1
  do while i <= nl
    if j > nr then do
      out~append(left[i])
      i = i + 1
    end
    else do
      if left[i] <= right[j] then do
        out~append(left[i])
        i = i + 1
      end
      else do
        out~append(right[j])
        j = j + 1
      end
    end
  end
  do while j <= nr
    out~append(right[j])
    j = j + 1
  end
  return out

/* ===== Heap Sort: max-heap plano 1-based sobre el array recibido ===== */

::method heap_sort class
  use arg arr
  if arr == .Nil then return .Nil
  n = arr~items
  if n > 1 then do
    self~heap_build(arr)
    do last = n to 2 by -1
      t = arr[1]
      arr[1] = arr[last]
      arr[last] = t
      self~sift_down(arr, last - 1, 1)
    end
  end
  return arr

/* Construcción bottom-up en O(n) sobre el array recibido. */
::method heap_build class
  use arg arr
  if arr == .Nil then return .Nil
  n = arr~items
  if n > 1 then do
    i = n % 2
    do while i >= 1
      self~sift_down(arr, n, i)
      i = i - 1
    end
  end
  return arr

/* Descenso iterativo in-place sobre el prefijo [1, n] con raíz 1-based.
 * Con límites inválidos (1 <= root <= n <= arr~items) devuelve .Nil sin mutar.
 */
::method sift_down class
  use arg arr, n, root
  if arr == .Nil then return .Nil
  items = arr~items
  if n < 1 then return .Nil
  if n > items then return .Nil
  if root < 1 then return .Nil
  if root > n then return .Nil
  current = root
  half = n % 2
  do while current <= half
    left = 2 * current
    right = left + 1
    largest = current
    if arr[left] > arr[largest] then largest = left
    if right <= n then do
      if arr[right] > arr[largest] then largest = right
    end
    if largest == current then leave
    t = arr[current]
    arr[current] = arr[largest]
    arr[largest] = t
    current = largest
  end
  return arr

/* ===== Red-Black Tree Sort: LLRB 2-3 con contador ===== */

::method red_black_tree_sort class
  use arg arr
  if arr == .Nil then return .Nil
  tree = .RedBlackTree~rb_empty
  do v over arr
    tree~rb_insert(v)
  end
  return tree~rb_to_sequence

/* Arbol opaco de prueba: rb_empty crea un arbol; rb_insert lo modifica,
 * completa el balance, ennegrece la raiz y devuelve el mismo arbol.
 * rb_to_sequence devuelve un array nuevo. rb_snapshot devuelve .Nil para una
 * hoja ausente o un array independiente [key, count, is_red, left, right].
 */
::class RedBlackTree public

::attribute root private

/* ooRexx deja los atributos sin asignar con su propio nombre como valor, no
 * con .Nil; la raíz del árbol vacío se inicializa de forma explícita.
 */
::method init
  self~root = .Nil
  return

::method rb_empty class
  return self~new

::method rb_insert
  use arg value
  self~root = self~insert_node(self~root, value)
  self~root~color = 0
  return self

/* NIL es una hoja conceptual negra: is_red sobre ausencia es 0. */
::method is_red
  use arg node
  if node == .Nil then return 0
  if node~color = 1 then return 1
  return 0

/* Inserción LLRB de referencia (2-3) con las tres reparaciones en orden:
 * rotar izquierda, rotar derecha e invertir colores. Puede devolver raíz roja.
 */
::method insert_node
  use arg node, value
  if node == .Nil then return .RedBlackNode~new(value)
  if value < node~key then do
    node~left = self~insert_node(node~left, value)
  end
  else do
    if value > node~key then do
      node~right = self~insert_node(node~right, value)
    end
    else do
      node~count = node~count + 1
    end
  end
  h = node
  if self~is_red(h~right) then do
    if \self~is_red(h~left) then h = self~rotate_left(h)
  end
  if self~is_red(h~left) then do
    if self~is_red(h~left~left) then h = self~rotate_right(h)
  end
  if self~is_red(h~left) then do
    if self~is_red(h~right) then self~flip_colors(h)
  end
  return h

/* Rotación izquierda: transfiere el color del enlace y devuelve la nueva raíz. */
::method rotate_left
  use arg node
  child = node~right
  node~right = child~left
  child~left = node
  child~color = node~color
  node~color = 1
  return child

/* Rotación derecha: misma transferencia del color del enlace. */
::method rotate_right
  use arg node
  child = node~left
  node~left = child~right
  child~right = node
  child~color = node~color
  node~color = 1
  return child

/* Invierte el color del nodo y de sus dos hijos rojos. */
::method flip_colors
  use arg node
  node~color = 1 - node~color
  node~left~color = 1 - node~left~color
  node~right~color = 1 - node~right~color
  return

/* Emisión in-order en Theta(n): recorre el árbol una vez y añade cada clave
 * tantas veces como su contador. */
::method rb_to_sequence
  out = .array~new
  self~emit(self~root, out)
  return out

::method emit
  use arg node, out
  if node == .Nil then return
  self~emit(node~left, out)
  do i = 1 to node~count
    out~append(node~key)
  end
  self~emit(node~right, out)
  return

/* Copia independiente de la estructura para inspección: [key, count, is_red,
 * left, right], con los hijos en el mismo formato y .Nil en las hojas. */
::method rb_snapshot
  return self~snapshot_node(self~root)

::method snapshot_node
  use arg node
  if node == .Nil then return .Nil
  return .array~of(node~key, node~count, node~color, self~snapshot_node(node~left), self~snapshot_node(node~right))

/* Nodo propio del LLRB; no se exporta como API de dominio.
 * color: 1 = rojo, 0 = negro. */
::class RedBlackNode

::attribute key
::attribute count
::attribute color
::attribute left
::attribute right

::method init
  use arg value
  self~key = value
  self~count = 1
  self~color = 1
  self~left = .Nil
  self~right = .Nil
  return
