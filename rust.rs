// Rust learning playground
// Run: rustc rust.rs && ./rust

#[derive(Debug)]
struct Account {
    owner: String,
    balance: f64,
}

impl Account {
    fn deposit(&mut self, amount: f64) {
        if amount > 0.0 {
            self.balance += amount;
        }
    }
}

fn add(numbers: &[i32]) -> i32 {
    numbers.iter().sum()
}

fn main() {
    println!("--- Variables and ownership ---");
    let name = String::from("Ada");
    let score: i32 = 87;
    println!("{name} scored {score}");

    let fruits = vec!["apple", "banana", "mango"];
    for (index, fruit) in fruits.iter().enumerate() {
        println!("{index}: {fruit}");
    }

    let doubled: Vec<i32> = (1..=5).map(|number| number * 2).collect();
    println!("iterators: {doubled:?}");
    println!("sum: {}", add(&[1, 2, 3, 4]));

    let mut account = Account { owner: String::from("Sam"), balance: 100.0 };
    account.deposit(25.0);
    println!("{account:?}");
    println!("owner: {}", account.owner);
}

// Exercises: return Result from a withdrawal, use an enum, and read a file.
