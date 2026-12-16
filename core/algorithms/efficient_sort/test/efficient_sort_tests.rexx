/* Casos de prueba de la especificación 08_Efficient_Sort.md
 *
 * Contrato: cuatro ordenamientos (EfficientSort quick_sort, merge_sort,
 * heap_sort, red_black_tree_sort) y la superficie de prueba de la Vía B
 * (heap_build, sift_down, RedBlackTree rb_empty/rb_insert/rb_to_sequence/
 * rb_snapshot). Las secuencias presentes son arrays de enteros; .Nil es la
 * entrada ausente y se distingue de .array~new, [0] y [-1].
 *
 * Aislamiento: cada algoritmo recibe una copia nueva del fixture.
 * Sin tabla de pares compartida entre contratos: los ordenamientos recorren
 * los cuatro algoritmos por caso; heap y árbol tienen escenarios propios.
 */

aResult = .TestSuite~new(.EfficientSortTest)~execute
aResult~print

::requires "OOREXXUNIT.CLS"
::requires "src/efficient_sort.rexx"

::class EfficientSortTest subclass TestCase

/* Ordenamiento y propiedad ------------------------------------------------ */

::method testUnorderedSequence
  self~checkSort("unordered sequence", .array~of(12, 11, 13, 5, 6, 7), .array~of(5, 6, 7, 11, 12, 13))

::method testSequenceWithDuplicates
  self~checkSort("sequence with duplicates", .array~of(4, 10, 3, 5, 1, 4), .array~of(1, 3, 4, 4, 5, 10))

::method testAllEqual
  self~checkSort("all equal", .array~of(5, 5, 5), .array~of(5, 5, 5))

::method testAscending
  self~checkSort("ascending", .array~of(1, 2, 3, 4, 5), .array~of(1, 2, 3, 4, 5))

::method testReverseOrdered
  self~checkSort("reverse ordered", .array~of(9, 8, 7, 6, 5, 4), .array~of(4, 5, 6, 7, 8, 9))

::method testOddAndEvenSized
  self~checkSort("odd sized", .array~of(3, 1, 2), .array~of(1, 2, 3))
  self~checkSort("even sized", .array~of(4, 2, 1, 3), .array~of(1, 2, 3, 4))

::method testNegatives
  self~checkSort("negatives", .array~of(0, -5, 7, -2, 3), .array~of(-5, -2, 0, 3, 7))

::method testTwoElements
  self~checkSort("two elements swapped", .array~of(2, 1), .array~of(1, 2))
  self~checkSort("two elements ordered", .array~of(1, 2), .array~of(1, 2))
  self~checkSort("two elements equal", .array~of(1, 1), .array~of(1, 1))

::method testRepeatedNegatives
  self~checkSort("repeated negatives", .array~of(-1, 0, -1), .array~of(-1, -1, 0))

::method testSingleAndEmpty
  self~checkSort("single element", .array~of(1), .array~of(1))
  self~checkSort("empty", .array~new, .array~new)

::method testAbsentInput
  names = self~algorithms
  do alg over names
    res = .EfficientSort~send(alg, .Nil)
    self~assertTrue(res == .Nil, alg "should return absent for absent input")
  end
  /* La ausencia es distinta de la secuencia presente vacía, [0] y [-1] */
  do alg over names
    res = .EfficientSort~send(alg, .array~new)
    self~assertFalse(res == .Nil, alg "should return a present empty sequence for [], not absent")
    res = .EfficientSort~send(alg, .array~of(0))
    self~assertFalse(res == .Nil, alg "should return a present sequence for [0], not absent")
    res = .EfficientSort~send(alg, .array~of(-1))
    self~assertFalse(res == .Nil, alg "should return a present sequence for [-1], not absent")
  end

/* Heap -------------------------------------------------------------------- */

::method testHeapBuildAndExtractions
  fixtures = .array~of(-
    .array~of(12, 11, 13, 5, 6, 7), -
    .array~of(4, 10, 3, 5, 1, 4, 9), -
    .array~of(9, 8, 7, 6, 5, 4, 3, 2), -
    .array~of(0, -5, 7, -2, 3), -
    .array~of(3, 1, 2, 4), -
    .array~of(2, 1))
  do fx over fixtures
    arr = fx~copy
    size = arr~items
    label = "heap of size" size "from" self~show(fx)
    res = .EfficientSort~heap_build(arr)
    self~assertTrue(res~identityHash == arr~identityHash, label "heap_build should return the same array")
    self~assertTrue(self~isHeap(arr, size), label "should satisfy parent >= children after heap_build")
    self~assertTrue(self~sameFrequencies(fx, arr), label "heap_build should keep the multiset of values")
    do n = size to 2 by -1
      t = arr[1]; arr[1] = arr[n]; arr[n] = t
      m = n - 1
      res = .EfficientSort~sift_down(arr, m, 1)
      self~assertTrue(res~identityHash == arr~identityHash, label "sift_down should return the same array at n="m)
      self~assertTrue(self~isHeap(arr, m), label "should satisfy parent >= children after extraction with n="m)
      self~assertTrue(self~suffixOk(arr, n, size), label "should keep a sorted suffix with values >= prefix after extraction with n="m)
    end
    self~assertTrue(self~sameFrequencies(fx, arr), label "extractions should keep the multiset of values")
  end

