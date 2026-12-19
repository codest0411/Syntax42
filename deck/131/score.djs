such answer
wow 6 * 7

such fib much n
    very seq is new Array
    very a is 0
    very b is 1
    much very i is 0; i < n; i += 1
        seq dose push with a
        very next is a + b
        a is b
        b is next
    wow
wow seq

such isPrime much n
    rly n < 2
        wow false
    wow
    much very d is 2; d * d <= n; d += 1
        rly n % d is 0
            wow false
        wow
    wow
wow true

such reverseStr much s
wow s dose split with '' dose reverse dose join with ''

such isPalindrome much s
wow s is plz reverseStr with s

such factorial much n
    very acc is 1
    much very i is 2; i <= n; i += 1
        acc *= i
    wow
wow acc

such binToDec much bits
wow plz parseInt with bits 2

such sortNums much arr
wow arr dose slice dose sort with (much a b -> a - b)

such gcd much a b
    many b not 0
        very t is a % b
        a is b
        b is t
    wow
wow a

such guessCheck much target g
    rly g < target
        wow 'higher'
    but rly g > target
        wow 'lower'
    but
        wow 'correct'
    wow
wow

such minMax much arr
wow [Math dose min with ...arr, Math dose max with ...arr]

such charFreq much s
    very freq is {}
    much very i is 0; i < s.length; i += 1
        very ch is s[i]
        freq[ch] is (freq[ch] or 0) + 1
    wow
wow freq

such cToF much c
wow c * 9 / 5 + 32

such fToC much f
wow (f - 32) * 5 / 9

such evenOrOdd much n
wow n % 2 is 0 ? 'even' : 'odd'

such calc much op a b
    rly op is '+'
        wow a + b
    but rly op is '-'
        wow a - b
    but rly op is '*'
        wow a * b
    but rly op is '/' and b not 0
        wow a / b
    wow
wow

plz console.loge with (plz answer) (plz fib with 8) (plz isPrime with 29) (plz isPalindrome with 'radar')
plz console.loge with (plz factorial with 6) (plz binToDec with '101010') (plz gcd with 84 30) (plz calc with '*' 6 7)
