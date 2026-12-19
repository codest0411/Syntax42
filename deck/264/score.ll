define i32 @multiply(i32 %a, i32 %b) {
entry:
  %res = mul i32 %a, %b
  ret i32 %res
}

define i32 @fib(i32 %n) {
entry:
  %cmp0 = icmp sle i32 %n, 0
  br i1 %cmp0, label %done_zero, label %loop

done_zero:
  ret i32 0

loop:
  %i = phi i32 [ 0, %entry ], [ %i_next, %loop ]
  %a = phi i32 [ 0, %entry ], [ %b, %loop ]
  %b = phi i32 [ 1, %entry ], [ %sum, %loop ]
  %sum = add i32 %a, %b
  %i_next = add i32 %i, 1
  %cond = icmp slt i32 %i_next, %n
  br i1 %cond, label %loop, label %exit

exit:
  ret i32 %b
}

define i1 @is_prime(i32 %n) {
entry:
  %lt2 = icmp slt i32 %n, 2
  br i1 %lt2, label %not_prime, label %loop_init

loop_init:
  br label %loop

loop:
  %d = phi i32 [ 2, %loop_init ], [ %d_next, %step ]
  %sq = mul i32 %d, %d
  %done = icmp sgt i32 %sq, %n
  br i1 %done, label %prime, label %check

check:
  %rem = srem i32 %n, %d
  %div = icmp eq i32 %rem, 0
  br i1 %div, label %not_prime, label %step

step:
  %d_next = add i32 %d, 1
  br label %loop

prime:
  ret i1 true

not_prime:
  ret i1 false
}

define i64 @factorial(i64 %n) {
entry:
  br label %loop

loop:
  %i = phi i64 [ 1, %entry ], [ %i_next, %body ]
  %acc = phi i64 [ 1, %entry ], [ %acc_next, %body ]
  %done = icmp sgt i64 %i, %n
  br i1 %done, label %exit, label %body

body:
  %acc_next = mul i64 %acc, %i
  %i_next = add i64 %i, 1
  br label %loop

exit:
  ret i64 %acc
}

define i32 @gcd(i32 %a, i32 %b) {
entry:
  br label %loop

loop:
  %x = phi i32 [ %a, %entry ], [ %y, %step ]
  %y = phi i32 [ %b, %entry ], [ %r, %step ]
  %zero = icmp eq i32 %y, 0
  br i1 %zero, label %exit, label %step

step:
  %r = srem i32 %x, %y
  br label %loop

exit:
  ret i32 %x
}

define i1 @is_even(i32 %n) {
entry:
  %r = and i32 %n, 1
  %even = icmp eq i32 %r, 0
  ret i1 %even
}

define double @c_to_f(double %c) {
entry:
  %scaled = fmul double %c, 9.0
  %div5 = fdiv double %scaled, 5.0
  %res = fadd double %div5, 32.0
  ret double %res
}

define i32 @main() {
entry:
  %ans = call i32 @multiply(i32 6, i32 7)
  ret i32 %ans
}
