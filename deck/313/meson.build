project(
  'syntax42',
  'c',
  version : '1.0.0',
  meson_version : '>=1.1.0',
  default_options : ['warning_level=2', 'c_std=c11'],
)

answer = 6 * 7
fib_prev = 0
fib_curr = 1
foreach _i : range(10)
  next_val = fib_prev + fib_curr
  fib_prev = fib_curr
  fib_curr = next_val
endforeach

fact6 = 1
foreach k : range(2, 7)
  fact6 = fact6 * k
endforeach

nums = [9, 3, 7, 1, 5]
num_min = nums[0]
num_max = nums[0]
foreach v : nums
  if v < num_min
    num_min = v
  elif v > num_max
    num_max = v
  endif
endforeach

guess = 40
guess_hint = guess < answer ? 'higher' : (guess > answer ? 'lower' : 'correct')
parity = (answer % 2 == 0) ? 'even' : 'odd'

cc = meson.get_compiler('c')
m_dep = cc.find_library('m', required : false)

summary(
  {
    'Answer' : answer,
    'Fib(10)' : fib_prev,
    'Factorial(6)' : fact6,
    'Min / Max' : '@0@ / @1@'.format(num_min, num_max),
    'Guess(40)' : guess_hint,
    'Parity' : parity,
    'Math lib' : m_dep.found(),
  },
  section : 'Syntax42',
)
