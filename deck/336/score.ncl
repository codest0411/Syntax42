; Syntax42 in NCAR Command Language (NCL)
undef("fib")
function fib(n:integer)
local a, b, t, i
begin
  a = 0
  b = 1
  do i = 0, n - 1
    t = a + b
    a = b
    b = t
  end do
  return(a)
end

undef("is_prime")
function is_prime(n:integer)
local d
begin
  if (n .lt. 2) then return(False) end if
  d = 2
  do while (d * d .le. n)
    if (n % d .eq. 0) then return(False) end if
    d = d + 1
  end do
  return(True)
end

undef("gcd_val")
function gcd_val(a0:integer, b0:integer)
local a, b, t
begin
  a = abs(a0)
  b = abs(b0)
  do while (b .ne. 0)
    t = a % b
    a = b
    b = t
  end do
  return(a)
end

begin
  answer = 6 * 7
  nums = (/9, 3, 7, 1, 5/)
  sorted = nums
  qsort(sorted)

  tempC = (/0.0, 25.0, 100.0/)
  tempF = tempC * 9.0 / 5.0 + 32.0
  fact6 = product(ispan(1, 6, 1))
  guess = 40
  hint = where(guess .lt. answer, "higher", where(guess .gt. answer, "lower", "correct"))

  print("Answer=" + answer + " Fib10=" + fib(10) + " Prime17=" + is_prime(17))
  print("Fact6=" + fact6 + " GCD=" + gcd_val(84, 30) + " Guess=" + hint)
  print("Min=" + min(nums) + " Max=" + max(nums) + " 25C=" + tempF(1) + "F")
end
