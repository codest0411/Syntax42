include std/sequence.e
include std/sort.e

function answer()
    return 6 * 7
end function

function fib(integer n)
    sequence seq = {}
    integer a = 0, b = 1, t
    for i = 1 to n do
        seq = append(seq, a)
        t = a + b
        a = b
        b = t
    end for
    return seq
end function

function is_prime(integer n)
    if n < 2 then return 0 end if
    integer d = 2
    while d * d <= n do
        if remainder(n, d) = 0 then return 0 end if
        d += 1
    end while
    return 1
end function

function reverse_str(sequence s)
    return reverse(s)
end function

function is_palindrome(sequence s)
    return equal(s, reverse(s))
end function

function factorial(integer n)
    atom acc = 1
    for i = 2 to n do acc *= i end for
    return acc
end function

function bin_to_dec(sequence bits)
    integer val = 0
    for i = 1 to length(bits) do
        val = val * 2 + (bits[i] = '1')
    end for
    return val
end function

function gcd(integer a, integer b)
    integer t
    while b != 0 do t = remainder(a, b); a = b; b = t end while
    return a
end function

function guess_check(integer target, integer g)
    if g < target then return "higher"
    elsif g > target then return "lower"
    else return "correct" end if
end function

function min_max(sequence arr)
    atom mn = arr[1], mx = arr[1]
    for i = 2 to length(arr) do
        if arr[i] < mn then mn = arr[i] end if
        if arr[i] > mx then mx = arr[i] end if
    end for
    return {mn, mx}
end function

function c_to_f(atom c) return c * 9.0 / 5.0 + 32.0 end function
function f_to_c(atom f) return (f - 32.0) * 5.0 / 9.0 end function

function even_or_odd(integer n)
    if remainder(n, 2) = 0 then return "even" else return "odd" end if
end function

function calc(integer op, atom a, atom b)
    if op = '+' then return a + b
    elsif op = '-' then return a - b
    elsif op = '*' then return a * b
    elsif op = '/' and b != 0 then return a / b
    end if
    return 0
end function

sequence nums = {9, 2, 7, 4, 1}
sequence mm = min_max(nums)
printf(1, "42=%d prime=%d pal=%d fact=%d rev=%s bin=%d\n",
       {answer(), is_prime(29), is_palindrome("radar"), factorial(6), reverse_str("hello"), bin_to_dec("101010")})
printf(1, "gcd=%d guess=%s min=%d max=%d f=%.1f parity=%s calc=%.1f\n",
       {gcd(84, 30), guess_check(42, 42), mm[1], mm[2], c_to_f(100), even_or_odd(42), calc('*', 6, 7)})
