program syntax42
  implicit none
  integer :: arr(5) = [42, 7, 19, 3, 25]
  integer :: lo, hi, freq(128)

  print *, "Answer:", 6 * 7
  print *, "Fib(10):", fib(10)
  print *, "Prime(29):", is_prime(29)
  print *, "Palindrome:", is_palindrome("racecar")
  print *, "Factorial(6):", factorial(6)
  print *, "Reverse:", reverse_str("Syntax42")
  print *, "Bin2Dec:", bin_to_dec("101010")
  call sort_array(arr)
  print *, "Sorted:", arr
  print *, "GCD:", gcd(84, 30)
  print *, "Guess:", guess_check(42, 30)
  lo = minval(arr); hi = maxval(arr)
  print *, "MinMax:", lo, hi
  freq = char_freq("syntax42")
  print *, "C->F:", c_to_f(20.0), "F->C:", f_to_c(68.0)
  print *, "Even(42):", is_even(42)
  print *, "Calc:", calc("+", 35.0, 7.0)
contains
  recursive integer function fib(n) result(res)
    integer, intent(in) :: n
    if (n <= 1) then; res = n; else; res = fib(n - 1) + fib(n - 2); end if
  end function

  logical function is_prime(n)
    integer, intent(in) :: n
    integer :: d
    if (n < 2) then; is_prime = .false.; return; end if
    is_prime = .true.
    do d = 2, int(sqrt(real(n)))
      if (mod(n, d) == 0) then; is_prime = .false.; return; end if
    end do
  end function

  function reverse_str(s) result(r)
    character(len=*), intent(in) :: s
    character(len=len(s)) :: r
    integer :: i, n
    n = len(s)
    do i = 1, n; r(i:i) = s(n - i + 1:n - i + 1); end do
  end function

  logical function is_palindrome(s)
    character(len=*), intent(in) :: s
    is_palindrome = (s == reverse_str(s))
  end function

  integer function factorial(n)
    integer, intent(in) :: n
    integer :: i
    factorial = 1
    do i = 2, n; factorial = factorial * i; end do
  end function

  integer function bin_to_dec(bits)
    character(len=*), intent(in) :: bits
    integer :: i
    bin_to_dec = 0
    do i = 1, len(bits)
      bin_to_dec = bin_to_dec * 2 + merge(1, 0, bits(i:i) == "1")
    end do
  end function

  subroutine sort_array(a)
    integer, intent(inout) :: a(:)
    integer :: i, j, tmp
    do i = 1, size(a) - 1
      do j = i + 1, size(a)
        if (a(j) < a(i)) then; tmp = a(i); a(i) = a(j); a(j) = tmp; end if
      end do
    end do
  end subroutine

  recursive integer function gcd(a, b) result(g)
    integer, intent(in) :: a, b
    if (b == 0) then; g = a; else; g = gcd(b, mod(a, b)); end if
  end function

  function guess_check(secret, g) result(msg)
    integer, intent(in) :: secret, g
    character(len=7) :: msg
    if (g < secret) then; msg = "higher"; else if (g > secret) then; msg = "lower"; else; msg = "correct"; end if
  end function

  function char_freq(s) result(counts)
    character(len=*), intent(in) :: s
    integer :: counts(128), i, code
    counts = 0
    do i = 1, len(s)
      code = iachar(s(i:i))
      if (code >= 1 .and. code <= 128) counts(code) = counts(code) + 1
    end do
  end function

  real function c_to_f(c); real, intent(in) :: c; c_to_f = c * 9.0 / 5.0 + 32.0; end function
  real function f_to_c(f); real, intent(in) :: f; f_to_c = (f - 32.0) * 5.0 / 9.0; end function
  logical function is_even(n); integer, intent(in) :: n; is_even = (mod(n, 2) == 0); end function

  real function calc(op, a, b)
    character(len=1), intent(in) :: op
    real, intent(in) :: a, b
    select case (op)
    case ("+"); calc = a + b
    case ("-"); calc = a - b
    case ("*"); calc = a * b
    case ("/"); calc = a / b
    case default; calc = 0.0
    end select
  end function
end program syntax42
