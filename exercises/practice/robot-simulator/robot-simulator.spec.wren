import "./robot-simulator" for Robot
import "wren-testie/testie" for Testie, Expect

Testie.test("Robot") { |do, skip|
  do.test("at origin facing north") {
    var robot = Robot.new()
    robot.place({"direction": "north", "x": 0, "y": 0})

    Expect.value(robot.bearing).toEqual("north")
    Expect.value(robot.coordinates).toEqual([0, 0])
  }

  skip.test("at negative position facing south") {
    var robot = Robot.new()
    robot.place({"direction": "south", "x": -1, "y": -1})

    Expect.value(robot.bearing).toEqual("south")
    Expect.value(robot.coordinates).toEqual([-1, -1])
  }

  skip.test("changes north to east") {
    var robot = Robot.new()
    robot.place({"direction": "north", "x": 0, "y": 0})
    robot.evaluate("R")

    Expect.value(robot.bearing).toEqual("east")
    Expect.value(robot.coordinates).toEqual([0, 0])
  }

  skip.test("changes east to south") {
    var robot = Robot.new()
    robot.place({"direction": "east", "x": 0, "y": 0})
    robot.evaluate("R")

    Expect.value(robot.bearing).toEqual("south")
    Expect.value(robot.coordinates).toEqual([0, 0])
  }

  skip.test("changes south to west") {
    var robot = Robot.new()
    robot.place({"direction": "south", "x": 0, "y": 0})
    robot.evaluate("R")

    Expect.value(robot.bearing).toEqual("west")
    Expect.value(robot.coordinates).toEqual([0, 0])
  }

  skip.test("changes west to north") {
    var robot = Robot.new()
    robot.place({"direction": "west", "x": 0, "y": 0})
    robot.evaluate("R")

    Expect.value(robot.bearing).toEqual("north")
    Expect.value(robot.coordinates).toEqual([0, 0])
  }

  skip.test("changes north to west") {
    var robot = Robot.new()
    robot.place({"direction": "north", "x": 0, "y": 0})
    robot.evaluate("L")

    Expect.value(robot.bearing).toEqual("west")
    Expect.value(robot.coordinates).toEqual([0, 0])
  }

  skip.test("changes west to south") {
    var robot = Robot.new()
    robot.place({"direction": "west", "x": 0, "y": 0})
    robot.evaluate("L")

    Expect.value(robot.bearing).toEqual("south")
    Expect.value(robot.coordinates).toEqual([0, 0])
  }

  skip.test("changes south to east") {
    var robot = Robot.new()
    robot.place({"direction": "south", "x": 0, "y": 0})
    robot.evaluate("L")

    Expect.value(robot.bearing).toEqual("east")
    Expect.value(robot.coordinates).toEqual([0, 0])
  }

  skip.test("changes east to north") {
    var robot = Robot.new()
    robot.place({"direction": "east", "x": 0, "y": 0})
    robot.evaluate("L")

    Expect.value(robot.bearing).toEqual("north")
    Expect.value(robot.coordinates).toEqual([0, 0])
  }

  skip.test("facing north increments Y") {
    var robot = Robot.new()
    robot.place({"direction": "north", "x": 0, "y": 0})
    robot.evaluate("A")

    Expect.value(robot.bearing).toEqual("north")
    Expect.value(robot.coordinates).toEqual([0, 1])
  }

  skip.test("facing south decrements Y") {
    var robot = Robot.new()
    robot.place({"direction": "south", "x": 0, "y": 0})
    robot.evaluate("A")

    Expect.value(robot.bearing).toEqual("south")
    Expect.value(robot.coordinates).toEqual([0, -1])
  }

  skip.test("facing east increments X") {
    var robot = Robot.new()
    robot.place({"direction": "east", "x": 0, "y": 0})
    robot.evaluate("A")

    Expect.value(robot.bearing).toEqual("east")
    Expect.value(robot.coordinates).toEqual([1, 0])
  }

  skip.test("facing west decrements X") {
    var robot = Robot.new()
    robot.place({"direction": "west", "x": 0, "y": 0})
    robot.evaluate("A")

    Expect.value(robot.bearing).toEqual("west")
    Expect.value(robot.coordinates).toEqual([-1, 0])
  }

  skip.test("moving east and north from README") {
    var robot = Robot.new()
    robot.place({"direction": "north", "x": 7, "y": 3})
    robot.evaluate("RAALAL")

    Expect.value(robot.bearing).toEqual("west")
    Expect.value(robot.coordinates).toEqual([9, 4])
  }

  skip.test("moving west and north") {
    var robot = Robot.new()
    robot.place({"direction": "north", "x": 0, "y": 0})
    robot.evaluate("LAAARALA")

    Expect.value(robot.bearing).toEqual("west")
    Expect.value(robot.coordinates).toEqual([-4, 1])
  }

  skip.test("moving west and south") {
    var robot = Robot.new()
    robot.place({"direction": "east", "x": 2, "y": -7})
    robot.evaluate("RRAAAAALA")

    Expect.value(robot.bearing).toEqual("south")
    Expect.value(robot.coordinates).toEqual([-3, -8])
  }

  skip.test("moving east and north") {
    var robot = Robot.new()
    robot.place({"direction": "south", "x": 8, "y": 4})
    robot.evaluate("LAAARRRALLLL")

    Expect.value(robot.bearing).toEqual("north")
    Expect.value(robot.coordinates).toEqual([11, 5])
  }

  skip.test("facing north by default") {
    var robot = Robot.new()

    Expect.value(robot.bearing).toEqual("north")
  }

  skip.test("facing east") {
    var robot = Robot.new()
    robot.place({"direction": "east", "x": 0, "y": 0})

    Expect.value(robot.bearing).toEqual("east")
  }

  skip.test("instruct many robots") {
    var robot1 = Robot.new()
    robot1.place({"direction": "north", "x": 0, "y": 0})
    robot1.evaluate("LAAARALA")

    var robot2 = Robot.new()
    robot2.place({"direction": "east", "x": 2, "y": -7})
    robot2.evaluate("RRAAAAALA")

    var robot3 = Robot.new()
    robot3.place({"direction": "south", "x": 8, "y": 4})
    robot3.evaluate("LAAARRRALLLL")

    Expect.value(robot1.bearing).toEqual("west")
    Expect.value(robot1.coordinates).toEqual([-4, 1])

    Expect.value(robot2.bearing).toEqual("south")
    Expect.value(robot2.coordinates).toEqual([-3, -8])

    Expect.value(robot3.bearing).toEqual("north")
    Expect.value(robot3.coordinates).toEqual([11, 5])
  }

  skip.test("invalid robot bearing") {
    var robot = Robot.new()
    Expect.that {
      robot.place({"direction": "crood", "x": 0, "y": 0})
    }.abortsWith("Invalid input")
  }

  skip.test("invalid instruction") {
    var robot = Robot.new()
    Expect.that {
      robot.evaluate("LAX")
    }.abortsWith("Invalid input")
  }
}
