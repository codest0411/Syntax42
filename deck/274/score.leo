program syntax42.aleo {
    transition multiply(public a: u32, public b: u32) -> u32 {
        return a * b;
    }

    transition fibonacci(public n: u32) -> u32 {
        let a: u32 = 0u32;
        let b: u32 = 1u32;
        for i: u32 in 0u32..16u32 {
            if i < n {
                let nxt: u32 = a + b;
                a = b;
                b = nxt;
            }
        }
        return a;
    }

    transition is_prime(public n: u32) -> bool {
        if n < 2u32 {
            return false;
        }
        let ok: bool = true;
        for d: u32 in 2u32..32u32 {
            if d * d <= n && n % d == 0u32 {
                ok = false;
            }
        }
        return ok;
    }

    transition factorial(public n: u32) -> u64 {
        let acc: u64 = 1u64;
        for i: u32 in 2u32..13u32 {
            if i <= n {
                acc = acc * (i as u64);
            }
        }
        return acc;
    }

    transition gcd(public a: u32, public b: u32) -> u32 {
        let x: u32 = a;
        let y: u32 = b;
        for step: u32 in 0u32..32u32 {
            if y != 0u32 {
                let t: u32 = x % y;
                x = y;
                y = t;
            }
        }
        return x;
    }

    transition guess_code(public target: u32, public guess: u32) -> i8 {
        if guess < target {
            return -1i8;
        } else if guess > target {
            return 1i8;
        }
        return 0i8;
    }

    transition c_to_f(public c: i32) -> i32 {
        return (c * 9i32) / 5i32 + 32i32;
    }

    transition is_even(public n: u32) -> bool {
        return (n % 2u32) == 0u32;
    }

    transition calc(public a: i32, public op: u8, public b: i32) -> i32 {
        if op == 1u8 { return a + b; }
        if op == 2u8 { return a - b; }
        if op == 3u8 { return a * b; }
        if op == 4u8 && b != 0i32 { return a / b; }
        return 0i32;
    }
}
