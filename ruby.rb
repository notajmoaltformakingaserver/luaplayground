#!/usr/bin/env ruby
# Ruby learning playground
# Run: ruby ruby.rb

def heading(title)
  puts "\n--- #{title} ---"
end

heading('Variables and collections')
name = 'Ada'
score = 87
puts "#{name} scored #{score}"
fruits = %w[apple banana mango]
fruits << 'pear'
puts fruits.map(&:upcase).join(', ')
puts fruits.select { |fruit| fruit.length > 5 }

person = { name: 'Grace', age: 28, skills: %w[math coding] }
p person
person.each { |key, value| puts "#{key} = #{value}" }

heading('Methods, blocks, and classes')
def add(*numbers)
  numbers.sum
end
puts "sum: #{add(1, 2, 3, 4)}"

class Account
  attr_reader :owner, :balance

  def initialize(owner, balance = 0)
    @owner = owner
    @balance = balance
  end

  def deposit(amount)
    raise ArgumentError, 'amount must be positive' unless amount.positive?
    @balance += amount
  end
end

account = Account.new('Sam', 100)
account.deposit(25)
puts "#{account.owner} has $#{account.balance}"

begin
  raise 'example error'
rescue StandardError => error
  puts "handled: #{error.message}"
end

# Exercises: create a Todo class, read a file, and build a command-line option.
