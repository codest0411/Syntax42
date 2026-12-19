score = 6 * 7;

function seq = fibonacci(n)
    seq = zeros(1, n);
    a = 0; b = 1;
    for i = 1:n
        seq(i) = a;
        nxt = a + b;
        a = b;
        b = nxt;
    end
endfunction

function ok = is_prime(n)
    if n < 2 then ok = %f; return; end
    ok = %t;
    for d = 2:floor(sqrt(n))
        if modulo(n, d) == 0 then ok = %f; return; end
    end
endfunction

function ok = is_palindrome(s)
    clean = convstr(s, "l");
    ok = (clean == strrev(clean));
endfunction

function acc = fact_num(n)
    acc = 1;
    for i = 2:n, acc = acc * i; end
endfunction

function dec = bin_to_dec(bits)
    dec = 0;
    for i = 1:length(bits)
        dec = dec * 2 + bool2s(part(bits, i) == "1");
    end
endfunction

function r = gcd_num(a, b)
    while b ~= 0
        t = modulo(a, b);
        a = b;
        b = t;
    end
    r = a;
endfunction

function hint = guess_check(guess, secret)
    if guess < secret then hint = "higher";
    elseif guess > secret then hint = "lower";
    else hint = "correct";
    end
endfunction

function freqs = char_freq(s)
    freqs = struct();
    for i = 1:length(s)
        ch = part(s, i);
        if isfield(freqs, ch) then freqs(ch) = freqs(ch) + 1;
        else freqs(ch) = 1;
        end
    end
endfunction

function res = calc(a, op, b)
    select op
    case "+" then res = a + b;
    case "-" then res = a - b;
    case "*" then res = a * b;
    case "/" then if b == 0 then res = %nan; else res = a / b; end
    else res = %nan;
    end
endfunction

nums = [5, 1, 9, 3, 7, 2];
sorted = gsort(nums, "g", "i");
c_to_f = @(c) c * 9 / 5 + 32;
f_to_c = @(f) (f - 32) * 5 / 9;
parity = part(["even", "odd"], 1 + modulo(score, 2));

disp(score, fibonacci(8), is_prime(29), is_palindrome("RaceCar"), fact_num(6));
disp(strrev("syntax42"), bin_to_dec("101010"), sorted, gcd_num(42, 30));
disp(guess_check(35, score), [min(nums), max(nums)], char_freq("syntax42"));
disp([c_to_f(100), f_to_c(212)], parity, calc(84, "/", 2));
