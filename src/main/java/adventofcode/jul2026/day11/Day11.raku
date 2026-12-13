sub applies(Int $value, Str $comparison, Int $threshold) {
    given $comparison {
        when '<' { $value < $threshold }
        when '>' { $value > $threshold }
        default  { True }
    }
}

sub MAIN(Str $input = $?FILE.IO.sibling('Day11.txt').Str) {
    my @instructions;
    for $input.IO.lines.kv -> $index, $line {
        die "$input:{ $index + 1 }: invalid instruction" unless $line ~~ /^ 'acc = '
            [ 'acc + ' $<addition>=('-'? \d+) | $<reflection>=('-'? \d+) ' - acc' ]
            [ ' if acc ' $<comparison>=('<' | '>') ' ' $<threshold>=('-'? \d+) ]? $/;

        @instructions.push: [
            ($<addition> // $<reflection>).Int,
            $<addition>.defined ?? 1 !! -1,
            ($<comparison> // '').Str,
            ($<threshold> // 0).Int,
        ];
    }

    my $target = 2026;
    my $accumulator = $target;
    my $bound = $target + [+] @instructions.map({ .[0].abs });
    my @events = [-$bound, 1], [$bound + 1, -1];

    for @instructions -> ($operand, $sign, $comparison, $threshold) {
        if applies($accumulator, $comparison, $threshold) {
            $accumulator = $sign * $accumulator + $operand;
        }

        my $shift = $operand + ($sign == -1 ?? 1 !! 0);
        my $moved = 0;
        my @next;
        for @events -> ($edge, $change) {
            if applies($edge, $comparison, $threshold) {
                $moved += $change;
                @next.push: [$sign * $edge + $shift, $sign * $change];
            } else {
                @next.push: [$edge, $change];
            }
        }

        if $moved != 0 {
            my $cut = $threshold + ($comparison eq '>' ?? 1 !! 0);
            @next.push: [$cut, $moved], [$sign * $cut + $shift, -$sign * $moved];
        }
        @events = @next;
    }

    say $accumulator;
    say [+] @events.grep({ .[0] <= $target }).map({ .[1] });
}
