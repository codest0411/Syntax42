use strict;
use warnings;

sub fib {
    my ($n) = @_;
    my ($a, $b) = (0, 1);
    ($a, $b) = ($b, $a + $b) for 1 .. $n;
    return $a;
}

sub is_prime {
    my ($n) = @_;
    return 0 if $n < 2;
    for (my $d = 2; $d * $d <= $n; $d++) { return 0 if $n % $d == 0; }
    return 1;
}

sub is_palindrome { my ($s) = @_; return $s eq reverse($s); }
sub factorial { my ($n) = @_; my $r = 1; $r *= $_ for 2 .. $n; return $r; }
sub bin_to_dec { return oct('0b' . $_[0]); }
sub sort_nums { return sort { $a <=> $b } @_; }

sub gcd {
    my ($a, $b) = @_;
    ($a, $b) = ($b, $a % $b) while $b;
    return $a;
}

sub guess_check {
    my ($g, $t) = @_;
    return $g < $t ? 'higher' : $g > $t ? 'lower' : 'correct';
}

sub min_max {
    my @s = sort_nums(@_);
    return ($s[0], $s[-1]);
}

sub char_freq {
    my %f;
    $f{$_}++ for split //, $_[0];
    return \%f;
}

sub c_to_f { return $_[0] * 9 / 5 + 32; }
sub f_to_c { return ($_[0] - 32) * 5 / 9; }
sub even_or_odd { return $_[0] % 2 == 0 ? 'even' : 'odd'; }

sub calc {
    my ($a, $b, $op) = @_;
    return $op eq '+' ? $a + $b : $op eq '-' ? $a - $b : $op eq '*' ? $a * $b : $b ? $a / $b : undef;
}

my @nums = (9, 2, 7, 4, 1);
my ($lo, $hi) = min_max(@nums);
my $freq = char_freq('syntax42');
print "score=", 6 * 7, " fib=", fib(10), " prime=", is_prime(29), "\n";
print "pal=", (is_palindrome('radar') ? 'true' : 'false'), " fact=", factorial(6), " rev=", scalar(reverse('perl42')), "\n";
print "bin=", bin_to_dec('101010'), " sorted=", join(',', sort_nums(@nums)), " gcd=", gcd(48, 18), "\n";
print "guess=", guess_check(40, 42), " min=$lo max=$hi freq_4=", $freq->{4}, "\n";
print "c2f=", c_to_f(100), " f2c=", f_to_c(212), " parity=", even_or_odd(42), " calc=", calc(21, 2, '*'), "\n";
