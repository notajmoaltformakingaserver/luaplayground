// JavaScript learning playground
// Run: node javascript.js

'use strict';

const heading = (title) => console.log(`\n--- ${title} ---`);

function basics() {
  heading('Variables and values');
  const name = 'Ada';
  let score = 87;
  const learning = true;
  console.log(name, score, learning, null);
  console.log('template literal:', `${name} scored ${score}`);
  console.log('math:', 7 + 2, 7 ** 2, 7 % 2);
  console.log('strict equality:', 5 === '5', 5 !== '5');
}

function collections() {
  heading('Arrays and objects');
  const fruits = ['apple', 'banana', 'mango'];
  fruits.push('pear');
  console.log(fruits, fruits[0], fruits.length);
  console.log('map:', fruits.map((fruit) => fruit.toUpperCase()));
  console.log('filter:', fruits.filter((fruit) => fruit.length > 5));

  const person = { name: 'Grace', age: 28, skills: ['math', 'coding'] };
  person.city = 'London';
  console.log(person.name, person?.address ?? 'unknown');
  for (const [key, value] of Object.entries(person)) console.log(key, value);
}

async function functionsAndPromises() {
  heading('Functions and async code');
  const add = (a, b) => a + b;
  console.log('arrow function:', add(2, 3));

  const wait = (milliseconds) => new Promise((resolve) => setTimeout(resolve, milliseconds));
  await wait(10);
  console.log('promise completed');

  try {
    throw new Error('example error');
  } catch (error) {
    console.log('handled:', error.message);
  }
}

function main() {
  basics();
  collections();
  return functionsAndPromises();
}

main().catch(console.error);

// Exercises: build a counter, fetch JSON, create a class, and make a small CLI.
