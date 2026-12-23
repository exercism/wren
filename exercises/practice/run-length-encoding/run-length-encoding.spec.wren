import "./run-length-encoding" for RLE
import "wren-testie/testie" for Testie, Expect

Testie.test("Run-Length Encoding") { |do, skip|
  do.test("encode empty string") {
    Expect.value(RLE.encode("")).toEqual("")
  }

  skip.test("encode single characters only are encoded without count") {
    Expect.value(RLE.encode("XYZ")).toEqual("XYZ")
  }

  skip.test("encode string with no single characters") {
    Expect.value(RLE.encode("AABBBCCCC")).toEqual("2A3B4C")
  }

  skip.test("encode single characters mixed with repeated characters") {
    Expect.value(RLE.encode("WWWWWWWWWWWWBWWWWWWWWWWWWBBBWWWWWWWWWWWWWWWWWWWWWWWWB")).toEqual("12WB12W3B24WB")
  }

  skip.test("encode multiple whitespace mixed in string") {
    Expect.value(RLE.encode("  hsqq qww  ")).toEqual("2 hs2q q2w2 ")
  }

  skip.test("encode lowercase characters") {
    Expect.value(RLE.encode("aabbbcccc")).toEqual("2a3b4c")
  }

  skip.test("decode empty string") {
    Expect.value(RLE.decode("")).toEqual("")
  }

  skip.test("decode single characters only") {
    Expect.value(RLE.decode("XYZ")).toEqual("XYZ")
  }

  skip.test("decode string with no single characters") {
    Expect.value(RLE.decode("2A3B4C")).toEqual("AABBBCCCC")
  }

  skip.test("decode single characters with repeated characters") {
    Expect.value(RLE.decode("12WB12W3B24WB")).toEqual("WWWWWWWWWWWWBWWWWWWWWWWWWBBBWWWWWWWWWWWWWWWWWWWWWWWWB")
  }

  skip.test("decode multiple whitespace mixed in string") {
    Expect.value(RLE.decode("2 hs2q q2w2 ")).toEqual("  hsqq qww  ")
  }

  skip.test("decode lowercase string") {
    Expect.value(RLE.decode("2a3b4c")).toEqual("aabbbcccc")
  }

  skip.test("encode followed by decode gives original string") {
    Expect.value(RLE.decode(RLE.encode("zzz ZZ  zZ"))).toEqual("zzz ZZ  zZ")
  }
}
