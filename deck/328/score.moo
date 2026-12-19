"Syntax42 MOO verb implementation";
answer = 6 * 7;

"Fibonacci sequence";
a = 0; b = 1;
for i in [1..10]
  t = a + b; a = b; b = t;
endfor
fib10 = a;

"Prime checker for n = 17";
n = 17; is_prime = n > 1; d = 2;
while (is_prime && d * d <= n)
  if (n % d == 0) is_prime = 0; endif
  d = d + 1;
endwhile

"Reverse and palindrome check";
word = "radar"; rev = "";
for i in [1..length(word)]
  rev = word[i] + rev;
endfor
is_pal = word == rev;

"Factorial of 6 and binary 101010 -> decimal";
fact6 = 1;
for i in [2..6] fact6 = fact6 * i; endfor
bits = "101010"; dec = 0;
for i in [1..length(bits)] dec = dec * 2 + toint(bits[i]); endfor

"GCD(84, 30) and number guess check";
ga = 84; gb = 30;
while (gb != 0) gt = ga % gb; ga = gb; gb = gt; endwhile
guess = 40;
hint = guess < answer ? "higher" | (guess > answer ? "lower" | "correct");

"Array sort & min/max";
nums = {9, 3, 7, 1, 5};
for i in [1..length(nums) - 1]
  for j in [1..length(nums) - i]
    if (nums[j] > nums[j + 1])
      tmp = nums[j]; nums[j] = nums[j + 1]; nums[j + 1] = tmp;
    endif
  endfor
endfor

temp_f = 25.0 * 9.0 / 5.0 + 32.0;
even_flag = answer % 2 == 0;
player:tell("42=", answer, " fib=", fib10, " prime=", is_prime, " pal=", is_pal,
            " fact=", fact6, " rev=", rev, " dec=", dec, " gcd=", ga,
            " hint=", hint, " minmax=", nums[1], "/", nums[$], " F=", temp_f, " even=", even_flag);
return answer;
