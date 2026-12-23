import "./allergies" for Allergies
import "wren-testie/testie" for Testie, Expect

Testie.test("Allergies") { |do, skip|
  do.test("testing for eggs allergy -> not allergic to anything") {
    var allergies = Allergies.new(0)
    Expect.value(allergies.allergicTo("eggs")).toEqual(false)
  }

  skip.test("testing for eggs allergy -> allergic only to eggs") {
    var allergies = Allergies.new(1)
    Expect.value(allergies.allergicTo("eggs")).toEqual(true)
  }

  skip.test("testing for eggs allergy -> allergic to eggs and something else") {
    var allergies = Allergies.new(3)
    Expect.value(allergies.allergicTo("eggs")).toEqual(true)
  }

  skip.test("testing for eggs allergy -> allergic to something, but not eggs") {
    var allergies = Allergies.new(2)
    Expect.value(allergies.allergicTo("eggs")).toEqual(false)
  }

  skip.test("testing for eggs allergy -> allergic to everything") {
    var allergies = Allergies.new(255)
    Expect.value(allergies.allergicTo("eggs")).toEqual(true)
  }

  skip.test("testing for peanuts allergy -> not allergic to anything") {
    var allergies = Allergies.new(0)
    Expect.value(allergies.allergicTo("peanuts")).toEqual(false)
  }

  skip.test("testing for peanuts allergy -> allergic only to peanuts") {
    var allergies = Allergies.new(2)
    Expect.value(allergies.allergicTo("peanuts")).toEqual(true)
  }

  skip.test("testing for peanuts allergy -> allergic to peanuts and something else") {
    var allergies = Allergies.new(7)
    Expect.value(allergies.allergicTo("peanuts")).toEqual(true)
  }

  skip.test("testing for peanuts allergy -> allergic to something, but not peanuts") {
    var allergies = Allergies.new(5)
    Expect.value(allergies.allergicTo("peanuts")).toEqual(false)
  }

  skip.test("testing for peanuts allergy -> allergic to everything") {
    var allergies = Allergies.new(255)
    Expect.value(allergies.allergicTo("peanuts")).toEqual(true)
  }

  skip.test("testing for shellfish allergy -> not allergic to anything") {
    var allergies = Allergies.new(0)
    Expect.value(allergies.allergicTo("shellfish")).toEqual(false)
  }

  skip.test("testing for shellfish allergy -> allergic only to shellfish") {
    var allergies = Allergies.new(4)
    Expect.value(allergies.allergicTo("shellfish")).toEqual(true)
  }

  skip.test("testing for shellfish allergy -> allergic to shellfish and something else") {
    var allergies = Allergies.new(14)
    Expect.value(allergies.allergicTo("shellfish")).toEqual(true)
  }

  skip.test("testing for shellfish allergy -> allergic to something, but not shellfish") {
    var allergies = Allergies.new(10)
    Expect.value(allergies.allergicTo("shellfish")).toEqual(false)
  }

  skip.test("testing for shellfish allergy -> allergic to everything") {
    var allergies = Allergies.new(255)
    Expect.value(allergies.allergicTo("shellfish")).toEqual(true)
  }

  skip.test("testing for strawberries allergy -> not allergic to anything") {
    var allergies = Allergies.new(0)
    Expect.value(allergies.allergicTo("strawberries")).toEqual(false)
  }

  skip.test("testing for strawberries allergy -> allergic only to strawberries") {
    var allergies = Allergies.new(8)
    Expect.value(allergies.allergicTo("strawberries")).toEqual(true)
  }

  skip.test("testing for strawberries allergy -> allergic to strawberries and something else") {
    var allergies = Allergies.new(28)
    Expect.value(allergies.allergicTo("strawberries")).toEqual(true)
  }

  skip.test("testing for strawberries allergy -> allergic to something, but not strawberries") {
    var allergies = Allergies.new(20)
    Expect.value(allergies.allergicTo("strawberries")).toEqual(false)
  }

  skip.test("testing for strawberries allergy -> allergic to everything") {
    var allergies = Allergies.new(255)
    Expect.value(allergies.allergicTo("strawberries")).toEqual(true)
  }

  skip.test("testing for tomatoes allergy -> not allergic to anything") {
    var allergies = Allergies.new(0)
    Expect.value(allergies.allergicTo("tomatoes")).toEqual(false)
  }

  skip.test("testing for tomatoes allergy -> allergic only to tomatoes") {
    var allergies = Allergies.new(16)
    Expect.value(allergies.allergicTo("tomatoes")).toEqual(true)
  }

  skip.test("testing for tomatoes allergy -> allergic to tomatoes and something else") {
    var allergies = Allergies.new(56)
    Expect.value(allergies.allergicTo("tomatoes")).toEqual(true)
  }

  skip.test("testing for tomatoes allergy -> allergic to something, but not tomatoes") {
    var allergies = Allergies.new(40)
    Expect.value(allergies.allergicTo("tomatoes")).toEqual(false)
  }

  skip.test("testing for tomatoes allergy -> allergic to everything") {
    var allergies = Allergies.new(255)
    Expect.value(allergies.allergicTo("tomatoes")).toEqual(true)
  }

  skip.test("testing for chocolate allergy -> not allergic to anything") {
    var allergies = Allergies.new(0)
    Expect.value(allergies.allergicTo("chocolate")).toEqual(false)
  }

  skip.test("testing for chocolate allergy -> allergic only to chocolate") {
    var allergies = Allergies.new(32)
    Expect.value(allergies.allergicTo("chocolate")).toEqual(true)
  }

  skip.test("testing for chocolate allergy -> allergic to chocolate and something else") {
    var allergies = Allergies.new(112)
    Expect.value(allergies.allergicTo("chocolate")).toEqual(true)
  }

  skip.test("testing for chocolate allergy -> allergic to something, but not chocolate") {
    var allergies = Allergies.new(80)
    Expect.value(allergies.allergicTo("chocolate")).toEqual(false)
  }

  skip.test("testing for chocolate allergy -> allergic to everything") {
    var allergies = Allergies.new(255)
    Expect.value(allergies.allergicTo("chocolate")).toEqual(true)
  }

  skip.test("testing for pollen allergy -> not allergic to anything") {
    var allergies = Allergies.new(0)
    Expect.value(allergies.allergicTo("pollen")).toEqual(false)
  }

  skip.test("testing for pollen allergy -> allergic only to pollen") {
    var allergies = Allergies.new(64)
    Expect.value(allergies.allergicTo("pollen")).toEqual(true)
  }

  skip.test("testing for pollen allergy -> allergic to pollen and something else") {
    var allergies = Allergies.new(224)
    Expect.value(allergies.allergicTo("pollen")).toEqual(true)
  }

  skip.test("testing for pollen allergy -> allergic to something, but not pollen") {
    var allergies = Allergies.new(160)
    Expect.value(allergies.allergicTo("pollen")).toEqual(false)
  }

  skip.test("testing for pollen allergy -> allergic to everything") {
    var allergies = Allergies.new(255)
    Expect.value(allergies.allergicTo("pollen")).toEqual(true)
  }

  skip.test("testing for cats allergy -> not allergic to anything") {
    var allergies = Allergies.new(0)
    Expect.value(allergies.allergicTo("cats")).toEqual(false)
  }

  skip.test("testing for cats allergy -> allergic only to cats") {
    var allergies = Allergies.new(128)
    Expect.value(allergies.allergicTo("cats")).toEqual(true)
  }

  skip.test("testing for cats allergy -> allergic to cats and something else") {
    var allergies = Allergies.new(192)
    Expect.value(allergies.allergicTo("cats")).toEqual(true)
  }

  skip.test("testing for cats allergy -> allergic to something, but not cats") {
    var allergies = Allergies.new(64)
    Expect.value(allergies.allergicTo("cats")).toEqual(false)
  }

  skip.test("testing for cats allergy -> allergic to everything") {
    var allergies = Allergies.new(255)
    Expect.value(allergies.allergicTo("cats")).toEqual(true)
  }

  skip.test("list when: -> no allergies") {
    var allergies = Allergies.new(0)
    Expect.value(allergies.list()).toIncludeSameItemsAs([])
  }

  skip.test("list when: -> just eggs") {
    var allergies = Allergies.new(1)
    Expect.value(allergies.list()).toIncludeSameItemsAs(["eggs"])
  }

  skip.test("list when: -> just peanuts") {
    var allergies = Allergies.new(2)
    Expect.value(allergies.list()).toIncludeSameItemsAs(["peanuts"])
  }

  skip.test("list when: -> just strawberries") {
    var allergies = Allergies.new(8)
    Expect.value(allergies.list()).toIncludeSameItemsAs(["strawberries"])
  }

  skip.test("list when: -> eggs and peanuts") {
    var allergies = Allergies.new(3)
    Expect.value(allergies.list()).toIncludeSameItemsAs(["eggs", "peanuts"])
  }

  skip.test("list when: -> more than eggs but not peanuts") {
    var allergies = Allergies.new(5)
    Expect.value(allergies.list()).toIncludeSameItemsAs(["eggs", "shellfish"])
  }

  skip.test("list when: -> lots of stuff") {
    var allergies = Allergies.new(248)
    Expect.value(allergies.list()).toIncludeSameItemsAs(["strawberries", "tomatoes", "chocolate", "pollen", "cats"])
  }

  skip.test("list when: -> everything") {
    var allergies = Allergies.new(255)
    Expect.value(allergies.list()).toIncludeSameItemsAs(["eggs", "peanuts", "shellfish", "strawberries", "tomatoes", "chocolate", "pollen", "cats"])
  }

  skip.test("list when: -> no allergen score parts") {
    var allergies = Allergies.new(509)
    Expect.value(allergies.list()).toIncludeSameItemsAs(["eggs", "shellfish", "strawberries", "tomatoes", "chocolate", "pollen", "cats"])
  }

  skip.test("list when: -> no allergen score parts without highest valid score") {
    var allergies = Allergies.new(257)
    Expect.value(allergies.list()).toIncludeSameItemsAs(["eggs"])
  }

  skip.test("not allergic to random things") {
    var allergies = Allergies.new(255)
    Expect.value(allergies.allergicTo("pankcakes")).toEqual(false)
    Expect.value(allergies.allergicTo("mushrooms")).toEqual(false)
    Expect.value(allergies.allergicTo("water")).toEqual(false)
    Expect.value(allergies.allergicTo("milk")).toEqual(false)
    Expect.value(allergies.allergicTo("candy")).toEqual(false)
  }
}
