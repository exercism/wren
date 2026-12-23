import "./secret-handshake" for SecretHandshake
import "wren-testie/testie" for Testie, Expect

Testie.test("SecretHandshake") { |do, skip|
  do.test("wink for 1") {
    Expect.value(SecretHandshake.commands(1)).toEqual(["wink"])
  }

  skip.test("double blink for 10") {
    Expect.value(SecretHandshake.commands(2)).toEqual(["double blink"])
  }

  skip.test("close your eyes for 100") {
    Expect.value(SecretHandshake.commands(4)).toEqual(["close your eyes"])
  }

  skip.test("jump for 1000") {
    Expect.value(SecretHandshake.commands(8)).toEqual(["jump"])
  }

  skip.test("combine two actions") {
    Expect.value(SecretHandshake.commands(3)).toEqual(["wink", "double blink"])
  }

  skip.test("reverse two actions") {
    Expect.value(SecretHandshake.commands(19)).toEqual(["double blink", "wink"])
  }

  skip.test("reversing one action gives the same action") {
    Expect.value(SecretHandshake.commands(24)).toEqual(["jump"])
  }

  skip.test("reversing no actions still gives no actions") {
    Expect.value(SecretHandshake.commands(16)).toEqual([])
  }

  skip.test("all possible actions") {
    Expect.value(SecretHandshake.commands(15)).toEqual(["wink", "double blink", "close your eyes", "jump"])
  }

  skip.test("reverse all possible actions") {
    Expect.value(SecretHandshake.commands(31)).toEqual(["jump", "close your eyes", "double blink", "wink"])
  }

  skip.test("do nothing for zero") {
    Expect.value(SecretHandshake.commands(0)).toEqual([])
  }
}
