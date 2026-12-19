set_project("syntax42")
set_version("1.0.0")

local function answer() return 6 * 7 end

local function fibonacci(n)
    local seq = {}
    for i = 1, n do
        seq[i] = (i <= 2) and (i - 1) or (seq[i - 1] + seq[i - 2])
    end
    return seq
end

local function is_prime(n)
    if n < 2 then return false end
    for d = 2, math.floor(math.sqrt(n)) do
        if n % d == 0 then return false end
    end
    return true
end

local function is_palindrome(s)
    local low = s:lower()
    return low == low:reverse()
end

local function factorial(n)
    local acc = 1
    for i = 2, n do acc = acc * i end
    return acc
end

local function bin_to_dec(bits)
    return tonumber(bits, 2)
end

local function sort_list(nums)
    local copy = {table.unpack(nums)}
    table.sort(copy)
    return copy
end

local function gcd(a, b)
    a, b = math.abs(a), math.abs(b)
    while b ~= 0 do a, b = b, a % b end
    return a
end

local function guess_check(secret, guess)
    if guess < secret then return "higher"
    elseif guess > secret then return "lower"
    else return "correct" end
end

local function min_max(nums)
    local lo, hi = nums[1], nums[1]
    for _, v in ipairs(nums) do
        if v < lo then lo = v end
        if v > hi then hi = v end
    end
    return lo, hi
end

local function char_freq(s)
    local freq = {}
    for ch in s:gmatch(".") do freq[ch] = (freq[ch] or 0) + 1 end
    return freq
end

local function c_to_f(c) return c * 9 / 5 + 32 end
local function f_to_c(f) return (f - 32) * 5 / 9 end
local function even_or_odd(n) return (n % 2 == 0) and "even" or "odd" end

local function calc(a, b, op)
    if op == "+" then return a + b
    elseif op == "-" then return a - b
    elseif op == "*" then return a * b
    elseif op == "/" and b ~= 0 then return a / b
    end
end

target("syntax42")
    set_kind("phony")
    on_run(function ()
        local lo, hi = min_max({9, 2, 7, 4})
        print(answer(), is_prime(29), is_palindrome("radar"), factorial(5), bin_to_dec("101010"),
              gcd(42, 30), guess_check(42, 30), lo, hi, c_to_f(100), even_or_odd(42), calc(6, 7, "*"))
    end)
