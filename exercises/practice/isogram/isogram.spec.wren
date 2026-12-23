import "./isogram" for Isogram
import "wren-testie/testie" for Testie, Expect

Testie.test("Isogram") { |do, skip|
  do.test("empty string") {
    Expect.value(Isogram.isIsogram("")).toEqual(true)
  }

  skip.test("isogram with only lower case characters") {
    Expect.value(Isogram.isIsogram("isogram")).toEqual(true)
  }

  skip.test("word with one duplicated character") {
    Expect.value(Isogram.isIsogram("eleven")).toEqual(false)
  }

  skip.test("word with one duplicated character from the end of the alphabet") {
    Expect.value(Isogram.isIsogram("zzyzx")).toEqual(false)
  }

  skip.test("longest reported english isogram") {
    Expect.value(Isogram.isIsogram("subdermatoglyphic")).toEqual(true)
  }

  skip.test("word with duplicated character in mixed case") {
    Expect.value(Isogram.isIsogram("Alphabet")).toEqual(false)
  }

  skip.test("word with duplicated character in mixed case, lowercase first") {
    Expect.value(Isogram.isIsogram("alphAbet")).toEqual(false)
  }

  skip.test("hypothetical isogrammic word with hyphen") {
    Expect.value(Isogram.isIsogram("thumbscrew-japingly")).toEqual(true)
  }

  skip.test("hypothetical word with duplicated character following hyphen") {
    Expect.value(Isogram.isIsogram("thumbscrew-jappingly")).toEqual(false)
  }

  skip.test("isogram with duplicated hyphen") {
    Expect.value(Isogram.isIsogram("six-year-old")).toEqual(true)
  }

  skip.test("made-up name that is an isogram") {
    Expect.value(Isogram.isIsogram("Emily Jung Schwartzkopf")).toEqual(true)
  }

  skip.test("duplicated character in the middle") {
    Expect.value(Isogram.isIsogram("accentor")).toEqual(false)
  }

  skip.test("same first and last characters") {
    Expect.value(Isogram.isIsogram("angola")).toEqual(false)
  }

  skip.test("word with duplicated character and with two hyphens") {
    Expect.value(Isogram.isIsogram("up-to-date")).toEqual(false)
  }
}
