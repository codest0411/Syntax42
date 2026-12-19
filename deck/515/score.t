local C = terralib.includec("stdio.h")

terra score() : int
    return 6 * 7
end

terra fib(n : int) : int
    var a : int = 0
    var b : int = 1
    for i = 0, n do
        var nxt = a + b
        a = b
        b = nxt
    end
    return a
end

terra is_prime(n : int) : bool
    if n < 2 then return false end
    var d : int = 2
    while d * d <= n do
        if n % d == 0 then return false end
        d = d + 1
    end
    return true
end

terra factorial(n : int) : int64
    var acc : int64 = 1
    for i = 2, n + 1 do acc = acc * i end
    return acc
end

terra gcd(a : int, b : int) : int
    while b ~= 0 do
        var t = a % b
        a = b
        b = t
    end
    return a
end

terra guess_cmp(guess : int, secret : int) : int
    if guess < secret then return -1 end
    if guess > secret then return 1 end
    return 0
end

terra sort_arr(arr : &int, n : int)
    for i = 1, n do
        var key = arr[i]
        var j = i - 1
        while j >= 0 and arr[j] > key do
            arr[j + 1] = arr[j]
            j = j - 1
        end
        arr[j + 1] = key
    end
end

terra c_to_f(c : double) : double return c * 9.0 / 5.0 + 32.0 end
terra f_to_c(f : double) : double return (f - 32.0) * 5.0 / 9.0 end
terra is_even(n : int) : bool return n % 2 == 0 end

terra calc(a : double, op : int8, b : double) : double
    if op == 43 then return a + b
    elseif op == 45 then return a - b
    elseif op == 42 then return a * b
    elseif op == 47 and b ~= 0.0 then return a / b
    end
    return 0.0
end

terra main() : int
    var nums : int[6] = array(5, 1, 9, 3, 7, 2)
    sort_arr(nums, 6)
    C.printf("score=%d fib7=%d prime29=%d fact6=%lld gcd=%d guess=%d min=%d max=%d temp=%.1f even=%d calc=%.1f\n",
        score(), fib(7), is_prime(29), factorial(6), gcd(42, 30), guess_cmp(35, score()),
        nums[0], nums[5], c_to_f(100.0), is_even(score()), calc(84.0, 47, 2.0))
    return 0
end

main()
