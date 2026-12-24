import "./simple-cipher" for SimpleCipher
import "wren-testie/testie" for Testie, Expect

Testie.test("Simple Cipher") { |do, skip|
  do.test("Random key cipher -> Can encode") {
    var cipher = SimpleCipher.new()
    var plaintext = "aaaaaaaaaa"
    Expect.value(cipher.encode(plaintext)).toEqual(cipher.key[0...plaintext.count])
  }

  skip.test("Random key cipher -> Can decode") {
    var cipher = SimpleCipher.new()
    var plaintext = "aaaaaaaaaa"
    Expect.value(cipher.decode(cipher.key[0...plaintext.count])).toEqual(plaintext)
  }

  skip.test("Random key cipher -> Is reversible") {
    var cipher = SimpleCipher.new()
    var plaintext = "abcdefghij"
    Expect.value(cipher.decode(cipher.encode(plaintext))).toEqual(plaintext)
  }

  skip.test("Random key cipher -> Key is made only of lowercase letters") {
    var cipher = SimpleCipher.new()
    Expect.value(cipher.key.count).toBeGreaterThanOrEqual(100)
    var alphabet = "abcdefghijklmnopqrstuvwxyz"
    for (char in cipher.key) {
      Expect.value(alphabet.contains(char)).toBe(true)
    }
  }

  skip.test("Substitution cipher -> Can encode") {
    var cipher = SimpleCipher.new("abcdefghij")
    Expect.value(cipher.encode("aaaaaaaaaa")).toEqual("abcdefghij")
  }

  skip.test("Substitution cipher -> Can decode") {
    var cipher = SimpleCipher.new("abcdefghij")
    Expect.value(cipher.decode("abcdefghij")).toEqual("aaaaaaaaaa")
  }

  skip.test("Substitution cipher -> Is reversible") {
    var cipher = SimpleCipher.new("abcdefghij")
    var plaintext = "abcdefghij"
    Expect.value(cipher.decode(cipher.encode(plaintext))).toEqual(plaintext)
  }

  skip.test("Substitution cipher -> Can double shift encode") {
    var cipher = SimpleCipher.new("iamapandabear")
    Expect.value(cipher.encode("iamapandabear")).toEqual("qayaeaagaciai")
  }

  skip.test("Substitution cipher -> Can wrap on encode") {
    var cipher = SimpleCipher.new("abcdefghij")
    Expect.value(cipher.encode("zzzzzzzzzz")).toEqual("zabcdefghi")
  }

  skip.test("Substitution cipher -> Can wrap on decode") {
    var cipher = SimpleCipher.new("abcdefghij")
    Expect.value(cipher.decode("zabcdefghi")).toEqual("zzzzzzzzzz")
  }

  skip.test("Substitution cipher -> Can encode messages longer than the key") {
    var cipher = SimpleCipher.new("abc")
    Expect.value(cipher.encode("iamapandabear")).toEqual("iboaqcnecbfcr")
  }

  skip.test("Substitution cipher -> Can decode messages longer than the key") {
    var cipher = SimpleCipher.new("abc")
    Expect.value(cipher.decode("iboaqcnecbfcr")).toEqual("iamapandabear")
  }
}
