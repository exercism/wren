class Digit {
  construct new(letter, words) {
    var maxWordLength = words.reduce(0) {|acc, word| acc.max(word.count) }
    _letter = letter
    _leading = 0
    _rank = maxWordLength + 1
    _weight = List.filled(maxWordLength, 0)
    _value = 15

    var sign = 1
    for (word in words) {
      if (word == "==") {
        sign = -sign
      } else if (word != "+") {
        if (word.count > 1 && word[0] == letter) {
          _leading = 1
        }
        for (index in 0...word.count) {
          if (word[word.count - 1 - index] != letter) {
            continue
          }
          _rank = _rank.min(index)
          _weight[index] = _weight[index] + sign
        }
      }
    }
  }

  letter { _letter }
  leading { _leading }
  rank { _rank }
  weight { _weight }
  value { _value }
  value=(v) { _value = v }
}

class Alphametics {
  construct new(puzzle) {
    var words = puzzle.split(" ")
    _digits = (0...26).map {|index| Digit.new(String.fromByte(65 + index), words)}.toList
    _digits.sort {|a, b|
      if (a.rank != b.rank) {
        return a.rank < b.rank
      }
      return a.letter.bytes[0] < b.letter.bytes[0]
    }

    _solution = null
    search(0, 0, 0, 0)
  }

  search(depth, exclusions, column, carry) {
    var digit = _digits[depth]
    if (digit.rank == column) {
      for (value in digit.leading..9) {
        var depth2 = depth + 1
        var exclusions2 = exclusions | (1 << value)
        if (exclusions2 != exclusions) {
          digit.value = value
          search(depth2, exclusions2, column, carry)
        }
      }
    } else if (column < digit.weight.count) {
      for (index in 0...depth) {
        carry = carry + _digits[index].weight[column] * _digits[index].value
      }
      var column2 = column + 1
      var carry2 = carry / 10
      if (carry % 10 == 0) {
        search(depth, exclusions, column2, carry2)
      }
    } else if (carry == 0) {
      _solution = {}
      for (index in 0...depth) {
        digit = _digits[index]
        _solution[digit.letter] = digit.value
      }
    }
  }

  solution { _solution }
}
