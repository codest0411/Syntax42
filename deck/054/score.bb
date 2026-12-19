SUMMARY = "Syntax42 Polyglot Challenge Verification Recipe"
DESCRIPTION = "Executes Syntax42 numeric and string challenges during BitBake build"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

PV = "1.0"
PR = "r0"

SRC_URI = ""
S = "${WORKDIR}"

SYNTAX42_ANSWER = "${@6 * 7}"
SYNTAX42_PARITY = "${@'even' if (6 * 7) % 2 == 0 else 'odd'}"

python do_syntax42_check () {
    def fib(n):
        a, b = 0, 1
        for _ in range(n):
            a, b = b, a + b
        return a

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

    nums = [42, 7, 19, 3, 25]
    bb.note("42=%s fib(8)=%d prime(17)=%s fact(6)=%d gcd=%d minmax=(%d,%d)" % (
        d.getVar("SYNTAX42_ANSWER"), fib(8), is_prime(17),
        factorial(6), gcd(42, 30), min(nums), max(nums)
    ))
}

addtask syntax42_check before do_compile after do_configure

do_compile() {
    printf 'answer=%s parity=%s\n' "${SYNTAX42_ANSWER}" "${SYNTAX42_PARITY}" > "${B}/score.out"
}

do_install() {
    install -d "${D}${datadir}/syntax42"
    install -m 0644 "${B}/score.out" "${D}${datadir}/syntax42/score.out"
}
