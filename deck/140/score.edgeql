with
  answer := 6 * 7,
  nums := [9, 2, 7, 4, 1],
  word := 'radar',
  rev_word := array_join(
    array_agg((for i in range_unpack(range(0, len(word))) select word[len(word) - 1 - i])),
    ''
  ),
  prime_cand := 29,
  is_prime := prime_cand >= 2 and all(
    (for d in range_unpack(range(2, prime_cand)) select prime_cand % d != 0 if d * d <= prime_cand else true)
  ),
  bits := '101010',
  bin_dec := sum((
    for i in range_unpack(range(0, len(bits)))
    select (1 if bits[i] = '1' else 0) * (2 ^ (len(bits) - 1 - i))
  )),
  temp_c := 100.0,
  target := 42,
  guess := 40,
  op := '*',
  lhs := 6.0,
  rhs := 7.0
select {
  answer := answer,
  is_prime := is_prime,
  palindrome := word = rev_word,
  bin_dec := bin_dec,
  sorted := array_agg((select x := array_unpack(nums) order by x asc)),
  min_val := min(array_unpack(nums)),
  max_val := max(array_unpack(nums)),
  guess := 'higher' if guess < target else ('lower' if guess > target else 'correct'),
  temp_f := temp_c * 9.0 / 5.0 + 32.0,
  temp_c_back := (212.0 - 32.0) * 5.0 / 9.0,
  parity := 'even' if answer % 2 = 0 else 'odd',
  calc := (
    lhs + rhs if op = '+' else
    lhs - rhs if op = '-' else
    lhs * rhs if op = '*' else
    (lhs / rhs if rhs != 0.0 else 0.0)
  )
};
