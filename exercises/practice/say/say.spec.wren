import "./say" for Say
import "wren-testie/testie" for Testie, Expect

Testie.test("Say") { |do, skip|
  do.test("zero") {
    Expect.value(Say.say(0)).toEqual("zero")
  }

  skip.test("one") {
    Expect.value(Say.say(1)).toEqual("one")
  }

  skip.test("fourteen") {
    Expect.value(Say.say(14)).toEqual("fourteen")
  }

  skip.test("twenty") {
    Expect.value(Say.say(20)).toEqual("twenty")
  }

  skip.test("twenty-two") {
    Expect.value(Say.say(22)).toEqual("twenty-two")
  }

  skip.test("thirty") {
    Expect.value(Say.say(30)).toEqual("thirty")
  }

  skip.test("ninety-nine") {
    Expect.value(Say.say(99)).toEqual("ninety-nine")
  }

  skip.test("one hundred") {
    Expect.value(Say.say(100)).toEqual("one hundred")
  }

  skip.test("one hundred twenty-three") {
    Expect.value(Say.say(123)).toEqual("one hundred twenty-three")
  }

  skip.test("two hundred") {
    Expect.value(Say.say(200)).toEqual("two hundred")
  }

  skip.test("nine hundred ninety-nine") {
    Expect.value(Say.say(999)).toEqual("nine hundred ninety-nine")
  }

  skip.test("one thousand") {
    Expect.value(Say.say(1000)).toEqual("one thousand")
  }

  skip.test("one thousand two hundred thirty-four") {
    Expect.value(Say.say(1234)).toEqual("one thousand two hundred thirty-four")
  }

  skip.test("one million") {
    Expect.value(Say.say(1000000)).toEqual("one million")
  }

  skip.test("one million two thousand three hundred forty-five") {
    Expect.value(Say.say(1002345)).toEqual("one million two thousand three hundred forty-five")
  }

  skip.test("one billion") {
    Expect.value(Say.say(1000000000)).toEqual("one billion")
  }

  skip.test("a big number") {
    Expect.value(Say.say(987654321123)).toEqual("nine hundred eighty-seven billion six hundred fifty-four million three hundred twenty-one thousand one hundred twenty-three")
  }

  skip.test("numbers below zero are out of range") {
    Expect.that {
      Say.say(-1)
    }.abortsWith("input out of range")
  }

  skip.test("numbers above 999,999,999,999 are out of range") {
    Expect.that {
      Say.say(1000000000000)
    }.abortsWith("input out of range")
  }
}
