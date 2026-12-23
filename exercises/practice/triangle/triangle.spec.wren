import "./triangle" for Triangle
import "wren-testie/testie" for Testie, Expect

Testie.test("Triangle") { |do, skip|
  do.test("equilateral triangle -> all sides are equal") {
    Expect.value(Triangle.new(2, 2, 2).isEquilateral).toEqual(true)
  }

  skip.test("equilateral triangle -> any side is unequal") {
    Expect.value(Triangle.new(2, 3, 2).isEquilateral).toEqual(false)
  }

  skip.test("equilateral triangle -> no sides are equal") {
    Expect.value(Triangle.new(5, 4, 6).isEquilateral).toEqual(false)
  }

  skip.test("equilateral triangle -> all zero sides is not a triangle") {
    Expect.value(Triangle.new(0, 0, 0).isEquilateral).toEqual(false)
  }

  skip.test("equilateral triangle -> sides may be floats") {
    Expect.value(Triangle.new(0.5, 0.5, 0.5).isEquilateral).toEqual(true)
  }

  skip.test("isosceles triangle -> last two sides are equal") {
    Expect.value(Triangle.new(3, 4, 4).isIsosceles).toEqual(true)
  }

  skip.test("isosceles triangle -> first two sides are equal") {
    Expect.value(Triangle.new(4, 4, 3).isIsosceles).toEqual(true)
  }

  skip.test("isosceles triangle -> first and last sides are equal") {
    Expect.value(Triangle.new(4, 3, 4).isIsosceles).toEqual(true)
  }

  skip.test("isosceles triangle -> equilateral triangles are also isosceles") {
    Expect.value(Triangle.new(4, 4, 4).isIsosceles).toEqual(true)
  }

  skip.test("isosceles triangle -> no sides are equal") {
    Expect.value(Triangle.new(2, 3, 4).isIsosceles).toEqual(false)
  }

  skip.test("isosceles triangle -> first triangle inequality violation") {
    Expect.value(Triangle.new(1, 1, 3).isIsosceles).toEqual(false)
  }

  skip.test("isosceles triangle -> second triangle inequality violation") {
    Expect.value(Triangle.new(1, 3, 1).isIsosceles).toEqual(false)
  }

  skip.test("isosceles triangle -> third triangle inequality violation") {
    Expect.value(Triangle.new(3, 1, 1).isIsosceles).toEqual(false)
  }

  skip.test("isosceles triangle -> sides may be floats") {
    Expect.value(Triangle.new(0.5, 0.4, 0.5).isIsosceles).toEqual(true)
  }

  skip.test("scalene triangle -> no sides are equal") {
    Expect.value(Triangle.new(5, 4, 6).isScalene).toEqual(true)
  }

  skip.test("scalene triangle -> all sides are equal") {
    Expect.value(Triangle.new(4, 4, 4).isScalene).toEqual(false)
  }

  skip.test("scalene triangle -> first and second sides are equal") {
    Expect.value(Triangle.new(4, 4, 3).isScalene).toEqual(false)
  }

  skip.test("scalene triangle -> first and third sides are equal") {
    Expect.value(Triangle.new(3, 4, 3).isScalene).toEqual(false)
  }

  skip.test("scalene triangle -> second and third sides are equal") {
    Expect.value(Triangle.new(4, 3, 3).isScalene).toEqual(false)
  }

  skip.test("scalene triangle -> may not violate triangle inequality") {
    Expect.value(Triangle.new(7, 3, 2).isScalene).toEqual(false)
  }

  skip.test("scalene triangle -> sides may be floats") {
    Expect.value(Triangle.new(0.5, 0.4, 0.6).isScalene).toEqual(true)
  }
}
