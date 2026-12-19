% Syntax42 - MATLAB

nums = [5, 1, 4, 2, 8];
[mn, mx] = min_max([9, 2, 7, 4]);
fprintf('mul=%d prime=%d pal=%d fact=%d\n', multiply(6, 7), is_prime(17), is_palindrome('racecar'), factorial_n(6));
fprintf('rev=%s bin=%d gcd=%d guess=%s\n', rev_str('syntax'), bin_to_dec('101010'), gcd_euclid(42, 18), guess_check(42, 30));
fprintf('min=%d max=%d temp=%.1f/%.1f parity=%s calc=%.1f\n', mn, mx, c_to_f(100), f_to_c(212), even_or_odd(42), calc(6, '*', 7));
disp(fibonacci(7));
disp(sort_nums(nums));
disp(char_freq('banana'));

function r = multiply(a, b)
    r = a * b;
end

function out = fibonacci(n)
    out = zeros(1, n);
    a = 0; b = 1;
    for i = 1:n
        out(i) = a;
        nxt = a + b;
        a = b;
        b = nxt;
    end
end

function ok = is_prime(n)
    if n < 2, ok = false; return; end
    for d = 2:floor(sqrt(n))
        if mod(n, d) == 0, ok = false; return; end
    end
    ok = true;
end

function r = rev_str(s)
    r = fliplr(s);
end

function ok = is_palindrome(s)
    lower_s = lower(s);
    ok = strcmp(lower_s, fliplr(lower_s));
end

function r = factorial_n(n)
    r = prod(1:n);
end

function acc = bin_to_dec(bits)
    acc = 0;
    for i = 1:length(bits)
        acc = acc * 2 + (bits(i) - '0');
    end
end

function arr = sort_nums(xs)
    arr = xs;
    for i = 2:numel(arr)
        key = arr(i);
        j = i - 1;
        while j >= 1 && arr(j) > key
            arr(j + 1) = arr(j);
            j = j - 1;
        end
        arr(j + 1) = key;
    end
end

function a = gcd_euclid(a, b)
    while b ~= 0
        t = mod(a, b);
        a = b;
        b = t;
    end
end

function msg = guess_check(target, guess)
    if guess < target, msg = 'higher';
    elseif guess > target, msg = 'lower';
    else, msg = 'correct';
    end
end

function [mn, mx] = min_max(xs)
    mn = min(xs);
    mx = max(xs);
end

function counts = char_freq(s)
    counts = containers.Map('KeyType', 'char', 'ValueType', 'double');
    for i = 1:length(s)
        ch = s(i);
        if isKey(counts, ch), counts(ch) = counts(ch) + 1;
        else, counts(ch) = 1;
        end
    end
end

function f = c_to_f(c), f = c * 9 / 5 + 32; end
function c = f_to_c(f), c = (f - 32) * 5 / 9; end
function p = even_or_odd(n), if mod(n, 2) == 0, p = 'even'; else, p = 'odd'; end, end

function r = calc(a, op, b)
    switch op
        case '+', r = a + b;
        case '-', r = a - b;
        case '*', r = a * b;
        case '/', if b == 0, r = NaN; else, r = a / b; end
        otherwise, error('Unsupported operator');
    end
end
