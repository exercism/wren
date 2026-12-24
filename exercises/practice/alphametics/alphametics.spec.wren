import "./alphametics" for Alphametics
import "wren-testie/testie" for Testie, Expect

Testie.test("Alphametics") { |do, skip|
  do.test("puzzle with three letters") {
    Expect.value(Alphametics.new("I + BB == ILL").solution).toEqual({"I": 1, "B": 9, "L": 0})
  }

  skip.test("solution must have unique value for each letter") {
    Expect.value(Alphametics.new("A == B").solution).toEqual(null)
  }

  skip.test("leading zero solution is invalid") {
    Expect.value(Alphametics.new("ACA + DD == BD").solution).toEqual(null)
  }

  skip.test("puzzle with two digits final carry") {
    Expect.value(Alphametics.new("A + A + A + A + A + A + A + A + A + A + A + B == BCC").solution).toEqual({"A": 9, "B": 1, "C": 0})
  }

  skip.test("puzzle with four letters") {
    Expect.value(Alphametics.new("AS + A == MOM").solution).toEqual({"A": 9, "S": 2, "M": 1, "O": 0})
  }

  skip.test("puzzle with six letters") {
    Expect.value(Alphametics.new("NO + NO + TOO == LATE").solution).toEqual({"N": 7, "O": 4, "T": 9, "L": 1, "A": 0, "E": 2})
  }

  skip.test("puzzle with seven letters") {
    Expect.value(Alphametics.new("HE + SEES + THE == LIGHT").solution).toEqual({"E": 4, "G": 2, "H": 5, "I": 0, "L": 1, "S": 9, "T": 7})
  }

  skip.test("puzzle with eight letters") {
    Expect.value(Alphametics.new("SEND + MORE == MONEY").solution).toEqual({"S": 9, "E": 5, "N": 6, "D": 7, "M": 1, "O": 0, "R": 8, "Y": 2})
  }

  skip.test("puzzle with ten letters") {
    Expect.value(Alphametics.new("AND + A + STRONG + OFFENSE + AS + A + GOOD == DEFENSE").solution).toEqual({"A": 5, "D": 3, "E": 4, "F": 7, "G": 8, "N": 0, "O": 2, "R": 1, "S": 6, "T": 9})
  }

  skip.test("puzzle with ten letters and 199 addends") {
    Expect.value(Alphametics.new("THIS + A + FIRE + THEREFORE + FOR + ALL + HISTORIES + I + TELL + A + TALE + THAT + FALSIFIES + ITS + TITLE + TIS + A + LIE + THE + TALE + OF + THE + LAST + FIRE + HORSES + LATE + AFTER + THE + FIRST + FATHERS + FORESEE + THE + HORRORS + THE + LAST + FREE + TROLL + TERRIFIES + THE + HORSES + OF + FIRE + THE + TROLL + RESTS + AT + THE + HOLE + OF + LOSSES + IT + IS + THERE + THAT + SHE + STORES + ROLES + OF + LEATHERS + AFTER + SHE + SATISFIES + HER + HATE + OFF + THOSE + FEARS + A + TASTE + RISES + AS + SHE + HEARS + THE + LEAST + FAR + HORSE + THOSE + FAST + HORSES + THAT + FIRST + HEAR + THE + TROLL + FLEE + OFF + TO + THE + FOREST + THE + HORSES + THAT + ALERTS + RAISE + THE + STARES + OF + THE + OTHERS + AS + THE + TROLL + ASSAILS + AT + THE + TOTAL + SHIFT + HER + TEETH + TEAR + HOOF + OFF + TORSO + AS + THE + LAST + HORSE + FORFEITS + ITS + LIFE + THE + FIRST + FATHERS + HEAR + OF + THE + HORRORS + THEIR + FEARS + THAT + THE + FIRES + FOR + THEIR + FEASTS + ARREST + AS + THE + FIRST + FATHERS + RESETTLE + THE + LAST + OF + THE + FIRE + HORSES + THE + LAST + TROLL + HARASSES + THE + FOREST + HEART + FREE + AT + LAST + OF + THE + LAST + TROLL + ALL + OFFER + THEIR + FIRE + HEAT + TO + THE + ASSISTERS + FAR + OFF + THE + TROLL + FASTS + ITS + LIFE + SHORTER + AS + STARS + RISE + THE + HORSES + REST + SAFE + AFTER + ALL + SHARE + HOT + FISH + AS + THEIR + AFFILIATES + TAILOR + A + ROOFS + FOR + THEIR + SAFE == FORTRESSES").solution).toEqual({"A": 1, "E": 0, "F": 5, "H": 8, "I": 7, "L": 2, "O": 6, "R": 3, "S": 4, "T": 9})
  }
}
