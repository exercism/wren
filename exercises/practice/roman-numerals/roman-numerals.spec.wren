import "./roman-numerals" for Number
import "wren-testie/testie" for Testie, Expect

Testie.test("Roman Numerals") { |do, skip|
  do.test("1 is I") {
    Expect.value(Number.toRoman(1)).toEqual("I")
  }

  skip.test("2 is II") {
    Expect.value(Number.toRoman(2)).toEqual("II")
  }

  skip.test("3 is III") {
    Expect.value(Number.toRoman(3)).toEqual("III")
  }

  skip.test("4 is IV") {
    Expect.value(Number.toRoman(4)).toEqual("IV")
  }

  skip.test("5 is V") {
    Expect.value(Number.toRoman(5)).toEqual("V")
  }

  skip.test("6 is VI") {
    Expect.value(Number.toRoman(6)).toEqual("VI")
  }

  skip.test("9 is IX") {
    Expect.value(Number.toRoman(9)).toEqual("IX")
  }

  skip.test("16 is XVI") {
    Expect.value(Number.toRoman(16)).toEqual("XVI")
  }

  skip.test("27 is XXVII") {
    Expect.value(Number.toRoman(27)).toEqual("XXVII")
  }

  skip.test("48 is XLVIII") {
    Expect.value(Number.toRoman(48)).toEqual("XLVIII")
  }

  skip.test("49 is XLIX") {
    Expect.value(Number.toRoman(49)).toEqual("XLIX")
  }

  skip.test("59 is LIX") {
    Expect.value(Number.toRoman(59)).toEqual("LIX")
  }

  skip.test("66 is LXVI") {
    Expect.value(Number.toRoman(66)).toEqual("LXVI")
  }

  skip.test("93 is XCIII") {
    Expect.value(Number.toRoman(93)).toEqual("XCIII")
  }

  skip.test("141 is CXLI") {
    Expect.value(Number.toRoman(141)).toEqual("CXLI")
  }

  skip.test("163 is CLXIII") {
    Expect.value(Number.toRoman(163)).toEqual("CLXIII")
  }

  skip.test("166 is CLXVI") {
    Expect.value(Number.toRoman(166)).toEqual("CLXVI")
  }

  skip.test("402 is CDII") {
    Expect.value(Number.toRoman(402)).toEqual("CDII")
  }

  skip.test("575 is DLXXV") {
    Expect.value(Number.toRoman(575)).toEqual("DLXXV")
  }

  skip.test("666 is DCLXVI") {
    Expect.value(Number.toRoman(666)).toEqual("DCLXVI")
  }

  skip.test("911 is CMXI") {
    Expect.value(Number.toRoman(911)).toEqual("CMXI")
  }

  skip.test("1024 is MXXIV") {
    Expect.value(Number.toRoman(1024)).toEqual("MXXIV")
  }

  skip.test("1666 is MDCLXVI") {
    Expect.value(Number.toRoman(1666)).toEqual("MDCLXVI")
  }

  skip.test("3000 is MMM") {
    Expect.value(Number.toRoman(3000)).toEqual("MMM")
  }

  skip.test("3001 is MMMI") {
    Expect.value(Number.toRoman(3001)).toEqual("MMMI")
  }

  skip.test("3888 is MMMDCCCLXXXVIII") {
    Expect.value(Number.toRoman(3888)).toEqual("MMMDCCCLXXXVIII")
  }

  skip.test("3999 is MMMCMXCIX") {
    Expect.value(Number.toRoman(3999)).toEqual("MMMCMXCIX")
  }
}
