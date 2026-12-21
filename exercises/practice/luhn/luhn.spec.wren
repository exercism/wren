import "./luhn" for Luhn
import "wren-testie/testie" for Testie, Expect

Testie.test("Luhn") { |do, skip|
  do.test("single digit strings can not be valid") {
    Expect.value(Luhn.valid("1")).toEqual(false)
  }

  skip.test("a single zero is invalid") {
    Expect.value(Luhn.valid("0")).toEqual(false)
  }

  skip.test("a simple valid SIN that remains valid if reversed") {
    Expect.value(Luhn.valid("059")).toEqual(true)
  }

  skip.test("a simple valid SIN that becomes invalid if reversed") {
    Expect.value(Luhn.valid("59")).toEqual(true)
  }

  skip.test("a valid Canadian SIN") {
    Expect.value(Luhn.valid("055 444 285")).toEqual(true)
  }

  skip.test("invalid Canadian SIN") {
    Expect.value(Luhn.valid("055 444 286")).toEqual(false)
  }

  skip.test("invalid credit card") {
    Expect.value(Luhn.valid("8273 1232 7352 0569")).toEqual(false)
  }

  skip.test("invalid long number with an even remainder") {
    Expect.value(Luhn.valid("1 2345 6789 1234 5678 9012")).toEqual(false)
  }

  skip.test("invalid long number with a remainder divisible by 5") {
    Expect.value(Luhn.valid("1 2345 6789 1234 5678 9013")).toEqual(false)
  }

  skip.test("valid number with an even number of digits") {
    Expect.value(Luhn.valid("095 245 88")).toEqual(true)
  }

  skip.test("valid number with an odd number of spaces") {
    Expect.value(Luhn.valid("234 567 891 234")).toEqual(true)
  }

  skip.test("valid strings with a non-digit added at the end become invalid") {
    Expect.value(Luhn.valid("059a")).toEqual(false)
  }

  skip.test("valid strings with punctuation included become invalid") {
    Expect.value(Luhn.valid("055-444-285")).toEqual(false)
  }

  skip.test("valid strings with symbols included become invalid") {
    Expect.value(Luhn.valid("055# 444$ 285")).toEqual(false)
  }

  skip.test("single zero with space is invalid") {
    Expect.value(Luhn.valid(" 0")).toEqual(false)
  }

  skip.test("more than a single zero is valid") {
    Expect.value(Luhn.valid("0000 0")).toEqual(true)
  }

  skip.test("input digit 9 is correctly converted to output digit 9") {
    Expect.value(Luhn.valid("091")).toEqual(true)
  }

  skip.test("very long input is valid") {
    Expect.value(Luhn.valid("9999999999 9999999999 9999999999 9999999999")).toEqual(true)
  }

  skip.test("valid luhn with an odd number of digits and non zero first digit") {
    Expect.value(Luhn.valid("109")).toEqual(true)
  }

  skip.test("using ascii value for non-doubled non-digit isn't allowed") {
    Expect.value(Luhn.valid("055b 444 285")).toEqual(false)
  }

  skip.test("using ascii value for doubled non-digit isn't allowed") {
    Expect.value(Luhn.valid(":9")).toEqual(false)
  }

  skip.test("non-numeric, non-space char in the middle with a sum that's divisible by 10 isn't allowed") {
    Expect.value(Luhn.valid("59\%59")).toEqual(false)
  }
}
