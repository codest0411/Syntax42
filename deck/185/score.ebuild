# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Syntax42 polyglot challenge suite"
HOMEPAGE="https://example.org/syntax42"
SRC_URI="https://example.org/syntax42-${PV}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="test"
RESTRICT="!test? ( test )"

syntax42_answer() {
	echo $(( 6 * 7 ))
}

syntax42_fib() {
	local n=$1 a=0 b=1 i nxt
	for (( i = 0; i < n; i++ )); do
		printf "%d " "$a"
		nxt=$(( a + b ))
		a=$b
		b=$nxt
	done
	printf "\n"
}

syntax42_is_prime() {
	local n=$1 d=2
	(( n < 2 )) && return 1
	while (( d * d <= n )); do
		(( n % d == 0 )) && return 1
		(( d++ ))
	done
	return 0
}

syntax42_gcd() {
	local a=$1 b=$2 t
	while (( b != 0 )); do
		t=$(( a % b ))
		a=$b
		b=$t
	done
	echo "$a"
}

syntax42_even_odd() {
	(( $1 % 2 == 0 )) && echo "even" || echo "odd"
}

syntax42_c_to_f() {
	echo $(( ($1 * 9) / 5 + 32 ))
}

src_compile() {
	einfo "Building Syntax42 answer=$(syntax42_answer)"
}

src_test() {
	[[ $(syntax42_answer) -eq 42 ]] || die "answer check failed"
	syntax42_is_prime 29 || die "prime check failed"
	[[ $(syntax42_gcd 84 30) -eq 6 ]] || die "gcd check failed"
	[[ $(syntax42_even_odd 42) == "even" ]] || die "parity check failed"
}
