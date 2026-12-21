import "./isbn-verifier" for ISBN
import "wren-testie/testie" for Testie, Expect

Testie.test("ISBN Verifier") { |do, skip|
  do.test("valid ISBN") {
    Expect.value(ISBN.new("3-598-21508-8").isValid).toEqual(true)
  }

  skip.test("invalid ISBN check digit") {
    Expect.value(ISBN.new("3-598-21508-9").isValid).toEqual(false)
  }

  skip.test("valid ISBN with a check digit of 10") {
    Expect.value(ISBN.new("3-598-21507-X").isValid).toEqual(true)
  }

  skip.test("check digit is a character other than X") {
    Expect.value(ISBN.new("3-598-21507-A").isValid).toEqual(false)
  }

  skip.test("invalid check digit in ISBN is not treated as zero") {
    Expect.value(ISBN.new("4-598-21507-B").isValid).toEqual(false)
  }

  skip.test("invalid character in ISBN is not treated as zero") {
    Expect.value(ISBN.new("3-598-P1581-X").isValid).toEqual(false)
  }

  skip.test("X is only valid as a check digit") {
    Expect.value(ISBN.new("3-598-2X507-9").isValid).toEqual(false)
  }

  skip.test("only one check digit is allowed") {
    Expect.value(ISBN.new("3-598-21508-96").isValid).toEqual(false)
  }

  skip.test("X is not substituted by the value 10") {
    Expect.value(ISBN.new("3-598-2X507-5").isValid).toEqual(false)
  }

  skip.test("valid ISBN without separating dashes") {
    Expect.value(ISBN.new("3598215088").isValid).toEqual(true)
  }

  skip.test("ISBN without separating dashes and X as check digit") {
    Expect.value(ISBN.new("359821507X").isValid).toEqual(true)
  }

  skip.test("ISBN without check digit and dashes") {
    Expect.value(ISBN.new("359821507").isValid).toEqual(false)
  }

  skip.test("too long ISBN and no dashes") {
    Expect.value(ISBN.new("3598215078X").isValid).toEqual(false)
  }

  skip.test("too short ISBN") {
    Expect.value(ISBN.new("00").isValid).toEqual(false)
  }

  skip.test("ISBN without check digit") {
    Expect.value(ISBN.new("3-598-21507").isValid).toEqual(false)
  }

  skip.test("check digit of X should not be used for 0") {
    Expect.value(ISBN.new("3-598-21515-X").isValid).toEqual(false)
  }

  skip.test("empty ISBN") {
    Expect.value(ISBN.new("").isValid).toEqual(false)
  }

  skip.test("input is 9 characters") {
    Expect.value(ISBN.new("134456729").isValid).toEqual(false)
  }

  skip.test("invalid characters are not ignored after checking length") {
    Expect.value(ISBN.new("3132P34035").isValid).toEqual(false)
  }

  skip.test("invalid characters are not ignored before checking length") {
    Expect.value(ISBN.new("3598P215088").isValid).toEqual(false)
  }

  skip.test("input is too long but contains a valid ISBN") {
    Expect.value(ISBN.new("98245726788").isValid).toEqual(false)
  }
}
