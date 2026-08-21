#!/usr/bin/env python3
"""Python learning playground.

Run it with: python3 python.py
Run only the practical example with: python3 python.py --quick
"""

from __future__ import annotations

import argparse
import json
import math
import random
import re
import statistics
from dataclasses import dataclass
from pathlib import Path
from typing import Iterable, Iterator


RUN_ALL_EXAMPLES = True


def heading(title: str) -> None:
    print(f"\n--- {title} ---")


def basics() -> None:
    heading("Variables and values")
    name = "Ada"
    age = 36
    learning = True
    nothing = None

    print(name, age, learning, nothing)
    print(f"f-strings: {name} is {age} years old")
    print("math:", 7 + 2, 7 - 2, 7 * 2, 7 / 2, 7 // 2, 7**2, 7 % 2)
    print("comparisons:", age >= 18, name == "Ada", name != "Bob")
    print("types:", type(name).__name__, type(age).__name__, type(learning).__name__)


def strings() -> None:
    heading("Strings")
    text = "Python is readable and powerful"
    print(text.upper())
    print(text.lower())
    print(text[0:6], text[-8:])
    print("length:", len(text))
    print("replace:", text.replace("powerful", "fun"))
    print("split:", text.split())
    print("join:", "-".join(["one", "two", "three"]))

    email_text = "Contact ada@example.com on 2026-08-21"
    email = re.search(r"[\w.+-]+@[\w.-]+\.[a-zA-Z]+", email_text)
    date = re.search(r"(\d{4})-(\d{2})-(\d{2})", email_text)
    print("regular expression:", email.group(0) if email else "none")
    print("date groups:", date.groups() if date else "none")


def collections() -> None:
    heading("Lists, tuples, sets, and dictionaries")
    fruits = ["apple", "banana", "mango"]
    fruits.append("pear")
    fruits.remove("banana")
    print("list:", fruits, fruits[0], fruits[-1])

    coordinates = (51.5, -0.1)
    print("tuple:", coordinates)

    unique_numbers = {1, 2, 2, 3, 4}
    print("set:", unique_numbers, "contains 3:", 3 in unique_numbers)

    person = {"name": "Grace", "age": 28, "skills": ["math", "programming"]}
    person["city"] = "London"
    print("dictionary:", person["name"], person.get("missing", "default"))
    for key, value in person.items():
        print(f"  {key} = {value}")


def control_flow() -> None:
    heading("Conditions and loops")
    score = 87
    if score >= 90:
        grade = "A"
    elif score >= 80:
        grade = "B"
    else:
        grade = "Keep practicing"
    print("grade:", grade)

    for number in range(1, 6):
        print("for:", number)

    count = 3
    while count > 0:
        print("while:", count)
        count -= 1

    numbers = [1, 2, 3, 4, 5]
    even_squares = [number**2 for number in numbers if number % 2 == 0]
    print("comprehension:", even_squares)


def functions() -> None:
    heading("Functions, defaults, and decorators")

    def greet(person: str, punctuation: str = "!") -> str:
        return f"Hello, {person}{punctuation}"

    def add(*numbers: int) -> int:
        return sum(numbers)

    def describe(**details: str) -> str:
        return ", ".join(f"{key}={value}" for key, value in details.items())

    print(greet("Ada"))
    print(greet("Python", punctuation="."))
    print("args:", add(1, 2, 3, 4))
    print("kwargs:", describe(language="Python", level="beginner"))

    def announce(function):
        def wrapper(*args, **kwargs):
            print(f"calling {function.__name__}")
            result = function(*args, **kwargs)
            print(f"returned {result}")
            return result

        return wrapper

    @announce
    def square(number: int) -> int:
        return number * number

    square(5)


def iterators_and_generators() -> None:
    heading("Iterators and generators")

    def countdown(start: int) -> Iterator[int]:
        while start > 0:
            yield start
            start -= 1

    print("generator:", list(countdown(3)))
    print("enumerate:")
    for index, value in enumerate(["red", "green", "blue"], start=1):
        print(index, value)

    def double(values: Iterable[int]) -> Iterator[int]:
        for value in values:
            yield value * 2

    print("pipeline:", list(double(countdown(4))))


def classes_and_dataclasses() -> None:
    heading("Classes and dataclasses")

    @dataclass
    class Account:
        owner: str
        balance: float = 0.0

        def deposit(self, amount: float) -> None:
            if amount <= 0:
                raise ValueError("deposit must be positive")
            self.balance += amount

        def withdraw(self, amount: float) -> None:
            if not 0 < amount <= self.balance:
                raise ValueError("invalid withdrawal")
            self.balance -= amount

        def summary(self) -> str:
            return f"{self.owner} has ${self.balance:.2f}"

    account = Account("Sam", 100)
    account.deposit(25)
    account.withdraw(10)
    print(account)
    print(account.summary())



def errors_and_files() -> None:
    heading("Errors and files")
    try:
        result = 10 / 0
    except ZeroDivisionError as error:
        print("handled error:", error)
    else:
        print(result)
    finally:
        print("finally always runs")

    temporary_path = Path("python_demo_output.txt")
    temporary_path.write_text("Hello from Python!\n", encoding="utf-8")
    print("file contents:", temporary_path.read_text(encoding="utf-8").strip())
    temporary_path.unlink(missing_ok=True)

    data = {"language": "Python", "version": 3}
    encoded = json.dumps(data)
    print("JSON:", encoded)
    print("decoded:", json.loads(encoded)["language"])


def standard_library() -> None:
    heading("Standard library")
    print("math:", math.sqrt(81), math.floor(3.9), math.ceil(3.1))
    print("statistics:", statistics.mean([10, 20, 30]))
    print("random choice:", random.choice(["red", "green", "blue"]))
    print("path:", Path.cwd(), Path("python.py").suffix)


@dataclass
class Todo:
    text: str
    done: bool = False


def todo_demo() -> None:
    heading("Practical todo app")
    todos = [Todo("Learn variables"), Todo("Practice loops"), Todo("Build a script")]
    todos[0].done = True
    for index, todo in enumerate(todos, start=1):
        mark = "x" if todo.done else " "
        print(f"[{mark}] {index}. {todo.text}")


def main() -> None:
    parser = argparse.ArgumentParser(description="Python learning playground")
    parser.add_argument("--quick", action="store_true", help="run only the practical example")
    args = parser.parse_args()

    if args.quick:
        todo_demo()
        return

    basics()
    strings()
    collections()
    control_flow()
    functions()
    iterators_and_generators()
    classes_and_dataclasses()
    errors_and_files()
    standard_library()
    todo_demo()


if __name__ == "__main__":
    main()


# Exercises:
# 1. Write a function that checks whether a number is prime.
# 2. Count each word in a sentence with a dictionary.
# 3. Reverse a list without using reversed().
# 4. Add remove() and save/load methods to the Todo example.
# 5. Create a Rectangle class with area() and perimeter() methods.
# 6. Read a text file and print its longest line.
# 7. Build a command-line calculator with argparse.
# 8. Make a generator that yields Fibonacci numbers.
# 9. Split this file into a package with multiple modules.
