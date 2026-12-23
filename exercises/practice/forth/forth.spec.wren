import "./forth" for Forth
import "wren-testie/testie" for Testie, Expect

Testie.test("Forth") { |do, skip|
  do.test("parsing and numbers -> numbers just get pushed onto the stack") {
    var forth = Forth.new()
    forth.evaluate("1 2 3 4 5")
    Expect.value(forth.stack).toEqual([1, 2, 3, 4, 5])
  }

  skip.test("parsing and numbers -> pushes negative numbers onto the stack") {
    var forth = Forth.new()
    forth.evaluate("-1 -2 -3 -4 -5")
    Expect.value(forth.stack).toEqual([-1, -2, -3, -4, -5])
  }

  skip.test("addition -> can add two numbers") {
    var forth = Forth.new()
    forth.evaluate("1 2 +")
    Expect.value(forth.stack).toEqual([3])
  }

  skip.test("addition -> errors if there is nothing on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("+")
    }.abortsWith("Stack empty")
  }

  skip.test("addition -> errors if there is only one value on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("1 +")
    }.abortsWith("Stack empty")
  }

  skip.test("addition -> more than two values on the stack") {
    var forth = Forth.new()
    forth.evaluate("1 2 3 +")
    Expect.value(forth.stack).toEqual([1, 5])
  }

  skip.test("subtraction -> can subtract two numbers") {
    var forth = Forth.new()
    forth.evaluate("3 4 -")
    Expect.value(forth.stack).toEqual([-1])
  }

  skip.test("subtraction -> errors if there is nothing on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("-")
    }.abortsWith("Stack empty")
  }

  skip.test("subtraction -> errors if there is only one value on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("1 -")
    }.abortsWith("Stack empty")
  }

  skip.test("subtraction -> more than two values on the stack") {
    var forth = Forth.new()
    forth.evaluate("1 12 3 -")
    Expect.value(forth.stack).toEqual([1, 9])
  }

  skip.test("multiplication -> can multiply two numbers") {
    var forth = Forth.new()
    forth.evaluate("2 4 *")
    Expect.value(forth.stack).toEqual([8])
  }

  skip.test("multiplication -> errors if there is nothing on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("*")
    }.abortsWith("Stack empty")
  }

  skip.test("multiplication -> errors if there is only one value on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("1 *")
    }.abortsWith("Stack empty")
  }

  skip.test("multiplication -> more than two values on the stack") {
    var forth = Forth.new()
    forth.evaluate("1 2 3 *")
    Expect.value(forth.stack).toEqual([1, 6])
  }

  skip.test("division -> can divide two numbers") {
    var forth = Forth.new()
    forth.evaluate("12 3 /")
    Expect.value(forth.stack).toEqual([4])
  }

  skip.test("division -> performs integer division") {
    var forth = Forth.new()
    forth.evaluate("8 3 /")
    Expect.value(forth.stack).toEqual([2])
  }

  skip.test("division -> errors if dividing by zero") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("4 0 /")
    }.abortsWith("Division by zero")
  }

  skip.test("division -> errors if there is nothing on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("/")
    }.abortsWith("Stack empty")
  }

  skip.test("division -> errors if there is only one value on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("1 /")
    }.abortsWith("Stack empty")
  }

  skip.test("division -> more than two values on the stack") {
    var forth = Forth.new()
    forth.evaluate("1 12 3 /")
    Expect.value(forth.stack).toEqual([1, 4])
  }

  skip.test("combined arithmetic -> addition and subtraction") {
    var forth = Forth.new()
    forth.evaluate("1 2 + 4 -")
    Expect.value(forth.stack).toEqual([-1])
  }

  skip.test("combined arithmetic -> multiplication and division") {
    var forth = Forth.new()
    forth.evaluate("2 4 * 3 /")
    Expect.value(forth.stack).toEqual([2])
  }

  skip.test("combined arithmetic -> multiplication and addition") {
    var forth = Forth.new()
    forth.evaluate("1 3 4 * +")
    Expect.value(forth.stack).toEqual([13])
  }

  skip.test("combined arithmetic -> addition and multiplication") {
    var forth = Forth.new()
    forth.evaluate("1 3 4 + *")
    Expect.value(forth.stack).toEqual([7])
  }

  skip.test("dup -> copies a value on the stack") {
    var forth = Forth.new()
    forth.evaluate("1 dup")
    Expect.value(forth.stack).toEqual([1, 1])
  }

  skip.test("dup -> copies the top value on the stack") {
    var forth = Forth.new()
    forth.evaluate("1 2 dup")
    Expect.value(forth.stack).toEqual([1, 2, 2])
  }

  skip.test("dup -> errors if there is nothing on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("dup")
    }.abortsWith("Stack empty")
  }

  skip.test("drop -> removes the top value on the stack if it is the only one") {
    var forth = Forth.new()
    forth.evaluate("1 drop")
    Expect.value(forth.stack).toEqual([])
  }

  skip.test("drop -> removes the top value on the stack if it is not the only one") {
    var forth = Forth.new()
    forth.evaluate("1 2 drop")
    Expect.value(forth.stack).toEqual([1])
  }

  skip.test("drop -> errors if there is nothing on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("drop")
    }.abortsWith("Stack empty")
  }

  skip.test("swap -> swaps the top two values on the stack if they are the only ones") {
    var forth = Forth.new()
    forth.evaluate("1 2 swap")
    Expect.value(forth.stack).toEqual([2, 1])
  }

  skip.test("swap -> swaps the top two values on the stack if they are not the only ones") {
    var forth = Forth.new()
    forth.evaluate("1 2 3 swap")
    Expect.value(forth.stack).toEqual([1, 3, 2])
  }

  skip.test("swap -> errors if there is nothing on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("swap")
    }.abortsWith("Stack empty")
  }

  skip.test("swap -> errors if there is only one value on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("1 swap")
    }.abortsWith("Stack empty")
  }

  skip.test("over -> copies the second element if there are only two") {
    var forth = Forth.new()
    forth.evaluate("1 2 over")
    Expect.value(forth.stack).toEqual([1, 2, 1])
  }

  skip.test("over -> copies the second element if there are more than two") {
    var forth = Forth.new()
    forth.evaluate("1 2 3 over")
    Expect.value(forth.stack).toEqual([1, 2, 3, 2])
  }

  skip.test("over -> errors if there is nothing on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("over")
    }.abortsWith("Stack empty")
  }

  skip.test("over -> errors if there is only one value on the stack") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("1 over")
    }.abortsWith("Stack empty")
  }

  skip.test("user-defined words -> can consist of built-in words") {
    var forth = Forth.new()
    forth.evaluate(": dup-twice dup dup ;")
    forth.evaluate("1 dup-twice")
    Expect.value(forth.stack).toEqual([1, 1, 1])
  }

  skip.test("user-defined words -> execute in the right order") {
    var forth = Forth.new()
    forth.evaluate(": countup 1 2 3 ;")
    forth.evaluate("countup")
    Expect.value(forth.stack).toEqual([1, 2, 3])
  }

  skip.test("user-defined words -> can override other user-defined words") {
    var forth = Forth.new()
    forth.evaluate(": foo dup ;")
    forth.evaluate(": foo dup dup ;")
    forth.evaluate("1 foo")
    Expect.value(forth.stack).toEqual([1, 1, 1])
  }

  skip.test("user-defined words -> can override built-in words") {
    var forth = Forth.new()
    forth.evaluate(": swap dup ;")
    forth.evaluate("1 swap")
    Expect.value(forth.stack).toEqual([1, 1])
  }

  skip.test("user-defined words -> can override built-in operators") {
    var forth = Forth.new()
    forth.evaluate(": + * ;")
    forth.evaluate("3 4 +")
    Expect.value(forth.stack).toEqual([12])
  }

  skip.test("user-defined words -> can use different words with the same name") {
    var forth = Forth.new()
    forth.evaluate(": foo 5 ;")
    forth.evaluate(": bar foo ;")
    forth.evaluate(": foo 6 ;")
    forth.evaluate("bar foo")
    Expect.value(forth.stack).toEqual([5, 6])
  }

  skip.test("user-defined words -> can define word that uses word with the same name") {
    var forth = Forth.new()
    forth.evaluate(": foo 10 ;")
    forth.evaluate(": foo foo 1 + ;")
    forth.evaluate("foo")
    Expect.value(forth.stack).toEqual([11])
  }

  skip.test("user-defined words -> cannot redefine non-negative numbers") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate(": 1 2 ;")
    }.abortsWith("Invalid definition")
  }

  skip.test("user-defined words -> cannot redefine negative numbers") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate(": -1 2 ;")
    }.abortsWith("Invalid definition")
  }

  skip.test("user-defined words -> errors if executing a non-existent word") {
    var forth = Forth.new()
    Expect.that {
      forth.evaluate("foo")
    }.abortsWith("Unknown command")
  }

  skip.test("user-defined words -> only defines locally") {
    var first = Forth.new()
    var second = Forth.new()
    first.evaluate(": + - ;")
    first.evaluate("1 1 +")
    second.evaluate("1 1 +")
    Expect.value(first.stack).toEqual([0])
    Expect.value(second.stack).toEqual([2])
  }

  skip.test("case-insensitivity -> DUP is case-insensitive") {
    var forth = Forth.new()
    forth.evaluate("1 DUP Dup dup")
    Expect.value(forth.stack).toEqual([1, 1, 1, 1])
  }

  skip.test("case-insensitivity -> DROP is case-insensitive") {
    var forth = Forth.new()
    forth.evaluate("1 2 3 4 DROP Drop drop")
    Expect.value(forth.stack).toEqual([1])
  }

  skip.test("case-insensitivity -> SWAP is case-insensitive") {
    var forth = Forth.new()
    forth.evaluate("1 2 SWAP 3 Swap 4 swap")
    Expect.value(forth.stack).toEqual([2, 3, 4, 1])
  }

  skip.test("case-insensitivity -> OVER is case-insensitive") {
    var forth = Forth.new()
    forth.evaluate("1 2 OVER Over over")
    Expect.value(forth.stack).toEqual([1, 2, 1, 2, 1])
  }

  skip.test("case-insensitivity -> user-defined words are case-insensitive") {
    var forth = Forth.new()
    forth.evaluate(": foo dup ;")
    forth.evaluate("1 FOO Foo foo")
    Expect.value(forth.stack).toEqual([1, 1, 1, 1])
  }

  skip.test("case-insensitivity -> definitions are case-insensitive") {
    var forth = Forth.new()
    forth.evaluate(": SWAP DUP Dup dup ;")
    forth.evaluate("1 swap")
    Expect.value(forth.stack).toEqual([1, 1, 1, 1])
  }
}
