import "./accumulate" for Accumulate
import "wren-testie/testie" for Testie, Expect

Testie.test("accumulate") { |do, skip|
  do.test("accumulate empty") {
    var list = []
    var actual = Accumulate.call(list) { |x| x * x }
    Expect.value(actual).toEqual([])
  }

  skip.test("accumulate squares") {
    var list = [1, 2, 3]
    var actual = Accumulate.call(list) { |x| x * x }
    Expect.value(actual).toEqual([1, 4, 9])
  }

  skip.test("accumulate reversed strings") {
    var list = ["the", "quick", "brown", "fox", "etc"]
    var actual = Accumulate.call(list) { |x| x[-1..0] }
    Expect.value(actual).toEqual(["eht", "kciuq", "nworb", "xof", "cte"])
  }

  skip.test("accumulate recursively") {
    var list = ["a", "b", "c"]
    var actual = Accumulate.call(list) { |x| Accumulate.call(["1", "2", "3"]) { |y| x + y } }
    Expect.value(actual).toEqual([
      ["a1", "a2", "a3"],
      ["b1", "b2", "b3"],
      ["c1", "c2", "c3"],
    ])
  }

  skip.test("accumulate hellos") {
    var list = ["bob", "mary", "sue"]
    var actual = Accumulate.call(list) { |x| "hello, %(x)" }
    Expect.value(actual).toEqual(["hello, bob", "hello, mary", "hello, sue"])
  }
}
