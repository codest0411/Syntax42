virtual patch

@fold_score@
@@
@@
- 6 * 7
+ 42

@simplify_even_check@
expression E;
@@
- (E % 2) == 0
+ ((E & 1) == 0)

@guard_calc_division@
identifier fn;
expression a, b;
identifier op;
@@
  fn(...) {
  <+...
  if (op == '/') {
+     if (b == 0)
+         return 0;
      return a / b;
  }
  ...+>
  }

@use_gcd_helper@
expression a, b, t;
@@
- while (b != 0) {
-     t = a % b;
-     a = b;
-     b = t;
- }
+ a = gcd(a, b);

@normalize_temp_macro@
expression c;
@@
- ((c * 9.0) / 5.0) + 32.0
+ C_TO_F(c)
