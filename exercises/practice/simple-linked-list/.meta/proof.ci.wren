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
    _tail = null
  }

  construct new(values) {
    _head = null
    _tail = null
    for (value in values) {
      push(value)
    }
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
    if (_tail == null) {
      _tail = element
    }
  }

  pop() {
    if (_head == null) {
      Fiber.abort("list is empty")
    }

    var result = _head.value
    _head = _head.next
    if (_head == null) {
      _tail = null
    }
    return result
  }

  peek() {
    if (_head == null) {
      Fiber.abort("list is empty")
    }

    return _head.value
  }

  toList {
    var items = []
    for (item in this) {
      items.add(item)
    }
    return items
  }

  reverse() {
    if (_head == null) {
      return
    }

    var previous = null
    var current = _head
    while (current != null) {
      var next = current.next
      current.setNext(previous)
      previous = current
      current = next
    }
    _tail = _head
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
