import "wren-testie/testie" for Testie, Expect
import "./grep" for Grep
import "io" for File

var testSuite = Testie.new("Grep") { |do, skip|
  do.test("One file, one match, no flags") {
    var expected = [
      "Of Atreus, Agamemnon, King of men.",
    ]
    Expect.value(Grep.grep("Agamemnon", ["iliad.txt"])).toEqual(expected)
  }

  skip.test("One file, one match, print line numbers flag") {
    var expected = [
      "2:Of that Forbidden Tree, whose mortal tast",
    ]
    Expect.value(Grep.grep("Forbidden", ["paradise-lost.txt"], ["-n"])).toEqual(expected)
  }

  skip.test("One file, one match, case-insensitive flag") {
    var expected = [
      "Of that Forbidden Tree, whose mortal tast",
    ]
    Expect.value(Grep.grep("FORBIDDEN", ["paradise-lost.txt"], ["-i"])).toEqual(expected)
  }

  skip.test("One file, one match, print file names flag") {
    var expected = [
      "paradise-lost.txt",
    ]
    Expect.value(Grep.grep("Forbidden", ["paradise-lost.txt"], ["-l"])).toEqual(expected)
  }

  skip.test("One file, one match, match entire lines flag") {
    var expected = [
      "With loss of Eden, till one greater Man",
    ]
    Expect.value(Grep.grep("With loss of Eden, till one greater Man", ["paradise-lost.txt"], ["-x"])).toEqual(expected)
  }

  skip.test("One file, one match, multiple flags") {
    var expected = [
      "9:Of Atreus, Agamemnon, King of men.",
    ]
    Expect.value(Grep.grep("OF ATREUS, Agamemnon, KIng of MEN.", ["iliad.txt"], ["-n", "-i", "-x"])).toEqual(expected)
  }

  skip.test("One file, several matches, no flags") {
    var expected = [
      "Nor how it may concern my modesty,",
      "But I beseech your grace that I may know",
      "The worst that may befall me in this case,",
    ]
    Expect.value(Grep.grep("may", ["midsummer-night.txt"])).toEqual(expected)
  }

  skip.test("One file, several matches, print line numbers flag") {
    var expected = [
      "3:Nor how it may concern my modesty,",
      "5:But I beseech your grace that I may know",
      "6:The worst that may befall me in this case,",
    ]
    Expect.value(Grep.grep("may", ["midsummer-night.txt"], ["-n"])).toEqual(expected)
  }

  skip.test("One file, several matches, match entire lines flag") {
    var expected = []
    Expect.value(Grep.grep("may", ["midsummer-night.txt"], ["-x"])).toEqual(expected)
  }

  skip.test("One file, several matches, case-insensitive flag") {
    var expected = [
      "Achilles sing, O Goddess! Peleus' son;",
      "The noble Chief Achilles from the son",
    ]
    Expect.value(Grep.grep("ACHILLES", ["iliad.txt"], ["-i"])).toEqual(expected)
  }

  skip.test("One file, several matches, inverted flag") {
    var expected = [
      "Brought Death into the World, and all our woe,",
      "With loss of Eden, till one greater Man",
      "Restore us, and regain the blissful Seat,",
      "Sing Heav'nly Muse, that on the secret top",
      "That Shepherd, who first taught the chosen Seed",
    ]
    Expect.value(Grep.grep("Of", ["paradise-lost.txt"], ["-v"])).toEqual(expected)
  }

  skip.test("One file, no matches, various flags") {
    var expected = []
    Expect.value(Grep.grep("Gandalf", ["iliad.txt"], ["-n", "-l", "-x", "-i"])).toEqual(expected)
  }

  skip.test("One file, one match, file flag takes precedence over line flag") {
    var expected = [
      "iliad.txt",
    ]
    Expect.value(Grep.grep("ten", ["iliad.txt"], ["-n", "-l"])).toEqual(expected)
  }

  skip.test("One file, several matches, inverted and match entire lines flags") {
    var expected = [
      "Achilles sing, O Goddess! Peleus' son;",
      "His wrath pernicious, who ten thousand woes",
      "Caused to Achaia's host, sent many a soul",
      "And Heroes gave (so stood the will of Jove)",
      "To dogs and to all ravening fowls a prey,",
      "When fierce dispute had separated once",
      "The noble Chief Achilles from the son",
      "Of Atreus, Agamemnon, King of men.",
    ]
    Expect.value(Grep.grep("Illustrious into Ades premature,", ["iliad.txt"], ["-x", "-v"])).toEqual(expected)
  }

  skip.test("Multiple files, one match, no flags") {
    var expected = [
      "iliad.txt:Of Atreus, Agamemnon, King of men.",
    ]
    Expect.value(Grep.grep("Agamemnon", ["iliad.txt", "midsummer-night.txt", "paradise-lost.txt"])).toEqual(expected)
  }

  skip.test("Multiple files, several matches, no flags") {
    var expected = [
      "midsummer-night.txt:Nor how it may concern my modesty,",
      "midsummer-night.txt:But I beseech your grace that I may know",
      "midsummer-night.txt:The worst that may befall me in this case,",
    ]
    Expect.value(Grep.grep("may", ["iliad.txt", "midsummer-night.txt", "paradise-lost.txt"])).toEqual(expected)
  }

  skip.test("Multiple files, several matches, print line numbers flag") {
    var expected = [
      "midsummer-night.txt:5:But I beseech your grace that I may know",
      "midsummer-night.txt:6:The worst that may befall me in this case,",
      "paradise-lost.txt:2:Of that Forbidden Tree, whose mortal tast",
      "paradise-lost.txt:6:Sing Heav'nly Muse, that on the secret top",
    ]
    Expect.value(Grep.grep("that", ["iliad.txt", "midsummer-night.txt", "paradise-lost.txt"], ["-n"])).toEqual(expected)
  }

  skip.test("Multiple files, several matches, print file names flag") {
    var expected = [
      "iliad.txt",
      "paradise-lost.txt",
    ]
    Expect.value(Grep.grep("who", ["iliad.txt", "midsummer-night.txt", "paradise-lost.txt"], ["-l"])).toEqual(expected)
  }

  skip.test("Multiple files, several matches, case-insensitive flag") {
    var expected = [
      "iliad.txt:Caused to Achaia's host, sent many a soul",
      "iliad.txt:Illustrious into Ades premature,",
      "iliad.txt:And Heroes gave (so stood the will of Jove)",
      "iliad.txt:To dogs and to all ravening fowls a prey,",
      "midsummer-night.txt:I do entreat your grace to pardon me.",
      "midsummer-night.txt:In such a presence here to plead my thoughts;",
      "midsummer-night.txt:If I refuse to wed Demetrius.",
      "paradise-lost.txt:Brought Death into the World, and all our woe,",
      "paradise-lost.txt:Restore us, and regain the blissful Seat,",
      "paradise-lost.txt:Sing Heav'nly Muse, that on the secret top",
    ]
    Expect.value(Grep.grep("TO", ["iliad.txt", "midsummer-night.txt", "paradise-lost.txt"], ["-i"])).toEqual(expected)
  }

  skip.test("Multiple files, several matches, inverted flag") {
    var expected = [
      "iliad.txt:Achilles sing, O Goddess! Peleus' son;",
      "iliad.txt:The noble Chief Achilles from the son",
      "midsummer-night.txt:If I refuse to wed Demetrius.",
    ]
    Expect.value(Grep.grep("a", ["iliad.txt", "midsummer-night.txt", "paradise-lost.txt"], ["-v"])).toEqual(expected)
  }

  skip.test("Multiple files, one match, match entire lines flag") {
    var expected = [
      "midsummer-night.txt:But I beseech your grace that I may know",
    ]
    Expect.value(Grep.grep("But I beseech your grace that I may know", ["iliad.txt", "midsummer-night.txt", "paradise-lost.txt"], ["-x"])).toEqual(expected)
  }

  skip.test("Multiple files, one match, multiple flags") {
    var expected = [
      "paradise-lost.txt:4:With loss of Eden, till one greater Man",
    ]
    Expect.value(Grep.grep("WITH LOSS OF EDEN, TILL ONE GREATER MAN", ["iliad.txt", "midsummer-night.txt", "paradise-lost.txt"], ["-n", "-i", "-x"])).toEqual(expected)
  }

  skip.test("Multiple files, no matches, various flags") {
    var expected = []
    Expect.value(Grep.grep("Frodo", ["iliad.txt", "midsummer-night.txt", "paradise-lost.txt"], ["-n", "-l", "-x", "-i"])).toEqual(expected)
  }

  skip.test("Multiple files, several matches, file flag takes precedence over line number flag") {
    var expected = [
      "iliad.txt",
      "paradise-lost.txt",
    ]
    Expect.value(Grep.grep("who", ["iliad.txt", "midsummer-night.txt", "paradise-lost.txt"], ["-n", "-l"])).toEqual(expected)
  }

  skip.test("Multiple files, several matches, inverted and match entire lines flags") {
    var expected = [
      "iliad.txt:Achilles sing, O Goddess! Peleus' son;",
      "iliad.txt:His wrath pernicious, who ten thousand woes",
      "iliad.txt:Caused to Achaia's host, sent many a soul",
      "iliad.txt:And Heroes gave (so stood the will of Jove)",
      "iliad.txt:To dogs and to all ravening fowls a prey,",
      "iliad.txt:When fierce dispute had separated once",
      "iliad.txt:The noble Chief Achilles from the son",
      "iliad.txt:Of Atreus, Agamemnon, King of men.",
      "midsummer-night.txt:I do entreat your grace to pardon me.",
      "midsummer-night.txt:I know not by what power I am made bold,",
      "midsummer-night.txt:Nor how it may concern my modesty,",
      "midsummer-night.txt:In such a presence here to plead my thoughts;",
      "midsummer-night.txt:But I beseech your grace that I may know",
      "midsummer-night.txt:The worst that may befall me in this case,",
      "midsummer-night.txt:If I refuse to wed Demetrius.",
      "paradise-lost.txt:Of Mans First Disobedience, and the Fruit",
      "paradise-lost.txt:Of that Forbidden Tree, whose mortal tast",
      "paradise-lost.txt:Brought Death into the World, and all our woe,",
      "paradise-lost.txt:With loss of Eden, till one greater Man",
      "paradise-lost.txt:Restore us, and regain the blissful Seat,",
      "paradise-lost.txt:Sing Heav'nly Muse, that on the secret top",
      "paradise-lost.txt:Of Oreb, or of Sinai, didst inspire",
      "paradise-lost.txt:That Shepherd, who first taught the chosen Seed",
    ]
    Expect.value(Grep.grep("Illustrious into Ades premature,", ["iliad.txt", "midsummer-night.txt", "paradise-lost.txt"], ["-x", "-v"])).toEqual(expected)
  }
}

