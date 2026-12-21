import "./protein-translation" for Tools
import "wren-testie/testie" for Testie, Expect

Testie.test("ProteinTranslation") { |do, skip|
  do.test("Empty RNA sequence results in no proteins") {
    var result = Tools.translate()
    Expect.value(result).toEqual([])
  }

  skip.test("Methionine RNA sequence") {
    var result = Tools.translate("AUG")
    Expect.value(result).toEqual(["Methionine"])
  }

  skip.test("Phenylalanine RNA sequence 1") {
    var result = Tools.translate("UUU")
    Expect.value(result).toEqual(["Phenylalanine"])
  }

  skip.test("Phenylalanine RNA sequence 2") {
    var result = Tools.translate("UUC")
    Expect.value(result).toEqual(["Phenylalanine"])
  }

  skip.test("Leucine RNA sequence 1") {
    var result = Tools.translate("UUA")
    Expect.value(result).toEqual(["Leucine"])
  }

  skip.test("Leucine RNA sequence 2") {
    var result = Tools.translate("UUG")
    Expect.value(result).toEqual(["Leucine"])
  }

  skip.test("Serine RNA sequence 1") {
    var result = Tools.translate("UCU")
    Expect.value(result).toEqual(["Serine"])
  }

  skip.test("Serine RNA sequence 2") {
    var result = Tools.translate("UCC")
    Expect.value(result).toEqual(["Serine"])
  }

  skip.test("Serine RNA sequence 3") {
    var result = Tools.translate("UCA")
    Expect.value(result).toEqual(["Serine"])
  }

  skip.test("Serine RNA sequence 4") {
    var result = Tools.translate("UCG")
    Expect.value(result).toEqual(["Serine"])
  }

  skip.test("Tyrosine RNA sequence 1") {
    var result = Tools.translate("UAU")
    Expect.value(result).toEqual(["Tyrosine"])
  }

  skip.test("Tyrosine RNA sequence 2") {
    var result = Tools.translate("UAC")
    Expect.value(result).toEqual(["Tyrosine"])
  }

  skip.test("Cysteine RNA sequence 1") {
    var result = Tools.translate("UGU")
    Expect.value(result).toEqual(["Cysteine"])
  }

  skip.test("Cysteine RNA sequence 2") {
    var result = Tools.translate("UGC")
    Expect.value(result).toEqual(["Cysteine"])
  }

  skip.test("Tryptophan RNA sequence") {
    var result = Tools.translate("UGG")
    Expect.value(result).toEqual(["Tryptophan"])
  }

  skip.test("STOP codon RNA sequence 1") {
    var result = Tools.translate("UAA")
    Expect.value(result).toEqual([])
  }

  skip.test("STOP codon RNA sequence 2") {
    var result = Tools.translate("UAG")
    Expect.value(result).toEqual([])
  }

  skip.test("STOP codon RNA sequence 3") {
    var result = Tools.translate("UGA")
    Expect.value(result).toEqual([])
  }

  skip.test("Sequence of two protein codons translates into proteins") {
    var result = Tools.translate("UUUUUU")
    Expect.value(result).toEqual(["Phenylalanine", "Phenylalanine"])
  }

  skip.test("Sequence of two different protein codons translates into proteins") {
    var result = Tools.translate("UUAUUG")
    Expect.value(result).toEqual(["Leucine", "Leucine"])
  }

  skip.test("Translate RNA strand into correct protein list") {
    var result = Tools.translate("AUGUUUUGG")
    Expect.value(result).toEqual(["Methionine", "Phenylalanine", "Tryptophan"])
  }

  skip.test("Translation stops if STOP codon at beginning of sequence") {
    var result = Tools.translate("UAGUGG")
    Expect.value(result).toEqual([])
  }

  skip.test("Translation stops if STOP codon at end of two-codon sequence") {
    var result = Tools.translate("UGGUAG")
    Expect.value(result).toEqual(["Tryptophan"])
  }

  skip.test("Translation stops if STOP codon at end of three-codon sequence") {
    var result = Tools.translate("AUGUUUUAA")
    Expect.value(result).toEqual(["Methionine", "Phenylalanine"])
  }

  skip.test("Translation stops if STOP codon in middle of three-codon sequence") {
    var result = Tools.translate("UGGUAGUGG")
    Expect.value(result).toEqual(["Tryptophan"])
  }

  skip.test("Translation stops if STOP codon in middle of six-codon sequence") {
    var result = Tools.translate("UGGUGUUAUUAAUGGUUU")
    Expect.value(result).toEqual(["Tryptophan", "Cysteine", "Tyrosine"])
  }

  skip.test("Sequence of two non-STOP codons does not translate to a STOP codon") {
    var result = Tools.translate("AUGAUG")
    Expect.value(result).toEqual(["Methionine", "Methionine"])
  }

  skip.test("Unknown nucleotides, not part of a codon, can't translate") {
    Expect.that {
      Tools.translate("XYZ")
    }.abortsWith("Invalid codon")
  }

  skip.test("Incomplete RNA sequence can't translate") {
    Expect.that {
      Tools.translate("AUGU")
    }.abortsWith("Invalid codon")
  }

  skip.test("Incomplete RNA sequence can translate if valid until a STOP codon") {
    var result = Tools.translate("UUCUUCUAAUGGU")
    Expect.value(result).toEqual(["Phenylalanine", "Phenylalanine"])
  }
}
