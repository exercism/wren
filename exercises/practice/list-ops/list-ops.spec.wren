import "./list-ops" for ListOps
import "wren-testie/testie" for Testie, Expect

Testie.test("ListOps") { |do, skip|
  /* Wren-specific tests. These are "primitive" operations.
   * You can use List methods for these.
   */

  do.test("can be instantiated with a list of elements, and can be converted to a list") {
    var list = ListOps.new([1, 2, 3, 4])
    Expect.value(list.toList).toEqual([1, 2, 3, 4])
  }

  skip.test("can be instantiated with no elements") {
    var list = ListOps.new()
    Expect.value(list.toList).toEqual([])
  }

  skip.test("can add an item") {
    var list = ListOps.new([1, 2])
    list.add(3)
    Expect.value(list.toList).toEqual([1, 2, 3])
  }

  skip.test("can iterate") {
    var list = ListOps.new([1, 2, 3, 4])
    var result = []
    for (element in list) {
      result.add(element * 10)
    }
    Expect.value(result).toEqual([10, 20, 30, 40])
  }

  skip.test("does not mutate given values") {
    var elements = [1, 2, 3]
    var list = ListOps.new(elements)
    elements.add(4)
    Expect.value(list.toList).toEqual([1, 2, 3])
  }

  skip.test("does not mutate returned values") {
    var list = ListOps.new([4, 5, 6])
    var elements = list.toList
    elements.add(7)
    Expect.value(list.toList).toEqual([4, 5, 6])
  }

  /* From here down, stay away from List/Sequence methods */

  skip.test("append entries to a list and return the new list -> empty lists") {
    var list1 = ListOps.new()
    var list2 = ListOps.new()
    list1.addAll(list2)
    Expect.value(list1.toList).toEqual([])
  }

  skip.test("append entries to a list and return the new list -> list to empty list") {
    var list1 = ListOps.new()
    var list2 = ListOps.new([1, 2, 3, 4])
    list1.addAll(list2)
    Expect.value(list1.toList).toEqual([1, 2, 3, 4])
  }

  skip.test("append entries to a list and return the new list -> empty list to list") {
    var list1 = ListOps.new([1, 2, 3, 4])
    var list2 = ListOps.new()
    list1.addAll(list2)
    Expect.value(list1.toList).toEqual([1, 2, 3, 4])
  }

  skip.test("append entries to a list and return the new list -> non-empty lists") {
    var list1 = ListOps.new([1, 2])
    var list2 = ListOps.new([2, 3, 4, 5])
    list1.addAll(list2)
    Expect.value(list1.toList).toEqual([1, 2, 2, 3, 4, 5])
  }

  skip.test("concatenate a list of lists -> empty list") {
    var result = ListOps.concat([])
    Expect.value(result.toList).toEqual([])
  }

  skip.test("concatenate a list of lists -> list of lists") {
    var result = ListOps.concat([[1, 2], [3], [], [4, 5, 6]])
    Expect.value(result.toList).toEqual([1, 2, 3, 4, 5, 6])
  }

  skip.test("concatenate a list of lists -> list of nested lists") {
    var result = ListOps.concat([[[1], [2]], [[3]], [[]], [[4, 5, 6]]])
    Expect.value(result.toList).toEqual([[1], [2], [3], [], [4, 5, 6]])
  }

  skip.test("filter list returning only values that satisfy the filter function -> empty list") {
    var result = ListOps.new().where {|x| x % 2 == 1}
    Expect.value(result.toList).toEqual([])
  }

  skip.test("filter list returning only values that satisfy the filter function -> non-empty list") {
    var result = ListOps.new([1, 2, 3, 5]).where {|x| x % 2 == 1}
    Expect.value(result.toList).toEqual([1, 3, 5])
  }

  skip.test("returns the length of a list -> empty list") {
    Expect.value(ListOps.new().count).toEqual(0)
  }

  skip.test("returns the length of a list -> non-empty list") {
    Expect.value(ListOps.new([1, 2, 3, 4]).count).toEqual(4)
  }

  skip.test("return a list of elements whose values equal the list value transformed by the mapping function -> empty list") {
    var result = ListOps.new().map {|x| x + 1}
    Expect.value(result.toList).toEqual([])
  }

  skip.test("return a list of elements whose values equal the list value transformed by the mapping function -> non-empty list") {
    var result = ListOps.new([1, 3, 5, 7]).map {|x| x + 1}
    Expect.value(result.toList).toEqual([2, 4, 6, 8])
  }

  skip.test("folds (reduces) the given list from the left with a function -> empty list") {
    var result = ListOps.new().reduce(2) {|acc, el| el * acc}
    Expect.value(result).toEqual(2)
  }

  skip.test("folds (reduces) the given list from the left with a function -> direction independent function applied to non-empty list") {
    var result = ListOps.new([1, 2, 3, 4]).reduce(5) {|acc, el| el + acc}
    Expect.value(result).toEqual(15)
  }

  skip.test("folds (reduces) the given list from the left with a function -> direction dependent function applied to non-empty list") {
    var result = ListOps.new([1, 2, 3, 4]).reduce(24) {|acc, el| el / acc}
    Expect.value(result).toEqual(64)
  }

  skip.test("folds (reduces) the given list from the right with a function -> empty list") {
    var result = ListOps.new().reduceRight(2) {|el, acc| el * acc}
    Expect.value(result).toEqual(2)
  }

  skip.test("folds (reduces) the given list from the right with a function -> direction independent function applied to non-empty list") {
    var result = ListOps.new([1, 2, 3, 4]).reduceRight(5) {|el, acc| el + acc}
    Expect.value(result).toEqual(15)
  }

  skip.test("folds (reduces) the given list from the right with a function -> direction dependent function applied to non-empty list") {
    var result = ListOps.new([1, 2, 3, 4]).reduceRight(24) {|el, acc| el / acc}
    Expect.value(result).toEqual(9)
  }

  skip.test("reverse the elements of the list -> empty list") {
    Expect.value(ListOps.new().reverse().toList).toEqual([])
  }

  skip.test("reverse the elements of the list -> non-empty even-length list") {
    Expect.value(ListOps.new([1, 3, 5, 7]).reverse().toList).toEqual([7, 5, 3, 1])
  }

  skip.test("reverse the elements of the list -> non-empty odd-length list") {
    Expect.value(ListOps.new([1, 3, 5, 7, 9, 11, 13]).reverse().toList).toEqual([13, 11, 9, 7, 5, 3, 1])
  }

  skip.test("reverse the elements of the list -> list of lists is not flattened") {
    Expect.value(ListOps.new([[1, 2], [3], [], [4, 5, 6]]).reverse().toList).toEqual([[4, 5, 6], [], [3], [1, 2]])
  }

  skip.test("non-mutating plus operator") {
    var list1 = ListOps.new([1, 2, 3])
    var list2 = ListOps.new([4, 5, 6])
    var result = list1 + list2
    Expect.value(result.toList).toEqual([1, 2, 3, 4, 5, 6])
    Expect.value(list1.toList).toEqual([1, 2, 3])
    Expect.value(list2.toList).toEqual([4, 5, 6])
  }
}
