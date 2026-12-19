mtype = { OP_ADD, OP_SUB, OP_MUL, OP_DIV, RES_HIGHER, RES_LOWER, RES_CORRECT };

chan calc_ch = [2] of { mtype, int, int };
chan out_ch  = [2] of { int };

proctype CalcWorker() {
    mtype op; int a; int b; int r;
    calc_ch ? op, a, b;
    if
    :: op == OP_ADD -> r = a + b
    :: op == OP_SUB -> r = a - b
    :: op == OP_MUL -> r = a * b
    :: op == OP_DIV -> assert(b != 0); r = a / b
    fi;
    out_ch ! r
}

init {
    int score = 6 * 7;
    assert(score == 42);

    /* Fibonacci(10) */
    int a = 0; int b = 1; int i = 0; int t;
    do :: i < 10 -> t = a + b; a = b; b = t; i++ :: else -> break od;
    assert(a == 55);

    /* GCD(48, 18) */
    int gx = 48; int gy = 18;
    do :: gy != 0 -> t = gx % gy; gx = gy; gy = t :: else -> break od;
    assert(gx == 6);

    /* Guess convergence toward 42 */
    int guess = 39; mtype status;
    do
    :: guess < score -> status = RES_HIGHER; guess++
    :: guess > score -> status = RES_LOWER; guess--
    :: else -> status = RES_CORRECT; break
    od;
    assert(status == RES_CORRECT && (score % 2 == 0));

    /* Calculator via channel */
    run CalcWorker();
    calc_ch ! OP_MUL, 21, 2;
    int calc_res;
    out_ch ? calc_res;
    assert(calc_res == 42);
    printf("score=%d fib=%d gcd=%d calc=%d\n", score, a, gx, calc_res)
}