var TEXT = {
  "iliad.txt": "Achilles sing, O Goddess! Peleus' son;
His wrath pernicious, who ten thousand woes
Caused to Achaia's host, sent many a soul
Illustrious into Ades premature,
And Heroes gave (so stood the will of Jove)
To dogs and to all ravening fowls a prey,
When fierce dispute had separated once
The noble Chief Achilles from the son
Of Atreus, Agamemnon, King of men.",
  "paradise-lost.txt": "Of Mans First Disobedience, and the Fruit
Of that Forbidden Tree, whose mortal tast
Brought Death into the World, and all our woe,
With loss of Eden, till one greater Man
Restore us, and regain the blissful Seat,
Sing Heav'nly Muse, that on the secret top
Of Oreb, or of Sinai, didst inspire
That Shepherd, who first taught the chosen Seed",
  "midsummer-night.txt": "I do entreat your grace to pardon me.
I know not by what power I am made bold,
Nor how it may concern my modesty,
In such a presence here to plead my thoughts;
But I beseech your grace that I may know
The worst that may befall me in this case,
If I refuse to wed Demetrius."
}

testSuite.beforeEach {
  TEXT.each { |entry|
    File.create(entry.key) { |fd| fd.writeBytes(entry.value) }
  }
}
testSuite.afterEach { TEXT.keys.each {|file| File.delete(file)} }

testSuite.run()
