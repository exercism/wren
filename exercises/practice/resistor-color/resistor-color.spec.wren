import "./resistor-color" for Resistor, COLORS
import "wren-testie/testie" for Testie, Expect

Testie.test("Resistor Color") { |do, skip|
  do.test("Black") {
    Expect.value(Resistor.colorCode("black")).toEqual(0)
  }

  skip.test("White") {
    Expect.value(Resistor.colorCode("white")).toEqual(9)
  }

  skip.test("Orange") {
    Expect.value(Resistor.colorCode("orange")).toEqual(3)
  }

  skip.test("Colors") {
    Expect.value(COLORS).toEqual(["black", "brown", "red", "orange", "yellow", "green", "blue", "violet", "grey", "white"])
  }
}
