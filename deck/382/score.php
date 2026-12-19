<?php
declare(strict_types=1);

function fib(int $n): int {
    [$a, $b] = [0, 1];
    for ($i = 0; $i < $n; $i++) [$a, $b] = [$b, $a + $b];
    return $a;
}

function isPrime(int $n): bool {
    if ($n < 2) return false;
    for ($d = 2; $d * $d <= $n; $d++) if ($n % $d === 0) return false;
    return true;
}

function isPalindrome(string $s): bool { return $s === strrev($s); }
function factorial(int $n): int { return $n <= 1 ? 1 : $n * factorial($n - 1); }
function binToDec(string $b): int { return bindec($b); }

function sortNums(array $a): array {
    sort($a);
    return $a;
}

function gcd(int $a, int $b): int { return $b === 0 ? $a : gcd($b, $a % $b); }
function guessCheck(int $g, int $t): string { return $g < $t ? 'higher' : ($g > $t ? 'lower' : 'correct'); }
function minMax(array $a): array { return [min($a), max($a)]; }
function charFreq(string $s): array { return array_count_values(str_split($s)); }
function cToF(float $c): float { return $c * 9 / 5 + 32; }
function fToC(float $f): float { return ($f - 32) * 5 / 9; }
function evenOrOdd(int $n): string { return $n % 2 === 0 ? 'even' : 'odd'; }

function calc(float $a, float $b, string $op): float {
    return match ($op) {
        '+' => $a + $b,
        '-' => $a - $b,
        '*' => $a * $b,
        '/' => $b != 0.0 ? $a / $b : NAN,
    };
}

$nums = [9, 2, 7, 4, 1];
[$lo, $hi] = minMax($nums);
echo 'score=' . (6 * 7) . ' fib=' . fib(10) . ' prime=' . (isPrime(29) ? 'true' : 'false') . PHP_EOL;
echo 'pal=' . (isPalindrome('radar') ? 'true' : 'false') . ' fact=' . factorial(6) . ' rev=' . strrev('php42') . PHP_EOL;
echo 'bin=' . binToDec('101010') . ' sort=' . implode(',', sortNums($nums)) . ' gcd=' . gcd(48, 18) . PHP_EOL;
echo 'guess=' . guessCheck(40, 42) . " min=$lo max=$hi freq=" . json_encode(charFreq('syntax42')) . PHP_EOL;
echo 'c2f=' . cToF(100) . ' f2c=' . fToC(212) . ' parity=' . evenOrOdd(42) . ' calc=' . calc(21, 2, '*') . PHP_EOL;
