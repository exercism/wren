import "./binary-search" for BinarySearch
import "wren-testie/testie" for Testie, Expect

Testie.test("BinarySearch") { |do, skip|
  do.test("finds a value in a list with one element") {
    Expect.value(BinarySearch.find([6], 6)).toEqual(0)
  }

  skip.test("finds a value in the middle of a list") {
    Expect.value(BinarySearch.find([1, 3, 4, 6, 8, 9, 11], 6)).toEqual(3)
  }

  skip.test("finds a value at the beginning of a list") {
    Expect.value(BinarySearch.find([1, 3, 4, 6, 8, 9, 11], 1)).toEqual(0)
  }

  skip.test("finds a value at the end of a list") {
    Expect.value(BinarySearch.find([1, 3, 4, 6, 8, 9, 11], 11)).toEqual(6)
  }

  skip.test("finds a value in a list of odd length") {
    Expect.value(BinarySearch.find([1, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377, 634], 144)).toEqual(9)
  }

  skip.test("finds a value in a list of even length") {
    Expect.value(BinarySearch.find([1, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377], 21)).toEqual(5)
  }

  skip.test("identifies that a value is not included in the list") {
    Expect.that {
      BinarySearch.find([1, 3, 4, 6, 8, 9, 11], 7)
    }.abortsWith("value not in list")
  }

  skip.test("a value smaller than the list's smallest value is not found") {
    Expect.that {
      BinarySearch.find([1, 3, 4, 6, 8, 9, 11], 0)
    }.abortsWith("value not in list")
  }

  skip.test("a value larger than the list's largest value is not found") {
    Expect.that {
      BinarySearch.find([1, 3, 4, 6, 8, 9, 11], 13)
    }.abortsWith("value not in list")
  }

  skip.test("nothing is found in an empty list") {
    Expect.that {
      BinarySearch.find([], 1)
    }.abortsWith("value not in list")
  }

  skip.test("nothing is found when the left and right bounds cross") {
    Expect.that {
      BinarySearch.find([1, 2], 0)
    }.abortsWith("value not in list")
  }
}
