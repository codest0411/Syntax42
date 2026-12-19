LET $score = 6 * 7;

DEFINE FUNCTION fn::fib($n: int) {
    LET $seq = [0, 1];
    FOR $i IN 2..$n {
        LET $len = array::len($seq);
        $seq = array::append($seq, $seq[$len - 1] + $seq[$len - 2]);
    };
    RETURN array::slice($seq, 0, $n);
};

DEFINE FUNCTION fn::is_prime($n: int) {
    IF $n < 2 { RETURN false; };
    FOR $d IN 2..math::floor(math::sqrt($n)) {
        IF $n % $d == 0 { RETURN false; };
    };
    RETURN true;
};

DEFINE FUNCTION fn::is_palindrome($s: string) {
    LET $clean = string::lowercase($s);
    RETURN $clean == string::reverse($clean);
};

DEFINE FUNCTION fn::factorial($n: int) {
    LET $acc = 1;
    FOR $i IN 2..=$n { $acc = $acc * $i; };
    RETURN $acc;
};

DEFINE FUNCTION fn::bin_to_dec($bits: string) {
    LET $acc = 0;
    FOR $c IN string::split($bits, '') {
        $acc = $acc * 2 + (IF $c == '1' { 1 } ELSE { 0 });
    };
    RETURN $acc;
};

DEFINE FUNCTION fn::gcd($a: int, $b: int) {
    RETURN IF $b == 0 { $a } ELSE { fn::gcd($b, $a % $b) };
};

DEFINE FUNCTION fn::guess_check($guess: int, $secret: int) {
    RETURN IF $guess < $secret { 'higher' }
        ELSE IF $guess > $secret { 'lower' }
        ELSE { 'correct' };
};

DEFINE FUNCTION fn::calc($a: float, $op: string, $b: float) {
    RETURN IF $op == '+' { $a + $b }
        ELSE IF $op == '-' { $a - $b }
        ELSE IF $op == '*' { $a * $b }
        ELSE IF $op == '/' AND $b != 0 { $a / $b }
        ELSE { NONE };
};

LET $nums = [5, 1, 9, 3, 7, 2];
RETURN {
    score: $score,
    fib: fn::fib(8),
    prime: fn::is_prime(29),
    palindrome: fn::is_palindrome('RaceCar'),
    factorial: fn::factorial(6),
    reversed: string::reverse('syntax42'),
    decimal: fn::bin_to_dec('101010'),
    sorted: array::sort($nums),
    gcd: fn::gcd(42, 30),
    guess: fn::guess_check(35, $score),
    min_max: [math::min($nums), math::max($nums)],
    temp_f: 100 * 9.0 / 5.0 + 32.0,
    parity: IF $score % 2 == 0 { 'even' } ELSE { 'odd' },
    calc: fn::calc(84, '/', 2)
};