::method testHeapInvalidArguments
  res = .EfficientSort~heap_build(.Nil)
  self~assertTrue(res == .Nil, "heap_build should return absent for absent input")
  res = .EfficientSort~sift_down(.Nil, 1, 1)
  self~assertTrue(res == .Nil, "sift_down should return absent for absent input")
  bad = .array~of(.array~of(1, 2, 3), 4, 1, -
                  .array~of(1, 2, 3), 3, 0, -
                  .array~of(1, 2, 3), 2, 3, -
                  .array~of(1, 2, 3), 0, 1)
  do i = 1 to bad~items by 3
    arr = bad[i]
    res = .EfficientSort~sift_down(arr, bad[i + 1], bad[i + 2])
    label = "sift_down with n="bad[i + 1] "root="bad[i + 2]
    self~assertTrue(res == .Nil, label "should return absent")
    self~assertTrue(self~arraysEqual(arr, .array~of(1, 2, 3)), label "should not mutate the array")
  end

/* Árbol rojo-negro (LLRB) -------------------------------------------------- */

::method testTreeEmpty
  tree = .RedBlackTree~rb_empty
  if \self~assertTrue(tree \== .Nil, "rb_empty should create a tree") then return
  self~assertTrue(tree~rb_snapshot == .Nil, "empty tree snapshot should be an absent leaf")
  seq = tree~rb_to_sequence
  self~assertFalse(seq == .Nil, "empty tree rb_to_sequence should be a present sequence")
  if seq \== .Nil then self~assertEquals(0, seq~items, "empty tree rb_to_sequence should be empty")

::method testTreeLeftRotation
  tree = self~buildTree(.array~of(1, 2))
  if tree == .Nil then return
  root = tree~rb_snapshot
  if \self~assertFalse(root == .Nil, "tree [1, 2] should have a root") then return
  self~assertEquals(2, root[1], "[1, 2] should rotate left leaving 2 as root")
  self~assertEquals(0, root[3], "[1, 2] root should be black")
  left = root[4]
  if \self~assertFalse(left == .Nil, "[1, 2] root should have a left child") then return
  self~assertEquals(1, left[1], "[1, 2] left child should be 1")
  self~assertEquals(1, left[3], "[1, 2] left child should be red")
  self~assertTrue(root[5] == .Nil, "[1, 2] should have no right child")

::method testTreeRightRotation
  tree = self~buildTree(.array~of(3, 2, 1))
  if tree == .Nil then return
  self~assertThreeNodes(tree~rb_snapshot, "[3, 2, 1]")

::method testTreeCombinedRotations
  tree = self~buildTree(.array~of(3, 1, 2))
  if tree == .Nil then return
  self~assertThreeNodes(tree~rb_snapshot, "[3, 1, 2]")

::method testTreePropagation
  tree = self~buildTree(.array~of(1, 2, 3, 4, 5, 6, 7))
  if tree == .Nil then return
  self~assertEquals("1 2 3 4 5 6 7", self~show(tree~rb_to_sequence), "ascending insertion should emit in-order")

::method testTreeReverseInsertion
  tree = self~buildTree(.array~of(7, 6, 5, 4, 3, 2, 1))
  if tree == .Nil then return
  self~assertEquals("1 2 3 4 5 6 7", self~show(tree~rb_to_sequence), "descending insertion should emit in-order")

::method testTreeCounts
  tree = self~buildTree(.array~of(2, 2, 1, 3, 2))
  if tree == .Nil then return
  self~assertEquals("1 2 2 2 3", self~show(tree~rb_to_sequence), "duplicates should be emitted by count in-order")
  root = tree~rb_snapshot
  if \self~assertFalse(root == .Nil, "tree with duplicates should have a root") then return
  self~assertEquals(2, root[1], "tree [2, 2, 1, 3, 2] should keep 2 at the root")
  self~assertEquals(3, root[2], "node 2 should count its three insertions")

::method testTreeSnapshotIndependence
  tree = self~buildTree(.array~of(1, 2, 3))
  if tree == .Nil then return
  snap = tree~rb_snapshot
  if \self~assertFalse(snap == .Nil, "snapshot should not be absent for a non empty tree") then return
  snap[1] = 999
  again = tree~rb_snapshot
  if \self~assertFalse(again == .Nil, "second snapshot should not be absent") then return
  self~assertEquals(2, again[1], "mutating a snapshot should not alter the tree")
  seq = tree~rb_to_sequence
  seq[1] = 999
  self~assertEquals("1 2 3", self~show(tree~rb_to_sequence), "mutating rb_to_sequence output should not alter the tree")

/* Ayudas --------------------------------------------------------------------- */

::method algorithms
  return .array~of("quick_sort", "merge_sort", "heap_sort", "red_black_tree_sort")

