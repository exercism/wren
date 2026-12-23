import "./resistor-color-trio" for ResistorColorTrio
import "wren-testie/testie" for Testie, Expect

Testie.test("Resistor Color Trio") { |do, skip|
  do.test("Orange and orange and black") {
    Expect.value(ResistorColorTrio.new(["orange", "orange", "black"]).label).toEqual("Resistor value: 33 ohms")
  }

  skip.test("Blue and grey and brown") {
    Expect.value(ResistorColorTrio.new(["blue", "grey", "brown"]).label).toEqual("Resistor value: 680 ohms")
  }

  skip.test("Red and black and red") {
    Expect.value(ResistorColorTrio.new(["red", "black", "red"]).label).toEqual("Resistor value: 2 kiloohms")
  }

  skip.test("Green and brown and orange") {
    Expect.value(ResistorColorTrio.new(["green", "brown", "orange"]).label).toEqual("Resistor value: 51 kiloohms")
  }

  skip.test("Yellow and violet and yellow") {
    Expect.value(ResistorColorTrio.new(["yellow", "violet", "yellow"]).label).toEqual("Resistor value: 470 kiloohms")
  }

  skip.test("Blue and violet and blue") {
    Expect.value(ResistorColorTrio.new(["blue", "violet", "blue"]).label).toEqual("Resistor value: 67 megaohms")
  }

  skip.test("Minimum possible value") {
    Expect.value(ResistorColorTrio.new(["black", "black", "black"]).label).toEqual("Resistor value: 0 ohms")
  }

  skip.test("Maximum possible value") {
    Expect.value(ResistorColorTrio.new(["white", "white", "white"]).label).toEqual("Resistor value: 99 gigaohms")
  }

  skip.test("First two colors make an invalid octal number") {
    Expect.value(ResistorColorTrio.new(["black", "grey", "black"]).label).toEqual("Resistor value: 8 ohms")
  }

  skip.test("Ignore extra colors") {
    Expect.value(ResistorColorTrio.new(["blue", "green", "yellow", "orange"]).label).toEqual("Resistor value: 650 kiloohms")
  }

  skip.test("Invalid color") {
    Expect.that {
      ResistorColorTrio.new(["yellow", "purple", "black"]).label
    }.abortsWith("invalid color")
  }
}
