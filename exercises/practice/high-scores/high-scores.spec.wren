import "./high-scores" for HighScores
import "wren-testie/testie" for Testie, Expect

Testie.test("HighScores") { |do, skip|
  do.test("List of scores") {
    var highScores = HighScores.new([30, 50, 20, 70])
    Expect.value(highScores.scores).toEqual([30, 50, 20, 70])
  }

  skip.test("Latest score") {
    var highScores = HighScores.new([100, 0, 90, 30])
    Expect.value(highScores.latest).toEqual(30)
  }

  skip.test("Personal best") {
    var highScores = HighScores.new([40, 100, 70])
    Expect.value(highScores.personalBest).toEqual(100)
  }

  skip.test("Personal top three from a list of scores") {
    var highScores = HighScores.new([10, 30, 90, 30, 100, 20, 10, 0, 30, 40, 40, 70, 70])
    Expect.value(highScores.personalTopThree).toEqual([100, 90, 70])
  }

  skip.test("Personal top highest to lowest") {
    var highScores = HighScores.new([20, 10, 30])
    Expect.value(highScores.personalTopThree).toEqual([30, 20, 10])
  }

  skip.test("Personal top when there is a tie") {
    var highScores = HighScores.new([40, 20, 40, 30])
    Expect.value(highScores.personalTopThree).toEqual([40, 40, 30])
  }

  skip.test("Personal top when there are less than 3") {
    var highScores = HighScores.new([30, 70])
    Expect.value(highScores.personalTopThree).toEqual([70, 30])
  }

  skip.test("Personal top when there is only one") {
    var highScores = HighScores.new([40])
    Expect.value(highScores.personalTopThree).toEqual([40])
  }

  skip.test("Latest score after personal top scores") {
    var highScores = HighScores.new([70, 50, 20, 30])
    highScores.personalTopThree
    Expect.value(highScores.latest).toEqual(30)
  }

  skip.test("Scores after personal top scores") {
    var highScores = HighScores.new([30, 50, 20, 70])
    highScores.personalTopThree
    Expect.value(highScores.scores).toEqual([30, 50, 20, 70])
  }

  skip.test("Latest score after personal best") {
    var highScores = HighScores.new([20, 70, 15, 25, 30])
    highScores.personalBest
    Expect.value(highScores.latest).toEqual(30)
  }

  skip.test("Scores after personal best") {
    var highScores = HighScores.new([20, 70, 15, 25, 30])
    highScores.personalBest
    Expect.value(highScores.scores).toEqual([20, 70, 15, 25, 30])
  }

  skip.test("Altering the input list does not alter the scores") {
    var input = [30, 50, 20, 70]
    var highScores = HighScores.new(input)
    input.add(100)
    Expect.value(highScores.scores).toEqual([30, 50, 20, 70])
  }
}
