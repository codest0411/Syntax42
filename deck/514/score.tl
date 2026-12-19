local score: integer = 6 * 7

local function fibonacci(n: integer): {integer}
    local seq: {integer} = {}
    local a, b = 0, 1
    for _ = 1, n do
        table.insert(seq, a)
        a, b = b, a + b
    end
    return seq
end

local function is_prime(n: integer): boolean
    if n < 2 then return false end
    local d = 2
    while d * d <= n do
        if n % d == 0 then return false end
        d = d + 1
    end
    return true
end

local function reverse_str(s: string): string
    return string.reverse(s)
end

local function is_palindrome(s: string): boolean
    local clean = string.lower(s)
    return clean == string.reverse(clean)
end

local function factorial(n: integer): integer
    local acc = 1
    for i = 2, n do acc = acc * i end
    return acc
end

local function bin_to_dec(bits: string): integer
    local acc = 0
    for i = 1, #bits do
        acc = acc * 2 + (bits:sub(i, i) == "1" and 1 or 0)
    end
    return acc
end

local function sort_nums(xs: {integer}): {integer}
    local copy: {integer} = {table.unpack(xs)}
    table.sort(copy)
    return copy
end

local function gcd(a: integer, b: integer): integer
    while b ~= 0 do a, b = b, a % b end
    return a
end

local function guess_check(guess: integer, secret: integer): string
    if guess < secret then return "higher"
    elseif guess > secret then return "lower"
    else return "correct" end
end

local function min_max(xs: {integer}): integer, integer
    local lo, hi = xs[1], xs[1]
    for _, x in ipairs(xs) do
        if x < lo then lo = x end
        if x > hi then hi = x end
    end
    return lo, hi
end

local function char_freq(s: string): {string: integer}
    local freq: {string: integer} = {}
    for i = 1, #s do
        local ch = s:sub(i, i)
        freq[ch] = (freq[ch] or 0) + 1
    end
    return freq
end

local function c_to_f(c: number): number return c * 9.0 / 5.0 + 32.0 end
local function f_to_c(f: number): number return (f - 32.0) * 5.0 / 9.0 end
local function even_or_odd(n: integer): string return n % 2 == 0 and "even" or "odd" end

local function calc(a: number, op: string, b: number): number | nil
    if op == "+" then return a + b
    elseif op == "-" then return a - b
    elseif op == "*" then return a * b
    elseif op == "/" then return b == 0 and nil or a / b
    end
    return nil
end

local nums: {integer} = {5, 1, 9, 3, 7, 2}
local lo, hi = min_max(nums)
local _ = {fibonacci(8), sort_nums(nums), char_freq("syntax42")}
print(score, is_prime(29), is_palindrome("RaceCar"), factorial(6), reverse_str("syntax42"),
    bin_to_dec("101010"), gcd(42, 30), guess_check(35, score), lo, hi, c_to_f(100), f_to_c(212),
    even_or_odd(42), calc(84, "/", 2))
