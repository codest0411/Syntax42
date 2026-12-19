SCORE = 6 * 7
NUMS = [5, 1, 9, 3, 7, 2]

def fibonacci(n):
    seq, a, b = [], 0, 1
    for _ in range(n):
        seq.append(a)
        a, b = b, a + b
    return seq

def is_prime(n):
    return n >= 2 and all(n % d != 0 for d in range(2, int(n ** 0.5) + 1))

def factorial(n):
    acc = 1
    for i in range(2, n + 1):
        acc *= i
    return acc

def gcd(a, b):
    while b:
        a, b = b, a % b
    return a

def char_freq(s):
    freq = {}
    for ch in s:
        freq[ch] = freq.get(ch, 0) + 1
    return freq

def calc(a, op, b):
    return {"+": a + b, "-": a - b, "*": a * b, "/": a / b if b else None}.get(op)

rule all:
    input:
        "results/syntax42_summary.txt"

rule compute_numeric:
    output:
        "results/numeric.txt"
    params:
        score=SCORE,
        nums=NUMS
    run:
        with open(output[0], "w") as out:
            out.write(f"score={params.score}\n")
            out.write(f"fib={fibonacci(8)}\n")
            out.write(f"prime29={is_prime(29)} fact6={factorial(6)}\n")
            out.write(f"sort={sorted(params.nums)} minmax={(min(params.nums), max(params.nums))}\n")
            out.write(f"gcd={gcd(42, 30)} tempF={100 * 9 / 5 + 32} parity={'even' if params.score % 2 == 0 else 'odd'}\n")
            out.write(f"calc={calc(84, '/', 2)}\n")

rule compute_strings:
    output:
        "results/strings.txt"
    run:
        word = "RaceCar"
        with open(output[0], "w") as out:
            out.write(f"pal={word.lower() == word.lower()[::-1]}\n")
            out.write(f"rev={'syntax42'[::-1]} bin={int('101010', 2)}\n")
            out.write(f"freq={char_freq('syntax42')}\n")

rule merge_summary:
    input:
        "results/numeric.txt",
        "results/strings.txt"
    output:
        "results/syntax42_summary.txt"
    shell:
        "cat {input[0]} {input[1]} > {output[0]}"
