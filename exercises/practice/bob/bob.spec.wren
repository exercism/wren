import "./bob" for Bob
import "wren-testie/testie" for Testie, Expect

Testie.test("Bob") { |do, skip|
  do.test("asking a question") {
    Expect.value(Bob.hey("Does this cryogenic chamber make me look fat?")).toEqual("Sure.")
  }

  skip.test("shouting") {
    Expect.value(Bob.hey("WATCH OUT!")).toEqual("Whoa, chill out!")
  }

  skip.test("forceful question") {
    Expect.value(Bob.hey("WHAT'S GOING ON?")).toEqual("Calm down, I know what I'm doing!")
  }

  skip.test("silence") {
    Expect.value(Bob.hey("")).toEqual("Fine. Be that way!")
  }

  skip.test("stating something") {
    Expect.value(Bob.hey("Tom-ay-to, tom-aaaah-to.")).toEqual("Whatever.")
  }

  skip.test("asking a numeric question") {
    Expect.value(Bob.hey("You are, what, like 15?")).toEqual("Sure.")
  }

  skip.test("asking gibberish") {
    Expect.value(Bob.hey("fffbbcbeab?")).toEqual("Sure.")
  }

  skip.test("question with no letters") {
    Expect.value(Bob.hey("4?")).toEqual("Sure.")
  }

  skip.test("non-letters with question") {
    Expect.value(Bob.hey(":) ?")).toEqual("Sure.")
  }

  skip.test("prattling on") {
    Expect.value(Bob.hey("Wait! Hang on. Are you going to be OK?")).toEqual("Sure.")
  }

  skip.test("ending with whitespace") {
    Expect.value(Bob.hey("Okay if like my  spacebar  quite a bit?   ")).toEqual("Sure.")
  }

  skip.test("multiple line question") {
    Expect.value(Bob.hey("\nDoes this cryogenic chamber make\n me look fat?")).toEqual("Sure.")
  }

  skip.test("shouting gibberish") {
    Expect.value(Bob.hey("FCECDFCAAB")).toEqual("Whoa, chill out!")
  }

  skip.test("shouting a statement containing a question mark") {
    Expect.value(Bob.hey("DO LIONS EAT PEOPLE? AHHHHH.")).toEqual("Whoa, chill out!")
  }

  skip.test("shouting numbers") {
    Expect.value(Bob.hey("1, 2, 3 GO!")).toEqual("Whoa, chill out!")
  }

  skip.test("shouting with special characters") {
    Expect.value(Bob.hey("ZOMG THE \%^*@#$(*^ ZOMBIES ARE COMING!!11!!1!")).toEqual("Whoa, chill out!")
  }

  skip.test("shouting with no exclamation mark") {
    Expect.value(Bob.hey("I HATE THE DENTIST")).toEqual("Whoa, chill out!")
  }

  skip.test("prolonged silence") {
    Expect.value(Bob.hey("          ")).toEqual("Fine. Be that way!")
  }

  skip.test("alternate silence") {
    Expect.value(Bob.hey("\t\t\t\t\t\t\t\t\t\t")).toEqual("Fine. Be that way!")
  }

  skip.test("other whitespace") {
    Expect.value(Bob.hey("\n\r \t")).toEqual("Fine. Be that way!")
  }

  skip.test("talking forcefully") {
    Expect.value(Bob.hey("Hi there!")).toEqual("Whatever.")
  }

  skip.test("using acronyms in regular speech") {
    Expect.value(Bob.hey("It's OK if you don't want to go work for NASA.")).toEqual("Whatever.")
  }

  skip.test("no letters") {
    Expect.value(Bob.hey("1, 2, 3")).toEqual("Whatever.")
  }

  skip.test("statement containing question mark") {
    Expect.value(Bob.hey("Ending with ? means a question.")).toEqual("Whatever.")
  }

  skip.test("starting with whitespace") {
    Expect.value(Bob.hey("         hmmmmmmm...")).toEqual("Whatever.")
  }

  skip.test("non-question ending with whitespace") {
    Expect.value(Bob.hey("This is a statement ending with whitespace      ")).toEqual("Whatever.")
  }
}
