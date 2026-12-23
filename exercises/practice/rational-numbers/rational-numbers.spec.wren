import "./rational-numbers" for Rational
import "wren-testie/testie" for Testie, Expect

Testie.test("Rational") { |do, skip|
  do.test("Add two positive rational numbers") {
    Expect.value(Rational.new(1, 2) + Rational.new(2, 3)).toEqual(Rational.new(7, 6))
  }

  skip.test("Add a positive rational number and a negative rational number") {
    Expect.value(Rational.new(1, 2) + Rational.new(-2, 3)).toEqual(Rational.new(-1, 6))
  }

  skip.test("Add two negative rational numbers") {
    Expect.value(Rational.new(-1, 2) + Rational.new(-2, 3)).toEqual(Rational.new(-7, 6))
  }

  skip.test("Add a rational number to its additive inverse") {
    Expect.value(Rational.new(1, 2) + Rational.new(-1, 2)).toEqual(Rational.new(0, 1))
  }

  skip.test("Subtract two positive rational numbers") {
    Expect.value(Rational.new(1, 2) - Rational.new(2, 3)).toEqual(Rational.new(-1, 6))
  }

  skip.test("Subtract a positive rational number and a negative rational number") {
    Expect.value(Rational.new(1, 2) - Rational.new(-2, 3)).toEqual(Rational.new(7, 6))
  }

  skip.test("Subtract two negative rational numbers") {
    Expect.value(Rational.new(-1, 2) - Rational.new(-2, 3)).toEqual(Rational.new(1, 6))
  }

  skip.test("Subtract a rational number from itself") {
    Expect.value(Rational.new(1, 2) - Rational.new(1, 2)).toEqual(Rational.new(0, 1))
  }

  skip.test("Multiply two positive rational numbers") {
    Expect.value(Rational.new(1, 2) * Rational.new(2, 3)).toEqual(Rational.new(1, 3))
  }

  skip.test("Multiply a negative rational number by a positive rational number") {
    Expect.value(Rational.new(-1, 2) * Rational.new(2, 3)).toEqual(Rational.new(-1, 3))
  }

  skip.test("Multiply two negative rational numbers") {
    Expect.value(Rational.new(-1, 2) * Rational.new(-2, 3)).toEqual(Rational.new(1, 3))
  }

  skip.test("Multiply a rational number by its reciprocal") {
    Expect.value(Rational.new(1, 2) * Rational.new(2, 1)).toEqual(Rational.new(1, 1))
  }

  skip.test("Multiply a rational number by 1") {
    Expect.value(Rational.new(1, 2) * Rational.new(1, 1)).toEqual(Rational.new(1, 2))
  }

  skip.test("Multiply a rational number by 0") {
    Expect.value(Rational.new(1, 2) * Rational.new(0, 1)).toEqual(Rational.new(0, 1))
  }

  skip.test("Divide two positive rational numbers") {
    Expect.value(Rational.new(1, 2) / Rational.new(2, 3)).toEqual(Rational.new(3, 4))
  }

  skip.test("Divide a positive rational number by a negative rational number") {
    Expect.value(Rational.new(1, 2) / Rational.new(-2, 3)).toEqual(Rational.new(-3, 4))
  }

  skip.test("Divide two negative rational numbers") {
    Expect.value(Rational.new(-1, 2) / Rational.new(-2, 3)).toEqual(Rational.new(3, 4))
  }

  skip.test("Divide a rational number by 1") {
    Expect.value(Rational.new(1, 2) / Rational.new(1, 1)).toEqual(Rational.new(1, 2))
  }

  skip.test("Absolute value of a positive rational number") {
    Expect.value(Rational.new(1, 2).abs).toEqual(Rational.new(1, 2))
  }

  skip.test("Absolute value of a positive rational number with negative numerator and denominator") {
    Expect.value(Rational.new(-1, -2).abs).toEqual(Rational.new(1, 2))
  }

  skip.test("Absolute value of a negative rational number") {
    Expect.value(Rational.new(-1, 2).abs).toEqual(Rational.new(1, 2))
  }

  skip.test("Absolute value of a negative rational number with negative denominator") {
    Expect.value(Rational.new(1, -2).abs).toEqual(Rational.new(1, 2))
  }

  skip.test("Absolute value of zero") {
    Expect.value(Rational.new(0, 1).abs).toEqual(Rational.new(0, 1))
  }

  skip.test("Absolute value of a rational number is reduced to lowest terms") {
    Expect.value(Rational.new(2, 4).abs).toEqual(Rational.new(1, 2))
  }

  skip.test("Raise a positive rational number to a positive integer power") {
    Expect.value(Rational.new(1, 2).pow(3)).toEqual(Rational.new(1, 8))
  }

  skip.test("Raise a negative rational number to a positive integer power") {
    Expect.value(Rational.new(-1, 2).pow(3)).toEqual(Rational.new(-1, 8))
  }

  skip.test("Raise a positive rational number to a negative integer power") {
    Expect.value(Rational.new(3, 5).pow(-2)).toEqual(Rational.new(25, 9))
  }

  skip.test("Raise a negative rational number to an even negative integer power") {
    Expect.value(Rational.new(-3, 5).pow(-2)).toEqual(Rational.new(25, 9))
  }

  skip.test("Raise a negative rational number to an odd negative integer power") {
    Expect.value(Rational.new(-3, 5).pow(-3)).toEqual(Rational.new(-125, 27))
  }

  skip.test("Raise zero to an integer power") {
    Expect.value(Rational.new(0, 1).pow(5)).toEqual(Rational.new(0, 1))
  }

  skip.test("Raise one to an integer power") {
    Expect.value(Rational.new(1, 1).pow(4)).toEqual(Rational.new(1, 1))
  }

  skip.test("Raise a positive rational number to the power of zero") {
    Expect.value(Rational.new(1, 2).pow(0)).toEqual(Rational.new(1, 1))
  }

  skip.test("Raise a negative rational number to the power of zero") {
    Expect.value(Rational.new(-1, 2).pow(0)).toEqual(Rational.new(1, 1))
  }

  skip.test("Raise a real number to a positive rational number") {
    var result = Rational.new(4, 3).expreal(8)
    Expect.value((result - 16.0).abs < 1e-6).toBe(true)
  }

  skip.test("Raise a real number to a negative rational number") {
    var result = Rational.new(-1, 2).expreal(9)
    Expect.value((result - 0.3333333333333333).abs < 1e-6).toBe(true)
  }

  skip.test("Raise a real number to a zero rational number") {
    var result = Rational.new(0, 1).expreal(2)
    Expect.value((result - 1.0).abs < 1e-6).toBe(true)
  }

  skip.test("Reduce a positive rational number to lowest terms") {
    Expect.value(Rational.new(2, 4)).toEqual(Rational.new(1, 2))
  }

  skip.test("Reduce places the minus sign on the numerator") {
    Expect.value(Rational.new(3, -4)).toEqual(Rational.new(-3, 4))
  }

  skip.test("Reduce a negative rational number to lowest terms") {
    Expect.value(Rational.new(-4, 6)).toEqual(Rational.new(-2, 3))
  }

  skip.test("Reduce a rational number with a negative denominator to lowest terms") {
    Expect.value(Rational.new(3, -9)).toEqual(Rational.new(-1, 3))
  }

  skip.test("Reduce zero to lowest terms") {
    Expect.value(Rational.new(0, 6)).toEqual(Rational.new(0, 1))
  }

  skip.test("Reduce an integer to lowest terms") {
    Expect.value(Rational.new(-14, 7)).toEqual(Rational.new(-2, 1))
  }

  skip.test("Reduce one to lowest terms") {
    Expect.value(Rational.new(13, 13)).toEqual(Rational.new(1, 1))
  }
}
