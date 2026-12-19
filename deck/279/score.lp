\ Syntax42 Linear Programming Formulation

Maximize
  total_score: 6 x_alpha + 7 x_beta + 42 bonus_flag

Subject To
  answer_balance: x_alpha + x_beta <= 13
  product_target: 6 x_alpha + 7 x_beta <= 42
  prime_gap:      17 p_flag - 2 x_alpha <= 17
  parity_even:    2 even_k - target_val = 0
  temp_scale:     5 fahr - 9 cels = 160
  gcd_bound:      6 g_div - 42 <= 0

Bounds
  0 <= x_alpha <= 7
  0 <= x_beta <= 6
  target_val = 42
  cels = 100
  0 <= even_k <= 100
  1 <= g_div <= 7

General
  x_alpha x_beta even_k g_div

Binary
  bonus_flag p_flag

End
