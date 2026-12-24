class Element {
  construct new(value) {
    _value = value
    _next = null
  }

  value {
    return _value
  }

  next {
    return _next
  }

  setNext(element) {
    _next = element
  }
}

class LinkedList {
  construct new() {
    _head = null
  }

  construct new(values) {
    _head = null
    for (value in values) {
      push(value)
    }
  }

  head {
    return _head
  }

  count {
    var result = 0
    var current = _head
    while (current != null) {
      result = result + 1
      current = current.next
    }
    return result
  }

  push(value) {
    var element = Element.new(value)
    element.setNext(_head)
    _head = element
  }

  pop() {
    if (_head == null) {
      Fiber.abort("list is empty")
    }

    var result = _head.value
    _head = _head.next
    return result
  }

  toList {
    var items = []
    for (item in this) {
      items.add(item)
    }
    return items
  }

  reverse() {
    var previous = null
    var current = _head
    while (current != null) {
      var next = current.next
      current.setNext(previous)
      previous = current
      current = next
    }
    _head = previous
  }

  iterate(iterator) {
    if (iterator == null) {
      return _head
    } else {
      return iterator.next
    }
  }

  iteratorValue(iterator) {
    return iterator.value
  }
}
