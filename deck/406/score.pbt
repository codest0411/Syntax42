forward
global type n_syntax42 from nonvisualobject
end type
end forward

global type n_syntax42 from nonvisualobject
end type
global n_syntax42 n_syntax42

forward prototypes
public function long of_fib (long al_n)
public function boolean of_is_prime (long al_n)
public function string of_reverse (string as_text)
public function longlong of_factorial (long al_n)
public function long of_bin_to_dec (string as_bits)
public function long of_gcd (long al_a, long al_b)
public function string of_guess_check (long al_guess, long al_target)
public function double of_c_to_f (double ad_c)
public function string of_even_or_odd (long al_n)
public function double of_calc (double ad_a, double ad_b, string as_op)
end prototypes

public function long of_fib (long al_n);
long ll_a = 0, ll_b = 1, ll_i, ll_t
for ll_i = 1 to al_n
	ll_t = ll_a + ll_b
	ll_a = ll_b
	ll_b = ll_t
next
return ll_a
end function

public function boolean of_is_prime (long al_n);
long ll_d
if al_n < 2 then return false
for ll_d = 2 to integer(sqrt(al_n))
	if mod(al_n, ll_d) = 0 then return false
next
return true
end function

public function string of_reverse (string as_text);
return reverse(as_text)
end function

public function longlong of_factorial (long al_n);
longlong ll_res = 1
long ll_i
for ll_i = 2 to al_n
	ll_res *= ll_i
next
return ll_res
end function

public function long of_bin_to_dec (string as_bits);
long ll_val = 0, ll_i
for ll_i = 1 to len(as_bits)
	ll_val = ll_val * 2
	if mid(as_bits, ll_i, 1) = "1" then ll_val += 1
next
return ll_val
end function

public function long of_gcd (long al_a, long al_b);
long ll_t
do while al_b <> 0
	ll_t = mod(al_a, al_b)
	al_a = al_b
	al_b = ll_t
loop
return al_a
end function

public function string of_guess_check (long al_guess, long al_target);
if al_guess < al_target then return "higher"
if al_guess > al_target then return "lower"
return "correct"
end function

public function double of_c_to_f (double ad_c);
return ad_c * 9.0 / 5.0 + 32.0
end function

public function string of_even_or_odd (long al_n);
if mod(al_n, 2) = 0 then return "even"
return "odd"
end function

public function double of_calc (double ad_a, double ad_b, string as_op);
choose case as_op
	case "+"
		return ad_a + ad_b
	case "-"
		return ad_a - ad_b
	case "*"
		return ad_a * ad_b
	case "/"
		if ad_b <> 0 then return ad_a / ad_b
end choose
return 0.0
end function

on n_syntax42.create
call super::create
long ll_score, ll_nums[] = {9, 2, 7, 4, 1}
ll_score = 6 * 7
MessageBox("Syntax42", "score=" + string(ll_score) + " fib=" + string(of_fib(10)) + " gcd=" + string(of_gcd(48, 18)))
end on
