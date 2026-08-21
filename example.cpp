// C++ learning playground
// Compile and run: c++ -std=c++17 -Wall -Wextra example.cpp -o example && ./example
#include <iostream>
#include <string>
#include <vector>

class Account {
public:
    Account(std::string owner, double balance) : owner_(std::move(owner)), balance_(balance) {}
    void deposit(double amount) { if (amount > 0) balance_ += amount; }
    void print() const { std::cout << owner_ << " has $" << balance_ << '\n'; }
private:
    std::string owner_;
    double balance_;
};

int main() {
    std::cout << "--- Vectors and range loops ---\n";
    std::vector<std::string> fruits{"apple", "banana", "mango"};
    fruits.push_back("pear");
    for (const auto& fruit : fruits) std::cout << fruit << '\n';

    auto square = [](int number) { return number * number; };
    std::cout << "lambda: " << square(5) << '\n';
    Account account{"Sam", 100};
    account.deposit(25);
    account.print();
}

// Exercises: use std::map, add exception handling, and build a Todo class.
