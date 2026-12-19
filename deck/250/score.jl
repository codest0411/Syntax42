# Syntax42 - Julia

multiply(a::Number, b::Number) = a * b

function fibonacci(n::Integer)
    out = Int[]
    a, b = 0, 1
    for _ in 1:n
        push!(out, a)
        a, b = b, a + b
    end
    out
end

function is_prime(n::Integer)
    n < 2 && return false
    for d in 2:isqrt(n)
        n % d == 0 && return false
    end
    true
end

rev_str(s::AbstractString) = reverse(s)

function is_palindrome(s::AbstractString)
    lower = lowercase(s)
    lower == reverse(lower)
end

function factorial_iter(n::Integer)
    res = big(1)
    for i in 2:n
        res *= i
    end
    res
end

function bin_to_dec(bits::AbstractString)
    acc = 0
    for ch in bits
        acc = acc * 2 + (ch == '1' ? 1 : 0)
    end
    acc
end

function sort_nums(xs::AbstractVector{<:Real})
    arr = collect(xs)
    for i in 2:length(arr)
        key = arr[i]
        j = i - 1
        while j >= 1 && arr[j] > key
            arr[j + 1] = arr[j]
            j -= 1
        end
        arr[j + 1] = key
    end
    arr
end

function gcd_euclid(a::Integer, b::Integer)
    while b != 0
        a, b = b, a % b
    end
    abs(a)
end

function guess_check(target::Real, guess::Real)
    guess < target ? "higher" : guess > target ? "lower" : "correct"
end

min_max(xs::AbstractVector) = (minimum(xs), maximum(xs))

function char_freq(s::AbstractString)
    counts = Dict{Char, Int}()
    for ch in s
        counts[ch] = get(counts, ch, 0) + 1
    end
    counts
end

c_to_f(c::Real) = c * 9 / 5 + 32
f_to_c(f::Real) = (f - 32) * 5 / 9
even_or_odd(n::Integer) = iseven(n) ? "even" : "odd"

function calc(a::Real, op::Char, b::Real)
    op == '+' && return a + b
    op == '-' && return a - b
    op == '*' && return a * b
    op == '/' && return b == 0 ? NaN : a / b
    error("Unsupported operator: $op")
end

println("mul=", multiply(6, 7), " fib=", fibonacci(7))
println("prime=", is_prime(17), " palin=", is_palindrome("racecar"), " fact=", factorial_iter(6))
println("rev=", rev_str("syntax"), " bin=", bin_to_dec("101010"), " sort=", sort_nums([5, 1, 4, 2, 8]))
println("gcd=", gcd_euclid(42, 18), " guess=", guess_check(42, 30), " minmax=", min_max([9, 2, 7, 4]))
println("freq=", char_freq("banana"), " temp=", (c_to_f(100), f_to_c(212)), " parity=", even_or_odd(42), " calc=", calc(6, '*', 7))
