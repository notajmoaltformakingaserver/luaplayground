// TypeScript learning playground
// Run with a TypeScript runner such as: npx tsx typescript.ts

type User = {
  name: string;
  age: number;
  skills: string[];
};

const heading = (title: string): void => console.log(`\n--- ${title} ---`);

function greet(user: User, punctuation = '!'): string {
  return `Hello, ${user.name}${punctuation}`;
}

function first<T>(items: T[]): T | undefined {
  return items[0];
}

interface Printable {
  print(): string;
}

class Account implements Printable {
  constructor(public owner: string, private balance = 0) {}

  deposit(amount: number): void {
    if (amount <= 0) throw new Error('amount must be positive');
    this.balance += amount;
  }

  print(): string {
    return `${this.owner}: $${this.balance.toFixed(2)}`;
  }
}

function main(): void {
  heading('Types and functions');
  const user: User = { name: 'Ada', age: 36, skills: ['math', 'coding'] };
  console.log(greet(user));
  console.log('generic:', first<number>([10, 20, 30]));

  heading('Classes');
  const account = new Account('Sam', 100);
  account.deposit(25);
  console.log(account.print());

  heading('Union types');
  const result: string | number = Math.random() > 0.5 ? 'success' : 200;
  console.log(result);
}

main();

// Exercises: add an optional property, create an enum, and type a Todo list.
