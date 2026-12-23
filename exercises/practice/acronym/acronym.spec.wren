import "./acronym" for Acronym
import "wren-testie/testie" for Testie, Expect

Testie.test("Acronym") { |do, skip|
  do.test("basic") {
    Expect.value(Acronym.parse("Portable Network Graphics")).toEqual("PNG")
  }

  skip.test("lowercase words") {
    Expect.value(Acronym.parse("Ruby on Rails")).toEqual("ROR")
  }

  skip.test("punctuation") {
    Expect.value(Acronym.parse("First In, First Out")).toEqual("FIFO")
  }

  skip.test("all caps word") {
    Expect.value(Acronym.parse("GNU Image Manipulation Program")).toEqual("GIMP")
  }

  skip.test("punctuation without whitespace") {
    Expect.value(Acronym.parse("Complementary metal-oxide semiconductor")).toEqual("CMOS")
  }

  skip.test("very long abbreviation") {
    Expect.value(Acronym.parse("Rolling On The Floor Laughing So Hard That My Dogs Came Over And Licked Me")).toEqual("ROTFLSHTMDCOALM")
  }

  skip.test("consecutive delimiters") {
    Expect.value(Acronym.parse("Something - I made up from thin air")).toEqual("SIMUFTA")
  }

  skip.test("apostrophes") {
    Expect.value(Acronym.parse("Halley's Comet")).toEqual("HC")
  }

  skip.test("underscore emphasis") {
    Expect.value(Acronym.parse("The Road _Not_ Taken")).toEqual("TRNT")
  }
}
