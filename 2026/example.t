use strict;
use warnings;

use Test::More;

my @parts = grep { -f "part$_.txt" && -s _ } (1, 2);
plan skip_all => 'No example answers in part1.txt or part2.txt' unless @parts;
plan tests => scalar @parts;

for my $part (@parts) {
    my $solver = "part$part.ys";
    my $answer = "part$part.txt";
    my $example = $ENV{"AOC_EXAMPLE$part"};
    open my $expected_file, '<', $answer or BAIL_OUT("Read $answer: $!");
    my $expected = do { local $/; <$expected_file> } // '';
    close $expected_file;
    chomp $expected;

    my $label = "$solver with $example - $expected";

    open my $output, '-|', $ENV{AOC_YS}, $solver, $example
        or BAIL_OUT("Run $solver: $!");
    my $actual = do { local $/; <$output> } // '';
    if (!close $output) {
        fail($label);
        diag("$solver failed with process status $?");
        next;
    }

    chomp $actual;
    is($actual, $expected, $label);
}
