#!/usr/bin/env perl
# Perl learning playground
# Run: perl perl.pl

use strict;
use warnings;
use feature 'say';

say "--- Variables and arrays ---";
my $name = 'Ada';
my $score = 87;
say "$name scored $score";
my @fruits = ('apple', 'banana', 'mango');
push @fruits, 'pear';
say join(', ', @fruits);
for my $index (0 .. $#fruits) {
    say "$index: $fruits[$index]";
}

say "--- Hashes and functions ---";
my %person = (name => 'Grace', city => 'London');
say "$person{name} lives in $person{city}";
for my $key (keys %person) {
    say "$key = $person{$key}";
}

sub add {
    my ($left, $right) = @_;
    return $left + $right;
}
say 'sum: ', add(7, 5);

sub is_even {
    my ($number) = @_;
    return $number % 2 == 0;
}
say '8 is even' if is_even(8);

# Exercises: count words, read a file, and write a Todo package.
