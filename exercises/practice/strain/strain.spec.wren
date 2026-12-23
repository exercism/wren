import "./strain" for Strain
import "wren-testie/testie" for Testie, Expect

Testie.test("Strain") { |do, skip|
  do.test("keep on empty list returns empty list") {
    var list = []
    var actual = Strain.keep(list) { |x| true }
    Expect.value(actual).toEqual([])
  }

  skip.test("keeps everything") {
    var list = [1, 3, 5]
    var actual = Strain.keep(list) { |x| true }
    Expect.value(actual).toEqual([1, 3, 5])
  }

  skip.test("keeps nothing") {
    var list = [1, 3, 5]
    var actual = Strain.keep(list) { |x| false }
    Expect.value(actual).toEqual([])
  }

  skip.test("keeps first and last") {
    var list = [1, 2, 3]
    var actual = Strain.keep(list) { |x| x % 2 == 1 }
    Expect.value(actual).toEqual([1, 3])
  }

  skip.test("keeps neither first nor last") {
    var list = [1, 2, 3]
    var actual = Strain.keep(list) { |x| x % 2 == 0 }
    Expect.value(actual).toEqual([2])
  }

  skip.test("keeps strings") {
    var list = ["apple", "zebra", "banana", "zombies", "cherimoya", "zealot"]
    var actual = Strain.keep(list) { |x| x.startsWith("z") }
    Expect.value(actual).toEqual(["zebra", "zombies", "zealot"])
  }

  skip.test("keeps lists") {
    var list = [[1, 2, 3], [5, 5, 5], [5, 1, 2], [2, 1, 2], [1, 5, 2], [2, 2, 1], [1, 2, 5]]
    var actual = Strain.keep(list) { |x| x.contains(5) }
    Expect.value(actual).toEqual([[5, 5, 5], [5, 1, 2], [1, 5, 2], [1, 2, 5]])
  }

  skip.test("discard on empty list returns empty list") {
    var list = []
    var actual = Strain.discard(list) { |x| true }
    Expect.value(actual).toEqual([])
  }

  skip.test("discards everything") {
    var list = [1, 3, 5]
    var actual = Strain.discard(list) { |x| true }
    Expect.value(actual).toEqual([])
  }

  skip.test("discards nothing") {
    var list = [1, 3, 5]
    var actual = Strain.discard(list) { |x| false }
    Expect.value(actual).toEqual([1, 3, 5])
  }

  skip.test("discards first and last") {
    var list = [1, 2, 3]
    var actual = Strain.discard(list) { |x| x % 2 == 1 }
    Expect.value(actual).toEqual([2])
  }

  skip.test("discards neither first nor last") {
    var list = [1, 2, 3]
    var actual = Strain.discard(list) { |x| x % 2 == 0 }
    Expect.value(actual).toEqual([1, 3])
  }

  skip.test("discards strings") {
    var list = ["apple", "zebra", "banana", "zombies", "cherimoya", "zealot"]
    var actual = Strain.discard(list) { |x| x.startsWith("z") }
    Expect.value(actual).toEqual(["apple", "banana", "cherimoya"])
  }

  skip.test("discards lists") {
    var list = [[1, 2, 3], [5, 5, 5], [5, 1, 2], [2, 1, 2], [1, 5, 2], [2, 2, 1], [1, 2, 5]]
    var actual = Strain.discard(list) { |x| x.contains(5) }
    Expect.value(actual).toEqual([[1, 2, 3], [2, 1, 2], [2, 2, 1]])
  }
}
