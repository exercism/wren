import "./queen-attack" for QueenAttack
import "wren-testie/testie" for Testie, Expect

Testie.test("Queens") { |do, skip|
  do.test("queen with a valid position") {
    var queens = QueenAttack.new({"white": [2, 2]})
    Expect.value(queens.white).toEqual([2, 2])
  }

  skip.test("queen must have positive row") {
    Expect.that {
      QueenAttack.new({"white": [-2, 2]})
    }.abortsWith("Queen must be placed on the board")
  }

  skip.test("queen must have row on board") {
    Expect.that {
      QueenAttack.new({"white": [8, 4]})
    }.abortsWith("Queen must be placed on the board")
  }

  skip.test("queen must have positive column") {
    Expect.that {
      QueenAttack.new({"white": [2, -2]})
    }.abortsWith("Queen must be placed on the board")
  }

  skip.test("queen must have column on board") {
    Expect.that {
      QueenAttack.new({"white": [4, 8]})
    }.abortsWith("Queen must be placed on the board")
  }

  skip.test("cannot attack") {
    Expect.value(QueenAttack.new({"white": [2, 4], "black": [6, 6]}).canAttack).toEqual(false)
  }

  skip.test("can attack on same row") {
    Expect.value(QueenAttack.new({"white": [2, 4], "black": [2, 6]}).canAttack).toEqual(true)
  }

  skip.test("can attack on same column") {
    Expect.value(QueenAttack.new({"white": [4, 5], "black": [2, 5]}).canAttack).toEqual(true)
  }

  skip.test("can attack on first diagonal") {
    Expect.value(QueenAttack.new({"white": [2, 2], "black": [0, 4]}).canAttack).toEqual(true)
  }

  skip.test("can attack on second diagonal") {
    Expect.value(QueenAttack.new({"white": [2, 2], "black": [3, 1]}).canAttack).toEqual(true)
  }

  skip.test("can attack on third diagonal") {
    Expect.value(QueenAttack.new({"white": [2, 2], "black": [1, 1]}).canAttack).toEqual(true)
  }

  skip.test("can attack on fourth diagonal") {
    Expect.value(QueenAttack.new({"white": [1, 7], "black": [0, 6]}).canAttack).toEqual(true)
  }

  skip.test("cannot attack if falling diagonals are only the same when reflected across the longest falling diagonal") {
    Expect.value(QueenAttack.new({"white": [4, 1], "black": [2, 5]}).canAttack).toEqual(false)
  }

  skip.test("two queens cannot occupy the same space") {
    Expect.that {
      QueenAttack.new({"white": [2, 4], "black": [2, 4]})
    }.abortsWith("Queens cannot share the same space")
  }

  skip.test("can attack on a north-east/south-west diagonal") {
    Expect.value(QueenAttack.new({"white": [7, 0], "black": [0, 7]}).canAttack).toEqual(true)
  }

  skip.test("can attack on another ne/sw diagonal") {
    Expect.value(QueenAttack.new({"white": [2, 6], "black": [5, 3]}).canAttack).toEqual(true)
  }

  skip.test("board") {
    var board = [
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ W _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ B _ _",
      "_ _ _ _ _ _ _ _",
    ].join("\n")
    Expect.value(QueenAttack.new({"white": [3, 2], "black": [6, 5]}).toString).toEqual(board)
  }

  skip.test("board with queens at their starting positions") {
    var board = [
      "_ _ _ B _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ W _ _ _ _",
    ].join("\n")
    Expect.value(QueenAttack.new().toString).toEqual(board)
  }

  skip.test("board with the black queen at her starting position") {
    var board = [
      "_ _ _ B _ _ _ _",
      "_ _ _ _ _ _ W _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
    ].join("\n")
    Expect.value(QueenAttack.new({"white": [1, 6]}).toString).toEqual(board)
  }

  skip.test("board with queens at the edges") {
    var board = [
      "W _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ _",
      "_ _ _ _ _ _ _ B",
    ].join("\n")
    Expect.value(QueenAttack.new({"white": [0, 0], "black": [7, 7]}).toString).toEqual(board)
  }
}
