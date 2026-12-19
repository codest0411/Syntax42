(module
  (func (export "score") (result i32)
    i32.const 6
    i32.const 7
    i32.mul)

  (func (export "fib") (param $n i32) (result i32)
    (local $a i32) (local $b i32) (local $i i32) (local $t i32)
    (if (i32.eq (local.get $n) (i32.const 0)) (then (return (i32.const 0))))
    (local.set $b (i32.const 1))
    (local.set $i (i32.const 2))
    (block $done
      (loop $loop
        (br_if $done (i32.gt_s (local.get $i) (local.get $n)))
        (local.set $t (i32.add (local.get $a) (local.get $b)))
        (local.set $a (local.get $b))
        (local.set $b (local.get $t))
        (local.set $i (i32.add (local.get $i) (i32.const 1)))
        (br $loop)))
    (local.get $b))

  (func (export "is_prime") (param $n i32) (result i32)
    (local $d i32)
    (if (i32.lt_s (local.get $n) (i32.const 2)) (then (return (i32.const 0))))
    (local.set $d (i32.const 2))
    (block $done
      (loop $loop
        (br_if $done (i32.gt_s (i32.mul (local.get $d) (local.get $d)) (local.get $n)))
        (if (i32.eqz (i32.rem_s (local.get $n) (local.get $d))) (then (return (i32.const 0))))
        (local.set $d (i32.add (local.get $d) (i32.const 1)))
        (br $loop)))
    (i32.const 1))

  (func $fact (export "factorial") (param $n i32) (result i32)
    (if (result i32) (i32.le_s (local.get $n) (i32.const 1))
      (then (i32.const 1))
      (else (i32.mul (local.get $n) (call $fact (i32.sub (local.get $n) (i32.const 1)))))))

  (func $gcd (export "gcd") (param $a i32) (param $b i32) (result i32)
    (if (result i32) (i32.eqz (local.get $b))
      (then (local.get $a))
      (else (call $gcd (local.get $b) (i32.rem_s (local.get $a) (local.get $b))))))

  (func (export "c_to_f") (param $c f64) (result f64)
    (f64.add (f64.div (f64.mul (local.get $c) (f64.const 9.0)) (f64.const 5.0)) (f64.const 32.0)))

  (func (export "is_even") (param $n i32) (result i32)
    (i32.eqz (i32.and (local.get $n) (i32.const 1))))

  (func (export "calc") (param $a i32) (param $b i32) (param $op i32) (result i32)
    (if (i32.eq (local.get $op) (i32.const 0)) (then (return (i32.add (local.get $a) (local.get $b)))))
    (if (i32.eq (local.get $op) (i32.const 1)) (then (return (i32.sub (local.get $a) (local.get $b)))))
    (if (i32.eq (local.get $op) (i32.const 2)) (then (return (i32.mul (local.get $a) (local.get $b)))))
    (if (i32.and (i32.eq (local.get $op) (i32.const 3)) (i32.ne (local.get $b) (i32.const 0)))
      (then (return (i32.div_s (local.get $a) (local.get $b)))))
    (i32.const 0))
)
(assert_return (invoke "score") (i32.const 42))
(assert_return (invoke "fib" (i32.const 7)) (i32.const 13))
(assert_return (invoke "is_prime" (i32.const 29)) (i32.const 1))
(assert_return (invoke "factorial" (i32.const 5)) (i32.const 120))
(assert_return (invoke "gcd" (i32.const 42) (i32.const 30)) (i32.const 6))
(assert_return (invoke "c_to_f" (f64.const 100.0)) (f64.const 212.0))
(assert_return (invoke "is_even" (i32.const 42)) (i32.const 1))
(assert_return (invoke "calc" (i32.const 6) (i32.const 7) (i32.const 2)) (i32.const 42))
