import "./square-root" for SquareRoot
import "wren-testie/testie" for Testie, Expect

Testie.test("SquareRoot") { |do, skip|
  do.test("root of 1") {
    Expect.value(SquareRoot.squareRoot(1)).toEqual(1)
  }

  skip.test("root of 4") {
    Expect.value(SquareRoot.squareRoot(4)).toEqual(2)
  }

  skip.test("root of 25") {
    Expect.value(SquareRoot.squareRoot(25)).toEqual(5)
  }

  skip.test("root of 81") {
    Expect.value(SquareRoot.squareRoot(81)).toEqual(9)
  }

  skip.test("root of 196") {
    Expect.value(SquareRoot.squareRoot(196)).toEqual(14)
  }

  skip.test("root of 65025") {
    Expect.value(SquareRoot.squareRoot(65025)).toEqual(255)
  }
}
