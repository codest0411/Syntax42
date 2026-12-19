init()
{
    level.answer = 6 * 7;
    fib = fibonacci(8);
    prime = is_prime(29);
    pal = is_palindrome("racecar");
    fact = factorial(6);
    rev = reverse_str("Syntax42");
    dec = bin_to_dec("101010");
    sorted = sort_arr(array(42, 7, 19, 3, 25));
    g = gcd(84, 30);
    hint = guess_check(level.answer, 30);
    mm = min_max(sorted);
    freq = char_freq("syntax42");
    f = c_to_f(20.0);
    par = even_or_odd(level.answer);
    res = calc("*", 6, 7);
    iprintln("Syntax42=" + level.answer + " gcd=" + g + " res=" + res);
}

fibonacci(n)
{
    seq = []; a = 0; b = 1;
    for (i = 0; i < n; i++) {
        seq[seq.size] = a; nxt = a + b; a = b; b = nxt;
    }
    return seq;
}

is_prime(n)
{
    if (n < 2) return false;
    for (d = 2; d * d <= n; d++) {
        if (n % d == 0) return false;
    }
    return true;
}

reverse_str(s)
{
    out = "";
    for (i = s.size - 1; i >= 0; i--) out += s[i];
    return out;
}

is_palindrome(s) { return s == reverse_str(s); }

factorial(n)
{
    acc = 1;
    for (i = 2; i <= n; i++) acc *= i;
    return acc;
}

bin_to_dec(bits)
{
    acc = 0;
    for (i = 0; i < bits.size; i++) acc = acc * 2 + (bits[i] == "1" ? 1 : 0);
    return acc;
}

sort_arr(arr)
{
    for (i = 0; i < arr.size - 1; i++) {
        for (j = i + 1; j < arr.size; j++) {
            if (arr[j] < arr[i]) { t = arr[i]; arr[i] = arr[j]; arr[j] = t; }
        }
    }
    return arr;
}

gcd(a, b) { while (b != 0) { t = a % b; a = b; b = t; } return a; }

guess_check(secret, guess)
{
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
}

min_max(arr)
{
    lo = arr[0]; hi = arr[0];
    for (i = 1; i < arr.size; i++) {
        if (arr[i] < lo) lo = arr[i];
        if (arr[i] > hi) hi = arr[i];
    }
    return array(lo, hi);
}

char_freq(s)
{
    counts = [];
    for (i = 0; i < s.size; i++) {
        ch = s[i];
        if (!isdefined(counts[ch])) counts[ch] = 0;
        counts[ch]++;
    }
    return counts;
}

c_to_f(c) { return c * 9.0 / 5.0 + 32.0; }
f_to_c(f) { return (f - 32.0) * 5.0 / 9.0; }
even_or_odd(n) { return (n % 2 == 0) ? "even" : "odd"; }

calc(op, a, b)
{
    switch (op) {
        case "+": return a + b;
        case "-": return a - b;
        case "*": return a * b;
        case "/": return b != 0 ? a / b : 0;
    }
    return 0;
}
