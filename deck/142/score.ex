defmodule Syntax42 do
  def answer, do: 6 * 7

  def fib(n) do
    Stream.unfold({0, 1}, fn {a, b} -> {a, {b, a + b}} end) |> Enum.take(n)
  end

  def prime?(n) when n < 2, do: false
  def prime?(2), do: true
  def prime?(n), do: not Enum.any?(2..trunc(:math.sqrt(n)), &(rem(n, &1) == 0))

  def reverse_str(s), do: String.reverse(s)
  def palindrome?(s), do: s == String.reverse(s)
  def factorial(n) when n <= 1, do: 1
  def factorial(n), do: Enum.reduce(2..n, 1, &*/2)
  def bin_to_dec(bits), do: String.to_integer(bits, 2)
  def sort_nums(list), do: Enum.sort(list)

  def gcd(a, 0), do: a
  def gcd(a, b), do: gcd(b, rem(a, b))

  def guess_check(target, g) when g < target, do: "higher"
  def guess_check(target, g) when g > target, do: "lower"
  def guess_check(_, _), do: "correct"

  def min_max(list), do: Enum.min_max(list)
  def char_freq(s), do: s |> String.graphemes() |> Enum.frequencies()
  def c_to_f(c), do: c * 9 / 5 + 32
  def f_to_c(f), do: (f - 32) * 5 / 9
  def even_or_odd(n), do: if(rem(n, 2) == 0, do: "even", else: "odd")

  def calc("+", a, b), do: a + b
  def calc("-", a, b), do: a - b
  def calc("*", a, b), do: a * b
  def calc("/", a, b) when b != 0, do: a / b
  def calc(_, _, _), do: nil
end

nums = [9, 2, 7, 4, 1]
IO.inspect(%{
  answer: Syntax42.answer(), fib: Syntax42.fib(8), prime: Syntax42.prime?(29),
  pal: Syntax42.palindrome?("radar"), fact: Syntax42.factorial(6),
  rev: Syntax42.reverse_str("hello"), bin: Syntax42.bin_to_dec("101010"),
  sorted: Syntax42.sort_nums(nums), gcd: Syntax42.gcd(84, 30),
  guess: Syntax42.guess_check(42, 42), minmax: Syntax42.min_max(nums),
  freq: Syntax42.char_freq("syntax42"), f: Syntax42.c_to_f(100),
  c: Syntax42.f_to_c(212), parity: Syntax42.even_or_odd(42), calc: Syntax42.calc("*", 6, 7)
})
