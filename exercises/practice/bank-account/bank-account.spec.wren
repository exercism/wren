import "./bank-account" for BankAccount
import "wren-testie/testie" for Testie, Expect

Testie.test("Bank account") { |do, skip|
  do.test("Newly opened account has zero balance") {
    var account = BankAccount.new()
    account.open()
    Expect.value(account.balance).toEqual(0)
  }

  skip.test("Single deposit") {
    var account = BankAccount.new()
    account.open()
    account.deposit(100)
    Expect.value(account.balance).toEqual(100)
  }

  skip.test("Multiple deposits") {
    var account = BankAccount.new()
    account.open()
    account.deposit(100)
    account.deposit(50)
    Expect.value(account.balance).toEqual(150)
  }

  skip.test("Withdraw once") {
    var account = BankAccount.new()
    account.open()
    account.deposit(100)
    account.withdraw(75)
    Expect.value(account.balance).toEqual(25)
  }

  skip.test("Withdraw twice") {
    var account = BankAccount.new()
    account.open()
    account.deposit(100)
    account.withdraw(80)
    account.withdraw(20)
    Expect.value(account.balance).toEqual(0)
  }

  skip.test("Can do multiple operations sequentially") {
    var account = BankAccount.new()
    account.open()
    account.deposit(100)
    account.deposit(110)
    account.withdraw(200)
    account.deposit(60)
    account.withdraw(50)
    Expect.value(account.balance).toEqual(20)
  }

  skip.test("Cannot check balance of closed account") {
    var account = BankAccount.new()
    account.open()
    account.close()
    Expect.that {
      account.balance
    }.abortsWith("Bank account error")
  }

  skip.test("Cannot deposit into closed account") {
    var account = BankAccount.new()
    account.open()
    account.close()
    Expect.that {
      account.deposit(50)
    }.abortsWith("Bank account error")
  }

  skip.test("Cannot deposit into unopened account") {
    var account = BankAccount.new()
    Expect.that {
      account.deposit(50)
    }.abortsWith("Bank account error")
  }

  skip.test("Cannot withdraw from closed account") {
    var account = BankAccount.new()
    account.open()
    account.close()
    Expect.that {
      account.withdraw(50)
    }.abortsWith("Bank account error")
  }

  skip.test("Cannot close an account that was not opened") {
    var account = BankAccount.new()
    Expect.that {
      account.close()
    }.abortsWith("Bank account error")
  }

  skip.test("Cannot open an already opened account") {
    var account = BankAccount.new()
    account.open()
    Expect.that {
      account.open()
    }.abortsWith("Bank account error")
  }

  skip.test("Reopened account does not retain balance") {
    var account = BankAccount.new()
    account.open()
    account.deposit(50)
    account.close()
    account.open()
    Expect.value(account.balance).toEqual(0)
  }

  skip.test("Cannot withdraw more than deposited") {
    var account = BankAccount.new()
    account.open()
    account.deposit(25)
    Expect.that {
      account.withdraw(50)
    }.abortsWith("Bank account error")
  }

  skip.test("Cannot withdraw negative") {
    var account = BankAccount.new()
    account.open()
    account.deposit(100)
    Expect.that {
      account.withdraw(-50)
    }.abortsWith("Bank account error")
  }

  skip.test("Cannot deposit negative") {
    var account = BankAccount.new()
    account.open()
    Expect.that {
      account.deposit(-50)
    }.abortsWith("Bank account error")
  }
}
