<?php
// PHP learning playground
// Run: php php.php

declare(strict_types=1);

function heading(string $title): void
{
    echo "\n--- {$title} ---\n";
}

function add(int ...$numbers): int
{
    return array_sum($numbers);
}

class Account
{
    public function __construct(
        public string $owner,
        private float $balance = 0.0,
    ) {}

    public function deposit(float $amount): void
    {
        if ($amount <= 0) {
            throw new InvalidArgumentException('amount must be positive');
        }
        $this->balance += $amount;
    }

    public function summary(): string
    {
        return sprintf('%s has $%.2f', $this->owner, $this->balance);
    }
}

heading('Variables and arrays');
$name = 'Ada';
$score = 87;
echo "$name scored $score\n";
$fruits = ['apple', 'banana', 'mango'];
$fruits[] = 'pear';
foreach ($fruits as $index => $fruit) {
    echo "{$index}: {$fruit}\n";
}

$person = ['name' => 'Grace', 'city' => 'London'];
echo "{$person['name']} lives in {$person['city']}\n";

heading('Functions, classes, and errors');
echo 'sum: ' . add(1, 2, 3, 4) . "\n";
$account = new Account('Sam', 100);
$account->deposit(25);
echo $account->summary() . "\n";

try {
    throw new RuntimeException('example error');
} catch (RuntimeException $error) {
    echo "handled: {$error->getMessage()}\n";
}

// Exercises: read JSON, create a Todo class, and add command-line arguments.
