use v6;

sub fib(Int $n --> Int) {
    my ($a, $b) = (0, 1);
    ($a, $b) = ($b, $a + $b) for ^$n;
    return $a;
}

sub is-pal(Str $s --> Bool) { $s eq $s.flip }
sub fact(Int $n --> Int) { [*] 1..$n }
sub bin-to-dec(Str $b --> Int) { $b.parse-base(2) }
sub guess-check(Int $g, Int $t --> Str) { $g < $t ?? 'higher' !! $g > $t ?? 'lower' !! 'correct' }
sub c-to-f(Real $c --> Real) { $c * 9 / 5 + 32 }
sub f-to-c(Real $f --> Real) { ($f - 32) * 5 / 9 }
sub even-or-odd(Int $n --> Str) { $n %% 2 ?? 'even' !! 'odd' }

sub calc(Real $a, Real $b, Str $op --> Real) {
    given $op {
        when '+' { $a + $b }
        when '-' { $a - $b }
        when '*' { $a * $b }
        when '/' { $b != 0 ?? $a / $b !! NaN }
    }
}

my @nums = 9, 2, 7, 4, 1;
my ($lo, $hi) = @nums.minmax.bounds;
my %freq = 'syntax42'.comb.Bag;

say "score={6 * 7} fib={fib(10)} prime={29.is-prime} pal={is-pal('radar')}";
say "fact={fact(6)} rev={'raku42'.flip} bin={bin-to-dec('101010')} sorted={@nums.sort.join(',')}";
say "gcd={48 gcd 18} guess={guess-check(40, 42)} min=$lo max=$hi freq4={%freq<4>}";
say "c2f={c-to-f(100)} f2c={f-to-c(212)} parity={even-or-odd(42)} calc={calc(21, 2, '*')}";
