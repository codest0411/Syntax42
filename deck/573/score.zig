const std = @import("std");

fn answer() i32 { return 6 * 7; }

fn fibonacci(out: []i32) void {
    for (out, 0..) |*slot, i| {
        slot.* = if (i < 2) @intCast(i) else out[i - 1] + out[i - 2];
    }
}

fn isPrime(n: i32) bool {
    if (n < 2) return false;
    var d: i32 = 2;
    while (d * d <= n) : (d += 1) {
        if (@rem(n, d) == 0) return false;
    }
    return true;
}

fn reverseStr(src: []const u8, dst: []u8) []const u8 {
    for (src, 0..) |_, i| dst[i] = src[src.len - 1 - i];
    return dst[0..src.len];
}

fn isPalindrome(s: []const u8) bool {
    var l: usize = 0;
    var r: usize = s.len;
    while (l + 1 < r) {
        r -= 1;
        if (s[l] != s[r]) return false;
        l += 1;
    }
    return true;
}

fn factorial(n: u64) u64 {
    var acc: u64 = 1;
    var i: u64 = 2;
    while (i <= n) : (i += 1) acc *= i;
    return acc;
}

fn binToDec(bits: []const u8) u32 {
    var val: u32 = 0;
    for (bits) |ch| val = val * 2 + @as(u32, if (ch == '1') 1 else 0);
    return val;
}

fn sortSlice(arr: []i32) void {
    std.mem.sort(i32, arr, {}, std.sort.asc(i32));
}

fn gcd(a: u32, b: u32) u32 {
    var x = a;
    var y = b;
    while (y != 0) { const t = x % y; x = y; y = t; }
    return x;
}

fn guessCheck(secret: i32, guess: i32) []const u8 {
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
}

fn minMax(nums: []const i32) struct { lo: i32, hi: i32 } {
    var lo = nums[0];
    var hi = nums[0];
    for (nums[1..]) |v| {
        if (v < lo) lo = v;
        if (v > hi) hi = v;
    }
    return .{ .lo = lo, .hi = hi };
}

fn charFreq(s: []const u8) [256]usize {
    var counts = [_]usize{0} ** 256;
    for (s) |ch| counts[ch] += 1;
    return counts;
}

fn cToF(c: f64) f64 { return c * 9.0 / 5.0 + 32.0; }
fn fToC(f: f64) f64 { return (f - 32.0) * 5.0 / 9.0; }
fn evenOrOdd(n: i32) []const u8 { return if (@mod(n, 2) == 0) "even" else "odd"; }

fn calc(a: f64, b: f64, op: u8) f64 {
    return switch (op) {
        '+' => a + b,
        '-' => a - b,
        '*' => a * b,
        '/' => if (b != 0.0) a / b else 0.0,
        else => 0.0,
    };
}

pub fn main() !void {
    var fib: [7]i32 = undefined;
    var rev: [16]u8 = undefined;
    var nums = [_]i32{ 9, 2, 7, 4 };
    fibonacci(&fib);
    const mm = minMax(&nums);
    sortSlice(&nums);
    const freq = charFreq("syntax");
    std.debug.print("{d} fib={any} prime={} pal={} fact={d} rev={s} bin={d} sort={any} gcd={d} {s} mm={d},{d} s={d} c2f={d:.1} {s} calc={d:.0}\n", .{
        answer(), fib, isPrime(29), isPalindrome("radar"), factorial(5),
        reverseStr("syntax", &rev), binToDec("101010"), nums, gcd(42, 30),
        guessCheck(42, 30), mm.lo, mm.hi, freq['s'], cToF(100.0), evenOrOdd(42), calc(6.0, 7.0, '*'),
    });
}
