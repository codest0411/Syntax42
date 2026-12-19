%builtins output range_check
from starkware.cairo.common.serialize import serialize_word
from starkware.cairo.common.math import unsigned_div_rem
from starkware.cairo.common.alloc import alloc

func answer() -> (res: felt) {
    return (res=6 * 7);
}

func fib(n: felt, a: felt, b: felt) -> (res: felt) {
    if (n == 0) {
        return (res=a);
    }
    return fib(n - 1, b, a + b);
}

func is_prime_loop{range_check_ptr}(n: felt, d: felt) -> (res: felt) {
    if (d * d > n) {
        return (res=1);
    }
    let (_, rem) = unsigned_div_rem(n, d);
    if (rem == 0) {
        return (res=0);
    }
    return is_prime_loop(n, d + 1);
}

func factorial(n: felt) -> (res: felt) {
    if (n == 0) {
        return (res=1);
    }
    let (sub) = factorial(n - 1);
    return (res=n * sub);
}

func is_palindrome_arr(arr: felt*, left: felt, right: felt) -> (res: felt) {
    if (left >= right) {
        return (res=1);
    }
    if (arr[left] != arr[right]) {
        return (res=0);
    }
    return is_palindrome_arr(arr, left + 1, right - 1);
}

func reverse_arr(src: felt*, dst: felt*, len: felt, idx: felt) {
    if (idx == len) {
        return ();
    }
    assert dst[idx] = src[len - 1 - idx];
    return reverse_arr(src, dst, len, idx + 1);
}

func bin_to_dec(bits: felt*, len: felt, idx: felt, acc: felt) -> (res: felt) {
    if (idx == len) {
        return (res=acc);
    }
    return bin_to_dec(bits, len, idx + 1, acc * 2 + bits[idx]);
}

func gcd{range_check_ptr}(a: felt, b: felt) -> (res: felt) {
    if (b == 0) {
        return (res=a);
    }
    let (_, r) = unsigned_div_rem(a, b);
    return gcd(b, r);
}

func guess_check(target: felt, g: felt) -> (res: felt) {
    if (g == target) {
        return (res=0);
    }
    if (g < target) {
        return (res=1);
    }
    return (res=-1);
}

func min_max(arr: felt*, len: felt, idx: felt, mn: felt, mx: felt) -> (mn: felt, mx: felt) {
    if (idx == len) {
        return (mn=mn, mx=mx);
    }
    let v = arr[idx];
    let next_mn = v < mn ? v : mn;
    let next_mx = v > mx ? v : mx;
    return min_max(arr, len, idx + 1, next_mn, next_mx);
}

func count_char(arr: felt*, len: felt, target: felt, idx: felt, acc: felt) -> (res: felt) {
    if (idx == len) {
        return (res=acc);
    }
    let hit = arr[idx] == target ? 1 : 0;
    return count_char(arr, len, target, idx + 1, acc + hit);
}

func c_to_f{range_check_ptr}(c: felt) -> (f: felt) {
    let (q, _) = unsigned_div_rem(c * 9, 5);
    return (f=q + 32);
}

func even_odd{range_check_ptr}(n: felt) -> (is_even: felt) {
    let (_, r) = unsigned_div_rem(n, 2);
    if (r == 0) {
        return (is_even=1);
    }
    return (is_even=0);
}

func calc{range_check_ptr}(op: felt, a: felt, b: felt) -> (res: felt) {
    if (op == 0) { return (res=a + b); }
    if (op == 1) { return (res=a - b); }
    if (op == 2) { return (res=a * b); }
    let (q, _) = unsigned_div_rem(a, b);
    return (res=q);
}

func main{output_ptr: felt*, range_check_ptr}() {
    let (ans) = answer();
    let (f10) = fib(10, 0, 1);
    let (p) = is_prime_loop(29, 2);
    let (fac) = factorial(6);
    serialize_word(ans);
    serialize_word(f10);
    serialize_word(p);
    serialize_word(fac);
    return ();
}
