import "./rna-transcription" for DNA
import "wren-testie/testie" for Testie, Expect

Testie.test("RNA Transcription") { |do, skip|
  do.test("Empty RNA sequence") {
    Expect.value(DNA.toRNA("")).toEqual("")
  }

  skip.test("RNA complement of cytosine is guanine") {
    Expect.value(DNA.toRNA("C")).toEqual("G")
  }

  skip.test("RNA complement of guanine is cytosine") {
    Expect.value(DNA.toRNA("G")).toEqual("C")
  }

  skip.test("RNA complement of thymine is adenine") {
    Expect.value(DNA.toRNA("T")).toEqual("A")
  }

  skip.test("RNA complement of adenine is uracil") {
    Expect.value(DNA.toRNA("A")).toEqual("U")
  }

  skip.test("RNA complement") {
    Expect.value(DNA.toRNA("ACGTGGTCTTAA")).toEqual("UGCACCAGAAUU")
  }
}
