import "./minesweeper" for Minesweeper
import "wren-testie/testie" for Testie, Expect

Testie.test("Minesweeper") { |do, skip|
  do.test("no rows") {
    var minefield = []
    var expected = []
    Expect.value(Minesweeper.annotate(minefield)).toEqual(expected)
  }

  skip.test("no columns") {
    var minefield = [
      "",
    ]
    var expected = [
      "",
    ]
    Expect.value(Minesweeper.annotate(minefield)).toEqual(expected)
  }

  skip.test("no mines") {
    var minefield = [
      "   ",
      "   ",
      "   ",
    ]
    var expected = [
      "   ",
      "   ",
      "   ",
    ]
    Expect.value(Minesweeper.annotate(minefield)).toEqual(expected)
  }

  skip.test("minefield with only mines") {
    var minefield = [
      "***",
      "***",
      "***",
    ]
    var expected = [
      "***",
      "***",
      "***",
    ]
    Expect.value(Minesweeper.annotate(minefield)).toEqual(expected)
  }

  skip.test("mine surrounded by spaces") {
    var minefield = [
      "   ",
      " * ",
      "   ",
    ]
    var expected = [
      "111",
      "1*1",
      "111",
    ]
    Expect.value(Minesweeper.annotate(minefield)).toEqual(expected)
  }

  skip.test("space surrounded by mines") {
    var minefield = [
      "***",
      "* *",
      "***",
    ]
    var expected = [
      "***",
      "*8*",
      "***",
    ]
    Expect.value(Minesweeper.annotate(minefield)).toEqual(expected)
  }

  skip.test("horizontal line") {
    var minefield = [
      " * * ",
    ]
    var expected = [
      "1*2*1",
    ]
    Expect.value(Minesweeper.annotate(minefield)).toEqual(expected)
  }

  skip.test("horizontal line, mines at edges") {
    var minefield = [
      "*   *",
    ]
    var expected = [
      "*1 1*",
    ]
    Expect.value(Minesweeper.annotate(minefield)).toEqual(expected)
  }

  skip.test("vertical line") {
    var minefield = [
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
    Expect.value(Minesweeper.annotate(minefield)).toEqual(expected)
  }

  skip.test("vertical line, mines at edges") {
    var minefield = [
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
    Expect.value(Minesweeper.annotate(minefield)).toEqual(expected)
  }

  skip.test("cross") {
    var minefield = [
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
    Expect.value(Minesweeper.annotate(minefield)).toEqual(expected)
  }

  skip.test("large minefield") {
    var minefield = [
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
    Expect.value(Minesweeper.annotate(minefield)).toEqual(expected)
  }
}
