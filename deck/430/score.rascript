// Syntax42 challenges in RetroAchievements RAScript
score_addr = dword(0x001042)
guess_addr = byte(0x001046)
temp_c_addr = byte(0x001048)

function fib(n) {
    a = 0
    b = 1
    for i in range(1, n) {
        t = a + b
        a = b
        b = t
    }
    return a
}

function is_prime(n) {
    if (n < 2) return false
    for d in range(2, n - 1) {
        if (d * d <= n && n % d == 0) return false
    }
    return true
}

function factorial(n) {
    r = 1
    for i in range(2, n) r = r * i
    return r
}

function gcd(a, b) {
    result = a
    x = b
    for i in range(1, 32) {
        if (x != 0) {
            t = result % x
            result = x
            x = t
        }
    }
    return result
}

function c_to_f(c) => c * 9 / 5 + 32

achievement(
    title = "Answer to Everything",
    description = "Reach score 6 * 7 = 42 with even parity and prime stage 29",
    points = 5,
    trigger = score_addr == 6 * 7 && score_addr % 2 == 0 && guess_addr == score_addr
)

leaderboard(
    title = "High Score",
    description = "Highest Syntax42 score",
    start = score_addr == 42,
    cancel = always_false(),
    submit = always_true(),
    value = score_addr
)

rich_presence_display("Score: {0} | TempF: {1}",
    rich_presence_value("Score", score_addr),
    rich_presence_value("Temp", c_to_f(temp_c_addr))
)
