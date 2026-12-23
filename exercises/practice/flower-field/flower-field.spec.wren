import "./flower-field" for FlowerField
import "wren-testie/testie" for Testie, Expect

Testie.test("FlowerField") { |do, skip|
  do.test("no rows") {
    var input = []
    var expected = []
    Expect.value(FlowerField.annotate(input)).toEqual(expected)
  }

  skip.test("no columns") {
    var input = [
      "",
    ]
    var expected = [
      "",
    ]
    Expect.value(FlowerField.annotate(input)).toEqual(expected)
  }

  skip.test("no flowers") {
    var input = [
      "   ",
      "   ",
      "   ",
    ]
    var expected = [
      "   ",
      "   ",
      "   ",
    ]
    Expect.value(FlowerField.annotate(input)).toEqual(expected)
  }

  skip.test("garden full of flowers") {
    var input = [
      "***",
      "***",
      "***",
    ]
    var expected = [
      "***",
      "***",
      "***",
    ]
    Expect.value(FlowerField.annotate(input)).toEqual(expected)
  }

  skip.test("flower surrounded by spaces") {
    var input = [
      "   ",
      " * ",
      "   ",
    ]
    var expected = [
      "111",
      "1*1",
      "111",
    ]
    Expect.value(FlowerField.annotate(input)).toEqual(expected)
  }

  skip.test("space surrounded by flowers") {
    var input = [
      "***",
      "* *",
      "***",
    ]
    var expected = [
      "***",
      "*8*",
      "***",
    ]
    Expect.value(FlowerField.annotate(input)).toEqual(expected)
  }

  skip.test("horizontal line") {
    var input = [
      " * * ",
    ]
    var expected = [
      "1*2*1",
    ]
    Expect.value(FlowerField.annotate(input)).toEqual(expected)
  }

  skip.test("horizontal line, flowers at edges") {
    var input = [
      "*   *",
    ]
    var expected = [
      "*1 1*",
    ]
    Expect.value(FlowerField.annotate(input)).toEqual(expected)
  }

  skip.test("vertical line") {
    var input = [
      " ",
      "*",
      " ",
      "*",
      " ",
    ]
    var expected = [
      "1",
      "*",
      "2",
      "*",
      "1",
    ]
    Expect.value(FlowerField.annotate(input)).toEqual(expected)
  }

  skip.test("vertical line, flowers at edges") {
    var input = [
      "*",
      " ",
      " ",
      " ",
      "*",
    ]
    var expected = [
      "*",
      "1",
      " ",
      "1",
      "*",
    ]
    Expect.value(FlowerField.annotate(input)).toEqual(expected)
  }

  skip.test("cross") {
    var input = [
      "  *  ",
      "  *  ",
      "*****",
      "  *  ",
      "  *  ",
    ]
    var expected = [
      " 2*2 ",
      "25*52",
      "*****",
      "25*52",
      " 2*2 ",
    ]
    Expect.value(FlowerField.annotate(input)).toEqual(expected)
  }

  skip.test("large garden") {
    var input = [
      " *  * ",
      "  *   ",
      "    * ",
      "   * *",
      " *  * ",
      "      ",
    ]
    var expected = [
      "1*22*1",
      "12*322",
      " 123*2",
      "112*4*",
      "1*22*2",
      "111111",
    ]
    Expect.value(FlowerField.annotate(input)).toEqual(expected)
  }

  skip.test("multiple adjacent flowers") {
    var input = [
      " ** ",
    ]
    var expected = [
      "1**1",
    ]
    Expect.value(FlowerField.annotate(input)).toEqual(expected)
  }
}
