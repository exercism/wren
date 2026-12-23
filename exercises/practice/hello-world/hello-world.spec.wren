import "./hello-world" for Hello
import "wren-testie/testie" for Testie, Expect

Testie.test("Hello World") { |do, skip|
  do.test("Say Hi!") {
    Expect.value(Hello.world()).toEqual("Hello, World!")
  }
}
