import "./dnd-character" for Character, Util
import "wren-testie/testie" for Testie, Expect

Testie.test("D&D Character") { |do, skip|
  do.test("ability modifier for score 3 is -4") {
    Expect.value(Util.abilityModifier(3)).toEqual(-4)
  }

  skip.test("ability modifier for score 4 is -3") {
    Expect.value(Util.abilityModifier(4)).toEqual(-3)
  }

  skip.test("ability modifier for score 5 is -3") {
    Expect.value(Util.abilityModifier(5)).toEqual(-3)
  }

  skip.test("ability modifier for score 6 is -2") {
    Expect.value(Util.abilityModifier(6)).toEqual(-2)
  }

  skip.test("ability modifier for score 7 is -2") {
    Expect.value(Util.abilityModifier(7)).toEqual(-2)
  }

  skip.test("ability modifier for score 8 is -1") {
    Expect.value(Util.abilityModifier(8)).toEqual(-1)
  }

  skip.test("ability modifier for score 9 is -1") {
    Expect.value(Util.abilityModifier(9)).toEqual(-1)
  }

  skip.test("ability modifier for score 10 is 0") {
    Expect.value(Util.abilityModifier(10)).toEqual(0)
  }

  skip.test("ability modifier for score 11 is 0") {
    Expect.value(Util.abilityModifier(11)).toEqual(0)
  }

  skip.test("ability modifier for score 12 is +1") {
    Expect.value(Util.abilityModifier(12)).toEqual(1)
  }

  skip.test("ability modifier for score 13 is +1") {
    Expect.value(Util.abilityModifier(13)).toEqual(1)
  }

  skip.test("ability modifier for score 14 is +2") {
    Expect.value(Util.abilityModifier(14)).toEqual(2)
  }

  skip.test("ability modifier for score 15 is +2") {
    Expect.value(Util.abilityModifier(15)).toEqual(2)
  }

  skip.test("ability modifier for score 16 is +3") {
    Expect.value(Util.abilityModifier(16)).toEqual(3)
  }

  skip.test("ability modifier for score 17 is +3") {
    Expect.value(Util.abilityModifier(17)).toEqual(3)
  }

  skip.test("ability modifier for score 18 is +4") {
    Expect.value(Util.abilityModifier(18)).toEqual(4)
  }

  skip.test("random ability is within range") {
    Expect.value(Character.rollAbility()).toBeLessThanOrEqual(18)
    Expect.value(Character.rollAbility()).toBeGreaterThanOrEqual(3)
  }

  skip.test("random character is valid") {
    var character = Character.new()
    Expect.value(character.strength).toBeLessThanOrEqual(18)
    Expect.value(character.strength).toBeGreaterThanOrEqual(3)
    Expect.value(character.dexterity).toBeLessThanOrEqual(18)
    Expect.value(character.dexterity).toBeGreaterThanOrEqual(3)
    Expect.value(character.constitution).toBeLessThanOrEqual(18)
    Expect.value(character.constitution).toBeGreaterThanOrEqual(3)
    Expect.value(character.intelligence).toBeLessThanOrEqual(18)
    Expect.value(character.intelligence).toBeGreaterThanOrEqual(3)
    Expect.value(character.wisdom).toBeLessThanOrEqual(18)
    Expect.value(character.wisdom).toBeGreaterThanOrEqual(3)
    Expect.value(character.charisma).toBeLessThanOrEqual(18)
    Expect.value(character.charisma).toBeGreaterThanOrEqual(3)
    Expect.value(character.hitpoints).toEqual(10 + Util.abilityModifier(character.constitution))
  }

  skip.test("each ability is only calculated once") {
    var character = Character.new()
    Expect.value(character.strength).toEqual(character.strength)
    Expect.value(character.dexterity).toEqual(character.dexterity)
    Expect.value(character.constitution).toEqual(character.constitution)
    Expect.value(character.intelligence).toEqual(character.intelligence)
    Expect.value(character.wisdom).toEqual(character.wisdom)
    Expect.value(character.charisma).toEqual(character.charisma)
  }

  skip.test("ability score less than 3 throws error") {
    Expect.that {
      Util.abilityModifier(2)
    }.abortsWith("Ability scores must be at least 3")
  }

  skip.test("ability score greater than 18 throws error") {
    Expect.that {
      Util.abilityModifier(19)
    }.abortsWith("Ability scores can be at most 18")
  }
}
