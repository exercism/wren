import "./reverse-string" for StringUtil
import "wren-testie/testie" for Testie, Expect

Testie.test("StringUtil") { |do, skip|
  do.test("an empty string") {
    Expect.value(StringUtil.reverse("")).toEqual("")
  }

  skip.test("a word") {
    Expect.value(StringUtil.reverse("robot")).toEqual("tobor")
  }

  skip.test("a capitalized word") {
    Expect.value(StringUtil.reverse("Ramen")).toEqual("nemaR")
  }

  skip.test("a sentence with punctuation") {
    Expect.value(StringUtil.reverse("I'm hungry!")).toEqual("!yrgnuh m'I")
  }

  skip.test("a palindrome") {
    Expect.value(StringUtil.reverse("racecar")).toEqual("racecar")
  }

  skip.test("an even-sized word") {
    Expect.value(StringUtil.reverse("drawer")).toEqual("reward")
  }
}
