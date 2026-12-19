-- Syntax42 - Lua

local function multiply(a, b)
  return a * b
end

local function fibonacci(n)
  local out = {}
  local a, b = 0, 1
  for i = 1, n do
    out[i] = a
    a, b = b, a + b
  end
  return out
end

local function is_prime(n)
  if n < 2 then return false end
  local d = 2
  while d * d <= n do
    if n % d == 0 then return false end
    d = d + 1
  end
  return true
end

local function rev_str(s)
  return string.reverse(s)
end

local function is_palindrome(s)
  local lower = string.lower(s)
  return lower == string.reverse(lower)
end

local function factorial(n)
  local res = 1
  for i = 2, n do res = res * i end
  return res
end

local function bin_to_dec(bits)
  local acc = 0
  for i = 1, #bits do
    acc = acc * 2 + (bits:sub(i, i) == "1" and 1 or 0)
  end
  return acc
end

local function sort_nums(xs)
  local arr = { table.unpack(xs) }
  for i = 2, #arr do
    local key = arr[i]
    local j = i - 1
    while j >= 1 and arr[j] > key do
      arr[j + 1] = arr[j]
      j = j - 1
    end
    arr[j + 1] = key
  end
  return arr
end

local function gcd(a, b)
  while b ~= 0 do
    a, b = b, a % b
  end
  return a
end

local function guess_check(target, guess)
  if guess < target then return "higher"
  elseif guess > target then return "lower"
  else return "correct" end
end

local function min_max(xs)
  local mn, mx = xs[1], xs[1]
  for i = 2, #xs do
    if xs[i] < mn then mn = xs[i] end
    if xs[i] > mx then mx = xs[i] end
  end
  return mn, mx
end

local function char_freq(s)
  local counts = {}
  for ch in s:gmatch(".") do
    counts[ch] = (counts[ch] or 0) + 1
  end
  return counts
end

local function c_to_f(c) return c * 9 / 5 + 32 end
local function f_to_c(f) return (f - 32) * 5 / 9 end
local function even_or_odd(n) return (n % 2 == 0) and "even" or "odd" end

local function calc(a, op, b)
  if op == "+" then return a + b
  elseif op == "-" then return a - b
  elseif op == "*" then return a * b
  elseif op == "/" then return b ~= 0 and (a / b) or nil
  end
end

local mn, mx = min_max({9, 2, 7, 4})
print("mul=" .. multiply(6, 7), "fib=" .. table.concat(fibonacci(7), ","))
print("prime=" .. tostring(is_prime(17)), "palin=" .. tostring(is_palindrome("racecar")), "fact=" .. factorial(6))
print("rev=" .. rev_str("syntax"), "bin=" .. bin_to_dec("101010"), "sort=" .. table.concat(sort_nums({5, 1, 4, 2, 8}), ","))
print("gcd=" .. gcd(42, 18), "guess=" .. guess_check(42, 30), "minmax=" .. mn .. "," .. mx)
print("freq_a=" .. (char_freq("banana").a or 0), "temp=" .. c_to_f(100) .. "/" .. f_to_c(212), "parity=" .. even_or_odd(42), "calc=" .. calc(6, "*", 7))
