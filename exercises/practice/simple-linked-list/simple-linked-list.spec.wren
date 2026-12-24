import "./simple-linked-list" for LinkedList
import "wren-testie/testie" for Testie, Expect

Testie.test("Simple Linked List") { |do, skip|
  do.test("Empty list has length of zero") {
    var list = LinkedList.new()
    Expect.value(list.count).toEqual(0)
  }

  skip.test("Singleton list has length of one") {
    var list = LinkedList.new([1])
    Expect.value(list.count).toEqual(1)
  }

  skip.test("Non-empty list has correct length") {
    var list = LinkedList.new([1, 2, 3])
    Expect.value(list.count).toEqual(3)
  }

  skip.test("Pop from empty list is an error") {
    var list = LinkedList.new()
    Expect.that {
      list.pop()
    }.abortsWith("list is empty")
  }

  skip.test("Can pop from singleton list") {
    var list = LinkedList.new([1])
    Expect.value(list.pop()).toEqual(1)
  }

  skip.test("Can pop from non-empty list") {
    var list = LinkedList.new([1, 2])
    Expect.value(list.pop()).toEqual(2)
  }

  skip.test("Can pop multiple items") {
    var list = LinkedList.new([1, 2])
    Expect.value(list.pop()).toEqual(2)
    Expect.value(list.pop()).toEqual(1)
  }

  skip.test("Pop updates the count") {
    var list = LinkedList.new([1, 2])
    Expect.value(list.count).toEqual(2)
    Expect.value(list.pop()).toEqual(2)
    Expect.value(list.count).toEqual(1)
    Expect.value(list.pop()).toEqual(1)
    Expect.value(list.count).toEqual(0)
  }

  skip.test("Can push to an empty list") {
    var list = LinkedList.new()
    list.push(1)
  }

  skip.test("Can push to a non-empty list") {
    var list = LinkedList.new([1, 2])
    list.push(3)
  }

  skip.test("Push updates count") {
    var list = LinkedList.new([1, 2])
    list.push(3)
    Expect.value(list.count).toEqual(3)
  }

  skip.test("Push and pop") {
    var list = LinkedList.new()
    list.push(1)
    list.push(2)
    Expect.value(list.pop()).toEqual(2)
    list.push(3)
    Expect.value(list.count).toEqual(2)
    Expect.value(list.pop()).toEqual(3)
    Expect.value(list.pop()).toEqual(1)
    Expect.value(list.count).toEqual(0)
  }

  skip.test("Peek on empty list is an error") {
    var list = LinkedList.new()
    Expect.that {
      list.peek()
    }.abortsWith("list is empty")
  }

  skip.test("Can peek on singleton list") {
    var list = LinkedList.new([1])
    Expect.value(list.peek()).toEqual(1)
  }

  skip.test("Can peek on non-empty list") {
    var list = LinkedList.new([1, 2])
    Expect.value(list.peek()).toEqual(2)
  }

  skip.test("Peek does not change the count") {
    var list = LinkedList.new([1, 2])
    Expect.value(list.peek()).toEqual(2)
    Expect.value(list.count).toEqual(2)
  }

  skip.test("Can peek after a pop and push") {
    var list = LinkedList.new()
    list.push(1)
    list.push(2)
    Expect.value(list.peek()).toEqual(2)
    Expect.value(list.pop()).toEqual(2)
    Expect.value(list.peek()).toEqual(1)
    list.push(3)
    Expect.value(list.peek()).toEqual(3)
  }

  skip.test("Empty linked list to list is empty") {
    var list = LinkedList.new()
    Expect.value(list.toList).toEqual([])
  }

  skip.test("To list with multiple values") {
    var list = LinkedList.new([1, 2, 3])
    Expect.value(list.toList).toEqual([3, 2, 1])
  }

  skip.test("To list after a pop") {
    var list = LinkedList.new()
    list.push(1)
    list.push(2)
    list.push(3)
    Expect.value(list.pop()).toEqual(3)
    list.push(4)
    Expect.value(list.toList).toEqual([4, 2, 1])
  }

  skip.test("Reversed empty list has same values") {
    var list = LinkedList.new()
    list.reverse()
    Expect.value(list.toList).toEqual([])
  }

  skip.test("Reversed singleton list is same list") {
    var list = LinkedList.new([1])
    list.reverse()
    Expect.value(list.toList).toEqual([1])
  }

  skip.test("Reversed non-empty list is reversed") {
    var list = LinkedList.new([1, 2, 3])
    list.reverse()
    Expect.value(list.count).toEqual(3)
    Expect.value(list.pop()).toEqual(1)
    Expect.value(list.pop()).toEqual(2)
    Expect.value(list.pop()).toEqual(3)
  }

  skip.test("Double reverse") {
    var list = LinkedList.new([1, 2, 3])
    list.reverse()
    list.reverse()
    Expect.value(list.pop()).toEqual(3)
    Expect.value(list.pop()).toEqual(2)
    Expect.value(list.pop()).toEqual(1)
  }

  skip.test("Can be treated as iterable") {
    var list = LinkedList.new([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
    var items = []
    for (item in list) {
      items.add(item)
    }
    Expect.value(items).toEqual([10, 9, 8, 7, 6, 5, 4, 3, 2, 1])
  }
}
