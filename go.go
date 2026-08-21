// Go learning playground
// Run: go run go.go
package main

import "fmt"

type Account struct {
	Owner   string
	Balance float64
}

func (a *Account) Deposit(amount float64) {
	if amount > 0 {
		a.Balance += amount
	}
}

func add(numbers ...int) int {
	total := 0
	for _, number := range numbers {
		total += number
	}
	return total
}

func main() {
	fmt.Println("--- Variables and loops ---")
	name := "Ada"
	score := 87
	fmt.Println(name, score)
	for number := 1; number <= 5; number++ {
		fmt.Println("number:", number)
	}

	fmt.Println("--- Slices and maps ---")
	fruits := []string{"apple", "banana", "mango"}
	fruits = append(fruits, "pear")
	for index, fruit := range fruits {
		fmt.Println(index, fruit)
	}
	person := map[string]string{"name": "Grace", "city": "London"}
	fmt.Println(person["name"])

	fmt.Println("--- Functions and structs ---")
	fmt.Println("sum:", add(1, 2, 3, 4))
	account := Account{Owner: "Sam", Balance: 100}
	account.Deposit(25)
	fmt.Printf("%s has $%.2f\n", account.Owner, account.Balance)
}

// Exercises: return an error from Withdraw, read a JSON file, and add a goroutine.
