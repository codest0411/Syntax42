module syntax42::score {
    use std::vector;

    public fun answer(): u64 { 6 * 7 }

    public fun fib(n: u64): u64 {
        let a = 0;
        let b = 1;
        let i = 0;
        while (i < n) {
            let t = a + b;
            a = b;
            b = t;
            i = i + 1;
        };
        a
    }

    public fun is_prime(n: u64): bool {
        if (n < 2) return false;
        let d = 2;
        while (d * d <= n) {
            if (n % d == 0) return false;
            d = d + 1;
        };
        true
    }

    public fun reverse_bytes(src: &vector<u8>): vector<u8> {
        let out = vector::empty<u8>();
        let i = vector::length(src);
        while (i > 0) {
            i = i - 1;
            vector::push_back(&mut out, *vector::borrow(src, i));
        };
        out
    }

    public fun is_palindrome(src: &vector<u8>): bool {
        let n = vector::length(src);
        let i = 0;
        while (i < n / 2) {
            if (*vector::borrow(src, i) != *vector::borrow(src, n - 1 - i)) return false;
            i = i + 1;
        };
        true
    }

    public fun factorial(n: u64): u64 {
        let r = 1;
        let i = 2;
        while (i <= n) { r = r * i; i = i + 1; };
        r
    }

    public fun bin_to_dec(bits: &vector<u8>): u64 {
        let acc = 0;
        let i = 0;
        let n = vector::length(bits);
        while (i < n) {
            let b = if (*vector::borrow(bits, i) == 49) { 1 } else { 0 };
            acc = acc * 2 + b;
            i = i + 1;
        };
        acc
    }

    public fun sort_vec(xs: &mut vector<u64>) {
        let n = vector::length(xs);
        let i = 0;
        while (i + 1 < n) {
            let j = 0;
            while (j + 1 + i < n) {
                if (*vector::borrow(xs, j) > *vector::borrow(xs, j + 1)) {
                    vector::swap(xs, j, j + 1);
                };
                j = j + 1;
            };
            i = i + 1;
        };
    }

    public fun gcd(a0: u64, b0: u64): u64 {
        let a = a0; let b = b0;
        while (b != 0) { let t = a % b; a = b; b = t; };
        a
    }

    public fun guess_check(secret: u64, guess: u64): vector<u8> {
        if (guess < secret) { b"higher" }
        else if (guess > secret) { b"lower" }
        else { b"correct" }
    }

    public fun min_max(xs: &vector<u64>): (u64, u64) {
        let mn = *vector::borrow(xs, 0);
        let mx = mn;
        let i = 1;
        let n = vector::length(xs);
        while (i < n) {
            let v = *vector::borrow(xs, i);
            if (v < mn) mn = v;
            if (v > mx) mx = v;
            i = i + 1;
        };
        (mn, mx)
    }

    public fun byte_freq(src: &vector<u8>): vector<u64> {
        let counts = vector::empty<u64>();
        let k = 0;
        while (k < 256) { vector::push_back(&mut counts, 0); k = k + 1; };
        let i = 0;
        let n = vector::length(src);
        while (i < n) {
            let idx = (*vector::borrow(src, i) as u64);
            let slot = vector::borrow_mut(&mut counts, idx);
            *slot = *slot + 1;
            i = i + 1;
        };
        counts
    }

    public fun c_to_f(c: u64): u64 { (c * 9) / 5 + 32 }
    public fun f_to_c(f: u64): u64 { ((f - 32) * 5) / 9 }
    public fun is_even(n: u64): bool { n % 2 == 0 }

    public fun calc(a: u64, b: u64, op: u8): u64 {
        if (op == 43) { a + b }
        else if (op == 45) { a - b }
        else if (op == 42) { a * b }
        else { a / b }
    }

    #[test]
    fun verify_suite() {
        assert!(answer() == 42 && fib(10) == 55 && is_prime(17), 1);
        assert!(is_palindrome(&b"radar") && factorial(6) == 720, 2);
        assert!(bin_to_dec(&b"101010") == 42 && gcd(84, 30) == 6, 3);
        let nums = vector[9, 3, 7, 1, 5];
        sort_vec(&mut nums);
        let (mn, mx) = min_max(&nums);
        assert!(mn == 1 && mx == 9 && c_to_f(25) == 77 && is_even(42) && calc(6, 7, 42) == 42, 4);
    }
}