::method checkSort
  use arg label, input, expected
  do alg over self~algorithms
    work = input~copy
    before = input~copy
    res = .EfficientSort~send(alg, work)
    ctx = alg "["label"]"
    if \self~assertFalse(res == .Nil, ctx "should return a present sequence") then iterate
    self~assertEquals(self~show(expected), self~show(res), ctx "should return the sorted sequence")
    self~assertEquals(expected~items, res~items, ctx "should keep the length")
    self~assertTrue(self~sameFrequencies(input, res), ctx "should keep the frequency of every value")
    if alg == "quick_sort" | alg == "heap_sort" then do
      self~assertTrue(res~identityHash == work~identityHash, ctx "should sort the received array in place")
      self~assertEquals(self~show(expected), self~show(work), ctx "should leave the received array sorted")
    end
    else do
      self~assertFalse(res~identityHash == work~identityHash, ctx "should return a different container")
      self~assertEquals(self~show(before), self~show(work), ctx "should not alter its input")
    end
  end

::method show
  use arg arr
  if arr == .Nil then return "absent"
  out = ""
  do v over arr
    out = out v
  end
  return strip(out)

::method arraysEqual
  use arg a, b
  return self~show(a) == self~show(b)

::method sameFrequencies
  use arg a, b
  if a == .Nil | b == .Nil then return 0
  if a~items \= b~items then return 0
  counts = .directory~new
  do v over a
    if counts~at(v) == .Nil then counts~put(1, v)
    else counts~put(counts~at(v) + 1, v)
  end
  do v over b
    if counts~at(v) == .Nil then return 0
    counts~put(counts~at(v) - 1, v)
  end
  do k over counts~allIndexes
    if counts~at(k) \= 0 then return 0
  end
  return 1

::method isHeap
  use arg arr, n
  do i = 1 to n
    l = 2 * i
    r = l + 1
    if l <= n then if arr[l] > arr[i] then return 0
    if r <= n then if arr[r] > arr[i] then return 0
  end
  return 1

::method suffixOk
  use arg arr, from, size
  do i = from to size
    if i < size then if arr[i] > arr[i + 1] then return 0
    do j = 1 to from - 1
      if arr[j] > arr[i] then return 0
    end
  end
  return 1

::method buildTree
  use arg seq
  tree = .RedBlackTree~rb_empty
  if \self~assertTrue(tree \== .Nil, "rb_empty should create a tree") then return .Nil
  done = 0
  expectedSeq = .array~new
  do v over seq
    res = tree~rb_insert(v)
    done = done + 1
    expectedSeq~append(v)
    if \self~assertTrue(res \== .Nil & res~identityHash == tree~identityHash, "rb_insert of" v "should return the same tree") then return .Nil
    self~checkTree(tree, done, "after inserting" v "(insertion" done "of" self~show(seq)")")
  end
  return tree

::method checkTree
  use arg tree, inserted, ctx
  root = tree~rb_snapshot
  if \self~assertFalse(root == .Nil, ctx "tree should not be empty") then return
  info = .directory~new
  info~put("", "msg")
  info~put(0, "total")
  self~assertEquals(0, root[3], ctx "root should be black")
  self~validate(root, .Nil, .Nil, info)
  self~assertEquals("", info~at("msg"), ctx "should satisfy the LLRB invariants:" info~at("msg"))
  self~assertEquals(inserted, info~at("total"), ctx "counts should sum to the number of insertions")

/* Devuelve la altura negra; acumula violaciones en info("msg"). */
::method validate
  use arg node, lo, hi, info
  if node == .Nil then return 1
  key = node[1]; count = node[2]; red = node[3]; left = node[4]; right = node[5]
  if count <= 0 then info~put(info~at("msg") "non-positive count at" key";", "msg")
  info~put(info~at("total") + count, "total")
  if lo \== .Nil then if key <= lo then info~put(info~at("msg") "BST order broken at" key";", "msg")
  if hi \== .Nil then if key >= hi then info~put(info~at("msg") "BST order broken at" key";", "msg")
  if red = 1 then do
    if left \== .Nil then if left[3] = 1 then info~put(info~at("msg") "red-red at" key";", "msg")
    if right \== .Nil then if right[3] = 1 then info~put(info~at("msg") "red-red at" key";", "msg")
  end
  if right \== .Nil then if right[3] = 1 then info~put(info~at("msg") "red right link at" key";", "msg")
  lh = self~validate(left, lo, key, info)
  rh = self~validate(right, key, hi, info)
  if lh \= rh then info~put(info~at("msg") "black height differs at" key";", "msg")
  if red = 1 then return lh
  return lh + 1

::method assertThreeNodes
  use arg root, label
  if \self~assertFalse(root == .Nil, label "should have a root") then return
  self~assertEquals(2, root[1], label "should have 2 at the root")
  self~assertEquals(0, root[3], label "root should be black")
  do side = 4 to 5
    child = root[side]
    if \self~assertFalse(child == .Nil, label "root should have both children") then return
    self~assertEquals(0, child[3], label "children should be black after the color flip")
  end
  self~assertEquals(1, root[4][1], label "left child should be 1")
  self~assertEquals(3, root[5][1], label "right child should be 3")
