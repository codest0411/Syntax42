// Syntax42 - Lasso 9

define multiply(a::integer, b::integer)::integer => #a * #b

define fibonacci(n::integer)::array => {
    local(out = array, a = 0, b = 1)
    loop(#n) => {
        #out->insert(#a)
        local(nxt = #a + #b)
        #a = #b
        #b = #nxt
    }
    return #out
}

define is_prime(n::integer)::boolean => {
    #n < 2 ? return false
    local(d = 2)
    while(#d * #d <= #n) => {
        #n % #d == 0 ? return false
        #d += 1
    }
    return true
}

define rev_str(s::string)::string => {
    local(out = '')
    loop(-from = #s->size, -to = 1, -by = -1) => {
        #out += #s->get(loop_count)
    }
    return #out
}

define is_palindrome(s::string)::boolean => {
    local(lower = string(#s))
    #lower->lowercase
    return #lower == rev_str(#lower)
}

define factorial(n::integer)::integer => {
    local(res = 1)
    loop(-from = 2, -to = #n) => { #res *= loop_count }
    return #res
}

define bin_to_dec(bits::string)::integer => {
    local(acc = 0)
    loop(#bits->size) => {
        #acc = #acc * 2 + (#bits->get(loop_count) == '1' ? 1 | 0)
    }
    return #acc
}

define sort_nums(xs::array)::array => {
    local(arr = #xs->asCopy)
    loop(-from = 2, -to = #arr->size) => {
        local(i = loop_count, key = #arr->get(#i), j = #i - 1)
        while(#j >= 1 && #arr->get(#j) > #key) => {
            #arr->get(#j + 1) = #arr->get(#j)
            #j -= 1
        }
        #arr->get(#j + 1) = #key
    }
    return #arr
}

define calc_gcd(a::integer, b::integer)::integer => {
    local(x = #a, y = #b)
    while(#y != 0) => {
        local(t = #x % #y)
        #x = #y
        #y = #t
    }
    return #x
}

define guess_check(target::integer, guess::integer)::string => {
    #guess < #target ? return 'higher'
    #guess > #target ? return 'lower'
    return 'correct'
}

define min_max(xs::array)::pair => {
    local(mn = #xs->get(1), mx = #xs->get(1))
    iterate(#xs, local(x)) => {
        #x < #mn ? #mn = #x
        #x > #mx ? #mx = #x
    }
    return pair(#mn, #mx)
}

define char_freq(s::string)::map => {
    local(counts = map)
    loop(#s->size) => {
        local(ch = #s->get(loop_count))
        #counts->insert(#ch = (#counts->find(#ch) || 0) + 1)
    }
    return #counts
}

define c_to_f(c::decimal)::decimal => #c * 9.0 / 5.0 + 32.0
define f_to_c(f::decimal)::decimal => (#f - 32.0) * 5.0 / 9.0
define even_or_odd(n::integer)::string => #n % 2 == 0 ? 'even' | 'odd'

define calc(a::decimal, op::string, b::decimal) => {
    match(#op) => {
        case('+') => return #a + #b
        case('-') => return #a - #b
        case('*') => return #a * #b
        case('/') => return (#b == 0.0 ? void | #a / #b)
    }
}

stdoutnl('mul=' + multiply(6, 7) + ' fib=' + fibonacci(7))
stdoutnl('prime=' + is_prime(17) + ' pal=' + is_palindrome('racecar') + ' fact=' + factorial(6))
stdoutnl('rev=' + rev_str('syntax') + ' bin=' + bin_to_dec('101010') + ' sort=' + sort_nums(array(5, 1, 4, 2, 8)))
stdoutnl('gcd=' + calc_gcd(42, 18) + ' guess=' + guess_check(42, 30) + ' minmax=' + min_max(array(9, 2, 7, 4)))
stdoutnl('freq=' + char_freq('banana') + ' temp=' + c_to_f(100.0) + ' parity=' + even_or_odd(42) + ' calc=' + calc(6.0, '*', 7.0))
