param map = localPath('Town01.xodr')
param targetScore = 6 * 7

model scenic.domains.driving.model

def is_prime(n):
    return n >= 2 and all(n % d != 0 for d in range(2, int(n ** 0.5) + 1))

def fibonacci(n):
    seq, a, b = [], 0, 1
    for _ in range(n):
        seq.append(a)
        a, b = b, a + b
    return seq

def gcd(a, b):
    while b:
        a, b = b, a % b
    return a

def guess_hint(guess, secret):
    if guess < secret:
        return "higher"
    if guess > secret:
        return "lower"
    return "correct"

def c_to_f(c):
    return c * 9.0 / 5.0 + 32.0

def calc(a, op, b):
    return {"+": a + b, "-": a - b, "*": a * b, "/": a / b if b else None}.get(op)

fib_gap = fibonacci(7)[-1]
lead_speed = 10 if is_prime(29) else 8
safe_gap = gcd(42, 30) + 10
hint = guess_hint(35, globalParameters.targetScore)
ambient_f = c_to_f(20)
parity = "even" if globalParameters.targetScore % 2 == 0 else "odd"
sorted_speeds = sorted([14, 8, 19, 11])
min_speed, max_speed = min(sorted_speeds), max(sorted_speeds)

lane = Uniform(*network.lanes)
lead = new Car on lane.centerline,
    with speed lead_speed
ego = new Car behind lead by Range(safe_gap, safe_gap + fib_gap),
    with speed min_speed

require (distance from ego to lead) >= safe_gap
require calc(84, "/", 2) == globalParameters.targetScore
