class Math {
  static approxEqual(actual, expected) {
    var epsilon = 1e-6
    return (actual - expected).abs < epsilon
  }
}

import "./complex-numbers" for ComplexNumber
import "wren-testie/testie" for Testie, Expect

Testie.test("Complex Numbers") { |do, skip|
  do.test("Real part of a purely real number") {
    Expect.value(ComplexNumber.new(1, 0).real).toEqual(1)
  }

  skip.test("Real part of a purely imaginary number") {
    Expect.value(ComplexNumber.new(0, 1).real).toEqual(0)
  }

  skip.test("Real part of a number with real and imaginary part") {
    Expect.value(ComplexNumber.new(1, 2).real).toEqual(1)
  }

  skip.test("Imaginary part of a purely real number") {
    Expect.value(ComplexNumber.new(1, 0).imag).toEqual(0)
  }

  skip.test("Imaginary part of a purely imaginary number") {
    Expect.value(ComplexNumber.new(0, 1).imag).toEqual(1)
  }

  skip.test("Imaginary part of a number with real and imaginary part") {
    Expect.value(ComplexNumber.new(1, 2).imag).toEqual(2)
  }

  skip.test("Imaginary unit") {
    Expect.value(ComplexNumber.new(0, 1) * ComplexNumber.new(0, 1)).toEqual(ComplexNumber.new(-1, 0))
  }

  skip.test("Add purely real numbers") {
    Expect.value(ComplexNumber.new(1, 0) + ComplexNumber.new(2, 0)).toEqual(ComplexNumber.new(3, 0))
  }

  skip.test("Add purely imaginary numbers") {
    Expect.value(ComplexNumber.new(0, 1) + ComplexNumber.new(0, 2)).toEqual(ComplexNumber.new(0, 3))
  }

  skip.test("Add numbers with real and imaginary part") {
    Expect.value(ComplexNumber.new(1, 2) + ComplexNumber.new(3, 4)).toEqual(ComplexNumber.new(4, 6))
  }

  skip.test("Subtract purely real numbers") {
    Expect.value(ComplexNumber.new(1, 0) - ComplexNumber.new(2, 0)).toEqual(ComplexNumber.new(-1, 0))
  }

  skip.test("Subtract purely imaginary numbers") {
    Expect.value(ComplexNumber.new(0, 1) - ComplexNumber.new(0, 2)).toEqual(ComplexNumber.new(0, -1))
  }

  skip.test("Subtract numbers with real and imaginary part") {
    Expect.value(ComplexNumber.new(1, 2) - ComplexNumber.new(3, 4)).toEqual(ComplexNumber.new(-2, -2))
  }

  skip.test("Multiply purely real numbers") {
    Expect.value(ComplexNumber.new(1, 0) * ComplexNumber.new(2, 0)).toEqual(ComplexNumber.new(2, 0))
  }

  skip.test("Multiply purely imaginary numbers") {
    Expect.value(ComplexNumber.new(0, 1) * ComplexNumber.new(0, 2)).toEqual(ComplexNumber.new(-2, 0))
  }

  skip.test("Multiply numbers with real and imaginary part") {
    Expect.value(ComplexNumber.new(1, 2) * ComplexNumber.new(3, 4)).toEqual(ComplexNumber.new(-5, 10))
  }

  skip.test("Divide purely real numbers") {
    Expect.value(ComplexNumber.new(1, 0) / ComplexNumber.new(2, 0)).toEqual(ComplexNumber.new(0.5, 0))
  }

  skip.test("Divide purely imaginary numbers") {
    Expect.value(ComplexNumber.new(0, 1) / ComplexNumber.new(0, 2)).toEqual(ComplexNumber.new(0.5, 0))
  }

  skip.test("Divide numbers with real and imaginary part") {
    Expect.value(ComplexNumber.new(1, 2) / ComplexNumber.new(3, 4)).toEqual(ComplexNumber.new(0.44, 0.08))
  }

  skip.test("Absolute value of a positive purely real number") {
    Expect.value(ComplexNumber.new(5, 0).abs).toEqual(5)
  }

  skip.test("Absolute value of a negative purely real number") {
    Expect.value(ComplexNumber.new(-5, 0).abs).toEqual(5)
  }

  skip.test("Absolute value of a purely imaginary number with positive imaginary part") {
    Expect.value(ComplexNumber.new(0, 5).abs).toEqual(5)
  }

  skip.test("Absolute value of a purely imaginary number with negative imaginary part") {
    Expect.value(ComplexNumber.new(0, -5).abs).toEqual(5)
  }

  skip.test("Absolute value of a number with real and imaginary part") {
    Expect.value(ComplexNumber.new(3, 4).abs).toEqual(5)
  }

  skip.test("Conjugate a purely real number") {
    Expect.value(ComplexNumber.new(5, 0).conj).toEqual(ComplexNumber.new(5, 0))
  }

  skip.test("Conjugate a purely imaginary number") {
    Expect.value(ComplexNumber.new(0, 5).conj).toEqual(ComplexNumber.new(0, -5))
  }

  skip.test("Conjugate a number with real and imaginary part") {
    Expect.value(ComplexNumber.new(1, 1).conj).toEqual(ComplexNumber.new(1, -1))
  }

  skip.test("Euler's identity/formula") {
    var c = ComplexNumber.new(0, Num.pi).exp
    Expect.value(Math.approxEqual(c.real, -1)).toBe(true)
    Expect.value(Math.approxEqual(c.imag, 0)).toBe(true)
  }

  skip.test("Exponential of 0") {
    var c = ComplexNumber.new(0, 0).exp
    Expect.value(Math.approxEqual(c.real, 1)).toBe(true)
    Expect.value(Math.approxEqual(c.imag, 0)).toBe(true)
  }

  skip.test("Exponential of a purely real number") {
    var c = ComplexNumber.new(1, 0).exp
    Expect.value(Math.approxEqual(c.real, 1.exp)).toBe(true)
    Expect.value(Math.approxEqual(c.imag, 0)).toBe(true)
  }

  skip.test("Exponential of a number with real and imaginary part") {
    var c = ComplexNumber.new(2.log, Num.pi).exp
    Expect.value(Math.approxEqual(c.real, -2)).toBe(true)
    Expect.value(Math.approxEqual(c.imag, 0)).toBe(true)
  }

  skip.test("Exponential resulting in a number with real and imaginary part") {
    var c = ComplexNumber.new(2.log / 2, Num.pi / 4).exp
    Expect.value(Math.approxEqual(c.real, 1)).toBe(true)
    Expect.value(Math.approxEqual(c.imag, 1)).toBe(true)
  }

  skip.test("Add real number to complex number") {
    Expect.value(ComplexNumber.new(1, 2) + 5).toEqual(ComplexNumber.new(6, 2))
  }

  skip.test("Subtract real number from complex number") {
    Expect.value(ComplexNumber.new(5, 7) - 4).toEqual(ComplexNumber.new(1, 7))
  }

  skip.test("Multiply complex number by real number") {
    Expect.value(ComplexNumber.new(2, 5) * 5).toEqual(ComplexNumber.new(10, 25))
  }

  skip.test("Divide complex number by real number") {
    Expect.value(ComplexNumber.new(10, 100) / 10).toEqual(ComplexNumber.new(1, 10))
  }
}
