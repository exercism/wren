import "./eliuds-eggs" for EliudsEggs
import "wren-testie/testie" for Testie, Expect

Testie.test("EliudsEggs") { |do, skip|
  do.test("0 eggs") {
    Expect.value(EliudsEggs.eggCount(0)).toEqual(0)
  }

  skip.test("1 egg") {
    Expect.value(EliudsEggs.eggCount(16)).toEqual(1)
  }

  skip.test("4 eggs") {
    Expect.value(EliudsEggs.eggCount(89)).toEqual(4)
  }

  skip.test("13 eggs") {
    Expect.value(EliudsEggs.eggCount(2000000000)).toEqual(13)
  }
}
