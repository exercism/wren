import "./leap" for Year
import "wren-testie/testie" for Testie, Expect

Testie.test("Leap year") { |do, skip|
  do.test("year not divisible by 4 is not a leap year") {
    Expect.value(Year.isLeap(2015)).toEqual(false)
  }

  skip.test("year divisible by 2, not divisible by 4 is not a leap year") {
    Expect.value(Year.isLeap(1970)).toEqual(false)
  }

  skip.test("year divisible by 4, not divisible by 100 is a leap year") {
    Expect.value(Year.isLeap(1996)).toEqual(true)
  }

  skip.test("year divisible by 4 and 5 is still a leap year") {
    Expect.value(Year.isLeap(1960)).toEqual(true)
  }

  skip.test("year divisible by 100, not divisible by 400 is not a leap year") {
    Expect.value(Year.isLeap(2100)).toEqual(false)
  }

  skip.test("year divisible by 100 but not by 3 is still not a leap year") {
    Expect.value(Year.isLeap(1900)).toEqual(false)
  }

  skip.test("year divisible by 400 is a leap year") {
    Expect.value(Year.isLeap(2000)).toEqual(true)
  }

  skip.test("year divisible by 400 but not by 125 is still a leap year") {
    Expect.value(Year.isLeap(2400)).toEqual(true)
  }

  skip.test("year divisible by 200, not divisible by 400 is not a leap year") {
    Expect.value(Year.isLeap(1800)).toEqual(false)
  }
}
