use strict;
use warnings;
use integer;
use FindBin qw($Bin);

sub password {
    my ($text, $start, $length) = @_;
    my $seed_length = length($text);
    die "Seed is too short for the extension rule\n"
        if $seed_length == 1 && $start + $length - 1 > 2;
    my $result = '';
    for my $position ($start - 1 .. $start + $length - 2) {
        my $index = $position;
        while ($index >= $seed_length) {
            my $distance = $index - $seed_length + 1;
            my $step = int(sqrt(2 * $distance));
            $step++ while $step * ($step + 1) / 2 < $distance;
            $step-- while ($step - 1) * $step / 2 >= $distance;
            my $previous_length = $seed_length + $step * ($step - 1) / 2;
            $index = 2 * $step - 2 - ($index - $previous_length);
        }
        $result .= substr($text, $index, 1);
    }
    return $result;
}

if (@ARGV && $ARGV[0] eq '--test') {
    require Test::More;
    Test::More::is(password('abcde', 60, 8), 'dceacbed', 'Puzzle example');
    Test::More::is(password('abcde', 100000000000060, 8), 'edebcaac', 'Part two example');
    Test::More::is(password('ab', 1, 2), 'ab', 'Password within seed');
    Test::More::is(password('abcde', 1, 19), 'abcdeacbedccaedebca', 'Multiple steps');
    for my $seed ('ab', 'abcde', 'rqfdhsgw') {
        my $expanded = $seed;
        for my $step (1 .. 100) {
            $expanded .= reverse substr($expanded, $step - 1, $step);
        }
        Test::More::is(password($seed, 1, length($expanded)), $expanded,
            "All positions through 100 steps: $seed");
    }
    Test::More::done_testing();
    exit;
}

my $path = $ARGV[0] // "$Bin/Day8.txt";
open my $file, '<', $path or die "Cannot read $path: $!\n";
my $input = do { local $/; <$file> } // '';
close $file or die "Cannot close $path: $!\n";
my ($seed, $start, $length) = $input =~
    /\ASeed: ([a-z]+)\s+Password start: ([1-9][0-9]*)\s+Password length: ([1-9][0-9]*)\s*\z/;
die "Invalid or empty input: $path\n" unless defined $seed;
print password($seed, $start, $length), "\n";
print password($seed, $start + 100000000000000, $length), "\n";
