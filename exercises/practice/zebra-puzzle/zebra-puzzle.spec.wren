import "./zebra-puzzle" for ZebraPuzzle
import "wren-testie/testie" for Testie, Expect

Testie.test("ZebraPuzzle") { |do, skip|
  do.test("resident who drinks water") {
    Expect.value(ZebraPuzzle.new().drinksWater).toEqual("Norwegian")
  }

  skip.test("resident who owns zebra") {
    Expect.value(ZebraPuzzle.new().ownsZebra).toEqual("Japanese")
  }
}
