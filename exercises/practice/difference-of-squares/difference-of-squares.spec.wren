import "./difference-of-squares" for Squares
import "wren-testie/testie" for Testie, Expect

Testie.test("Squares") { |do, skip|
  do.test("square of sum 1") {
    Expect.value(Squares.squareOfSum(1)).toEqual(1)
  }

  skip.test("square of sum 5") {
    Expect.value(Squares.squareOfSum(5)).toEqual(225)
  }

  skip.test("square of sum 100") {
    Expect.value(Squares.squareOfSum(100)).toEqual(25502500)
  }

  skip.test("sum of squares 1") {
    Expect.value(Squares.sumOfSquares(1)).toEqual(1)
  }

  skip.test("sum of squares 5") {
    Expect.value(Squares.sumOfSquares(5)).toEqual(55)
  }

  skip.test("sum of squares 100") {
    Expect.value(Squares.sumOfSquares(100)).toEqual(338350)
  }

  skip.test("difference of squares 1") {
    Expect.value(Squares.differenceOfSquares(1)).toEqual(0)
  }

  skip.test("difference of squares 5") {
    Expect.value(Squares.differenceOfSquares(5)).toEqual(170)
  }

  skip.test("difference of squares 100") {
    Expect.value(Squares.differenceOfSquares(100)).toEqual(25164150)
  }
}
