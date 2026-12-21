import "./flatten-array" for Flatten
import "wren-testie/testie" for Testie, Expect

Testie.test("Flatten Array") { |do, skip|
  do.test("empty") {
    var nested = []
    Expect.value(Flatten.flatten(nested)).toEqual([])
  }

  skip.test("no nesting") {
    var nested = [0, 1, 2]
    Expect.value(Flatten.flatten(nested)).toEqual([0, 1, 2])
  }

  skip.test("flattens a nested array") {
    var nested = [[[]]]
    Expect.value(Flatten.flatten(nested)).toEqual([])
  }

  skip.test("flattens array with just integers present") {
    var nested = [
      1,
      [2, 3, 4, 5, 6, 7],
      8,
    ]
    Expect.value(Flatten.flatten(nested)).toEqual([1, 2, 3, 4, 5, 6, 7, 8])
  }

  skip.test("5 level nesting") {
    var nested = [
      0,
      2,
      [
        [2, 3],
        8,
        100,
        4,
        [[[50]]],
      ],
      -2,
    ]
    Expect.value(Flatten.flatten(nested)).toEqual([0, 2, 2, 3, 8, 100, 4, 50, -2])
  }

  skip.test("5 level nesting with multiple nested arrays") {
    var nested = [
      1,
      [
        2,
        [[3]],
        [
          4,
          [[5]],
        ],
        6,
        7,
      ],
      8,
    ]
    Expect.value(Flatten.flatten(nested)).toEqual([1, 2, 3, 4, 5, 6, 7, 8])
  }

  skip.test("null values are omitted from the final result") {
    var nested = [1, 2, null]
    Expect.value(Flatten.flatten(nested)).toEqual([1, 2])
  }

  skip.test("consecutive null values at the front of the array are omitted from the final result") {
    var nested = [null, null, 3]
    Expect.value(Flatten.flatten(nested)).toEqual([3])
  }

  skip.test("consecutive null values in the middle of the array are omitted from the final result") {
    var nested = [1, null, null, 4]
    Expect.value(Flatten.flatten(nested)).toEqual([1, 4])
  }

  skip.test("4 level nested array with null values") {
    var nested = [
      0,
      2,
      [
        [2, 3],
        8,
        [[100]],
        null,
        [[null]],
      ],
      -2,
    ]
    Expect.value(Flatten.flatten(nested)).toEqual([0, 2, 2, 3, 8, 100, -2])
  }

  skip.test("all values in nested array are null") {
    var nested = [
      null,
      [[[null]]],
      null,
      null,
      [
        [null, null],
        null,
      ],
      null,
    ]
    Expect.value(Flatten.flatten(nested)).toEqual([])
  }
}
