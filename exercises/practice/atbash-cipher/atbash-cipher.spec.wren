import "./atbash-cipher" for Atbash
import "wren-testie/testie" for Testie, Expect

Testie.test("Atbash") { |do, skip|
  do.test("encode yes") {
    Expect.value(Atbash.encode("yes")).toEqual("bvh")
  }

  skip.test("encode no") {
    Expect.value(Atbash.encode("no")).toEqual("ml")
  }

  skip.test("encode OMG") {
    Expect.value(Atbash.encode("OMG")).toEqual("lnt")
  }

  skip.test("encode spaces") {
    Expect.value(Atbash.encode("O M G")).toEqual("lnt")
  }

  skip.test("encode mindblowingly") {
    Expect.value(Atbash.encode("mindblowingly")).toEqual("nrmwy oldrm tob")
  }

  skip.test("encode numbers") {
    Expect.value(Atbash.encode("Testing,1 2 3, testing.")).toEqual("gvhgr mt123 gvhgr mt")
  }

  skip.test("encode deep thought") {
    Expect.value(Atbash.encode("Truth is fiction.")).toEqual("gifgs rhurx grlm")
  }

  skip.test("encode all the letters") {
    Expect.value(Atbash.encode("The quick brown fox jumps over the lazy dog.")).toEqual("gsvjf rxpyi ldmul cqfnk hlevi gsvoz abwlt")
  }

  skip.test("decode exercism") {
    Expect.value(Atbash.decode("vcvix rhn")).toEqual("exercism")
  }

  skip.test("decode a sentence") {
    Expect.value(Atbash.decode("zmlyh gzxov rhlug vmzhg vkkrm thglm v")).toEqual("anobstacleisoftenasteppingstone")
  }

  skip.test("decode numbers") {
    Expect.value(Atbash.decode("gvhgr mt123 gvhgr mt")).toEqual("testing123testing")
  }

  skip.test("decode all the letters") {
    Expect.value(Atbash.decode("gsvjf rxpyi ldmul cqfnk hlevi gsvoz abwlt")).toEqual("thequickbrownfoxjumpsoverthelazydog")
  }

  skip.test("decode with too many spaces") {
    Expect.value(Atbash.decode("vc vix    r hn")).toEqual("exercism")
  }

  skip.test("decode with no spaces") {
    Expect.value(Atbash.decode("zmlyhgzxovrhlugvmzhgvkkrmthglmv")).toEqual("anobstacleisoftenasteppingstone")
  }
}
