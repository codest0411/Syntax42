theory Score
  imports Main
begin

definition answer :: nat where
  "answer = 6 * 7"

fun fib :: "nat \<Rightarrow> nat" where
  "fib 0 = 0"
| "fib (Suc 0) = 1"
| "fib (Suc (Suc n)) = fib (Suc n) + fib n"

fun fib_seq :: "nat \<Rightarrow> nat list" where
  "fib_seq n = map fib [0..<n]"

definition has_divisor :: "nat \<Rightarrow> nat \<Rightarrow> bool" where
  "has_divisor n d = (n mod d = 0)"

definition is_prime :: "nat \<Rightarrow> bool" where
  "is_prime n = (n \<ge> 2 \<and> (\<forall>d \<in> {2..<n}. n mod d \<noteq> 0))"

fun rev_list :: "'a list \<Rightarrow> 'a list" where
  "rev_list [] = []"
| "rev_list (x # xs) = rev_list xs @ [x]"

definition is_palin :: "char list \<Rightarrow> bool" where
  "is_palin s = (s = rev_list s)"

fun fact :: "nat \<Rightarrow> nat" where
  "fact 0 = 1"
| "fact (Suc n) = Suc n * fact n"

fun bin_to_dec :: "nat list \<Rightarrow> nat" where
  "bin_to_dec [] = 0"
| "bin_to_dec (b # bs) = b * 2 ^ length bs + bin_to_dec bs"

fun ins :: "nat \<Rightarrow> nat list \<Rightarrow> nat list" where
  "ins x [] = [x]"
| "ins x (y # ys) = (if x \<le> y then x # y # ys else y # ins x ys)"

fun isort :: "nat list \<Rightarrow> nat list" where
  "isort [] = []"
| "isort (x # xs) = ins x (isort xs)"

fun gcd_euclid :: "nat \<Rightarrow> nat \<Rightarrow> nat" where
  "gcd_euclid a 0 = a"
| "gcd_euclid a (Suc b) = gcd_euclid (Suc b) (a mod Suc b)"

definition guess_check :: "int \<Rightarrow> int \<Rightarrow> string" where
  "guess_check target g = (if g < target then ''higher'' else if g > target then ''lower'' else ''correct'')"

fun list_minmax :: "int list \<Rightarrow> int \<times> int" where
  "list_minmax [] = (0, 0)"
| "list_minmax [x] = (x, x)"
| "list_minmax (x # xs) = (let (mn, mx) = list_minmax xs in (min x mn, max x mx))"

definition c_to_f :: "int \<Rightarrow> int" where
  "c_to_f c = (c * 9) div 5 + 32"

definition is_even :: "nat \<Rightarrow> bool" where
  "is_even n = (n mod 2 = 0)"

fun calc :: "int \<Rightarrow> char \<Rightarrow> int \<Rightarrow> int option" where
  "calc a (CHR ''+'') b = Some (a + b)"
| "calc a (CHR ''-'') b = Some (a - b)"
| "calc a (CHR ''*'') b = Some (a * b)"
| "calc a (CHR ''/'') b = (if b = 0 then None else Some (a div b))"
| "calc _ _ _ = None"

lemma answer_is_42: "answer = 42"
  by (simp add: answer_def)

lemma fact_rev_inv: "rev_list (rev_list xs) = xs"
  by (induction xs) simp_all

value "answer"
value "fib_seq 7"
value "fact 6"
value "isort [5, 1, 4, 2, 8]"
value "gcd_euclid 42 18"

end
