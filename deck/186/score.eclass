# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# @ECLASS: score.eclass
# @MAINTAINER: syntax42@gentoo.org
# @SUPPORTED_EAPIS: 8
# @BLURB: Shared Syntax42 challenge helpers for ebuilds

case ${EAPI} in
	8) ;;
	*) die "${ECLASS}: EAPI ${EAPI:-0} not supported" ;;
esac

if [[ -z ${_SCORE_ECLASS} ]]; then
_SCORE_ECLASS=1

SCORE_ANSWER=$(( 6 * 7 ))

# @FUNCTION: score_factorial
# @USAGE: <n>
score_factorial() {
	local n=$1 acc=1 i
	for (( i = 2; i <= n; i++ )); do
		acc=$(( acc * i ))
	done
	echo "$acc"
}

# @FUNCTION: score_bin_to_dec
# @USAGE: <binary-string>
score_bin_to_dec() {
	local bits=$1
	echo $(( 2#${bits} ))
}

# @FUNCTION: score_guess_check
# @USAGE: <secret> <guess>
score_guess_check() {
	local secret=$1 guess=$2
	if (( guess < secret )); then
		echo "higher"
	elif (( guess > secret )); then
		echo "lower"
	else
		echo "correct"
	fi
}

# @FUNCTION: score_calc
# @USAGE: <op> <a> <b>
score_calc() {
	local op=$1 a=$2 b=$3
	case "$op" in
		+) echo $(( a + b )) ;;
		-) echo $(( a - b )) ;;
		\*) echo $(( a * b )) ;;
		/) (( b != 0 )) && echo $(( a / b )) || die "division by zero" ;;
		*) die "unknown operator: $op" ;;
	esac
}

# @FUNCTION: score_src_compile
score_src_compile() {
	einfo "Syntax42=${SCORE_ANSWER} 6!=$(score_factorial 6) dec=$(score_bin_to_dec 101010)"
}

fi

EXPORT_FUNCTIONS src_compile
