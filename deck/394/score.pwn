#include <core>

stock fib(n) {
    new a = 0, b = 1;
    for (new i = 0; i < n; i++) { new t = a + b; a = b; b = t; }
    return a;
}

stock bool:is_prime(n) {
    if (n < 2) return false;
    for (new d = 2; d * d <= n; d++) if (n % d == 0) return false;
    return true;
}

stock reverse_str(const src[], dst[], len) {
    new n = strlen(src);
    for (new i = 0; i < n && i < len - 1; i++) dst[i] = src[n - 1 - i];
    dst[n < len ? n : len - 1] = 0;
}

stock bool:is_palindrome(const s[]) {
    new n = strlen(s);
    for (new i = 0; i < n / 2; i++) if (s[i] != s[n - 1 - i]) return false;
    return true;
}

stock factorial(n) {
    new r = 1;
    for (new i = 2; i <= n; i++) r *= i;
    return r;
}

stock bin_to_dec(const b[]) {
    new v = 0;
    for (new i = 0; b[i] != 0; i++) v = v * 2 + (b[i] == '1' ? 1 : 0);
    return v;
}

stock sort_arr(arr[], size) {
    for (new i = 0; i < size - 1; i++)
        for (new j = i + 1; j < size; j++)
            if (arr[j] < arr[i]) { new t = arr[i]; arr[i] = arr[j]; arr[j] = t; }
}

stock gcd(a, b) {
    while (b != 0) { new t = a % b; a = b; b = t; }
    return a;
}

stock guess_check(g, target, out[], len) {
    if (g < target) format(out, len, "higher");
    else if (g > target) format(out, len, "lower");
    else format(out, len, "correct");
}

stock min_max(const arr[], size, &lo, &hi) {
    lo = arr[0]; hi = arr[0];
    for (new i = 1; i < size; i++) {
        if (arr[i] < lo) lo = arr[i];
        if (arr[i] > hi) hi = arr[i];
    }
}

stock Float:c_to_f(Float:c) { return c * 9.0 / 5.0 + 32.0; }
stock Float:f_to_c(Float:f) { return (f - 32.0) * 5.0 / 9.0; }

stock Float:calc(Float:a, Float:b, op) {
    switch (op) {
        case '+': return a + b;
        case '-': return a - b;
        case '*': return a * b;
        case '/': return b != 0.0 ? a / b : 0.0;
    }
    return 0.0;
}

main() {
    new nums[5] = {9, 2, 7, 4, 1}, lo, hi, freq[256];
    new rev[32], gmsg[16], txt[] = "syntax42";
    min_max(nums, 5, lo, hi);
    sort_arr(nums, 5);
    reverse_str("pawn42", rev, sizeof rev);
    guess_check(40, 42, gmsg, sizeof gmsg);
    for (new i = 0; txt[i] != 0; i++) freq[txt[i]]++;
    printf("score=%d fib=%d prime=%d pal=%d fact=%d\n", 6 * 7, fib(10), is_prime(29), is_palindrome("radar"), factorial(6));
    printf("rev=%s bin=%d sorted0=%d gcd=%d guess=%s\n", rev, bin_to_dec("101010"), nums[0], gcd(48, 18), gmsg);
    printf("min=%d max=%d freq4=%d c2f=%.1f parity=%s calc=%.1f\n",
        lo, hi, freq['4'], c_to_f(100.0), (42 % 2 == 0) ? "even" : "odd", calc(21.0, 2.0, '*'));
}
