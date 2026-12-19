answer42() {
    return(6 * 7);
}

fibonacci(n) {
    auto a, b, nxt, i;
    a = 0; b = 1; i = 0;
    while (i < n) {
        nxt = a + b;
        a = b;
        b = nxt;
        i = i + 1;
    }
    return(a);
}

is_prime(n) {
    auto d;
    if (n < 2) return(0);
    d = 2;
    while (d * d <= n) {
        if (n % d == 0) return(0);
        d = d + 1;
    }
    return(1);
}

strlen_b(s) {
    auto i;
    i = 0;
    while (char(s, i) != '*e') i = i + 1;
    return(i);
}

reverse_str(s) {
    auto l, r, tmp;
    l = 0;
    r = strlen_b(s) - 1;
    while (l < r) {
        tmp = char(s, l);
        lchar(s, l, char(s, r));
        lchar(s, r, tmp);
        l = l + 1;
        r = r - 1;
    }
}

is_palindrome(s) {
    auto l, r;
    l = 0;
    r = strlen_b(s) - 1;
    while (l < r) {
        if (char(s, l) != char(s, r)) return(0);
        l = l + 1;
        r = r - 1;
    }
    return(1);
}

factorial(n) {
    auto acc, i;
    acc = 1; i = 2;
    while (i <= n) {
        acc = acc * i;
        i = i + 1;
    }
    return(acc);
}

bin_to_dec(bits) {
    auto val, i, ch;
    val = 0; i = 0;
    while ((ch = char(bits, i)) != '*e') {
        val = val * 2 + (ch == '1' ? 1 : 0);
        i = i + 1;
    }
    return(val);
}

sort_arr(v, n) {
    auto i, j, tmp;
    i = 0;
    while (i < n - 1) {
        j = 0;
        while (j < n - i - 1) {
            if (v[j] > v[j + 1]) {
                tmp = v[j]; v[j] = v[j + 1]; v[j + 1] = tmp;
            }
            j = j + 1;
        }
        i = i + 1;
    }
}

gcd(a, b) {
    auto t;
    while (b != 0) { t = a % b; a = b; b = t; }
    return(a);
}

guess_check(guess, target) {
    if (guess < target) return("higher");
    if (guess > target) return("lower");
    return("correct");
}

min_max(v, n, out) {
    auto i;
    out[0] = v[0]; out[1] = v[0];
    i = 1;
    while (i < n) {
        if (v[i] < out[0]) out[0] = v[i];
        if (v[i] > out[1]) out[1] = v[i];
        i = i + 1;
    }
}

char_freq(s, target) {
    auto i, ch, count;
    i = 0; count = 0;
    while ((ch = char(s, i)) != '*e') {
        if (ch == target) count = count + 1;
        i = i + 1;
    }
    return(count);
}

c_to_f(c) { return((c * 9) / 5 + 32); }
even_or_odd(n) { return((n % 2 == 0) ? "even" : "odd"); }

calc(a, b, op) {
    switch (op) {
        case '+': return(a + b);
        case '-': return(a - b);
        case '*': return(a * b);
        case '/': if (b != 0) return(a / b);
    }
    return(0);
}

main() {
    extrn printf;
    auto arr[5], mm[2];
    arr[0] = 42; arr[1] = 7; arr[2] = 19; arr[3] = 3; arr[4] = 25;
    min_max(arr, 5, mm);
    sort_arr(arr, 5);
    printf("42=%d fib=%d prime=%d fact=%d gcd=%d*n",
        answer42(), fibonacci(8), is_prime(17), factorial(6), gcd(42, 30));
}
