$title Syntax42 Mathematical Challenge Suite

Sets
    k   'Fibonacci indices' / k0*k10 /
    n   'Sample array indices' / n1*n5 /
    p   'Prime candidates' / p2*p30 /
;

Scalar
    answer42    '6 * 7'
    fact6       '6!'
    celsius     / 20 /
    fahrenheit
    isEven42
    gcdRes
;

Parameters
    fib(k)      'Fibonacci sequence'
    arr(n)      'Sample values' / n1 42, n2 7, n3 19, n4 3, n5 25 /
    isPrime(p)  '1 if prime, 0 otherwise'
    arrMin, arrMax
;

answer42 = 6 * 7;

fib('k0') = 0;
fib('k1') = 1;
loop(k$(ord(k) > 2),
    fib(k) = fib(k-1) + fib(k-2);
);

fact6 = prod(n, ord(n) + 1);
arrMin = smin(n, arr(n));
arrMax = smax(n, arr(n));
fahrenheit = celsius * 9 / 5 + 32;
isEven42 = 1$(mod(answer42, 2) = 0);

Scalar a / 84 /, b / 30 /, t;
while(b > 0,
    t = mod(a, b);
    a = b;
    b = t;
);
gcdRes = a;

Display answer42, fib, fact6, arrMin, arrMax, fahrenheit, isEven42, gcdRes;
