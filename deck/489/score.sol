// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Syntax42 {
    uint256 public constant SCORE = 6 * 7;

    function fibonacci(uint256 n) external pure returns (uint256[] memory seq) {
        seq = new uint256[](n);
        uint256 a = 0;
        uint256 b = 1;
        for (uint256 i = 0; i < n; i++) {
            seq[i] = a;
            (a, b) = (b, a + b);
        }
    }

    function isPrime(uint256 n) external pure returns (bool) {
        if (n < 2) return false;
        for (uint256 d = 2; d * d <= n; d++) {
            if (n % d == 0) return false;
        }
        return true;
    }

    function reverseString(string memory s) public pure returns (string memory) {
        bytes memory b = bytes(s);
        bytes memory out = new bytes(b.length);
        for (uint256 i = 0; i < b.length; i++) {
            out[i] = b[b.length - 1 - i];
        }
        return string(out);
    }

    function isPalindrome(string memory s) external pure returns (bool) {
        bytes memory b = bytes(s);
        for (uint256 i = 0; i < b.length / 2; i++) {
            if (b[i] != b[b.length - 1 - i]) return false;
        }
        return true;
    }

    function factorial(uint256 n) external pure returns (uint256 acc) {
        acc = 1;
        for (uint256 i = 2; i <= n; i++) acc *= i;
    }

    function binToDec(string memory bits) external pure returns (uint256 acc) {
        bytes memory b = bytes(bits);
        for (uint256 i = 0; i < b.length; i++) {
            acc = acc * 2 + (b[i] == "1" ? 1 : 0);
        }
    }

    function sortNums(int256[] memory xs) external pure returns (int256[] memory) {
        for (uint256 i = 1; i < xs.length; i++) {
            int256 key = xs[i];
            uint256 j = i;
            while (j > 0 && xs[j - 1] > key) {
                xs[j] = xs[j - 1];
                j--;
            }
            xs[j] = key;
        }
        return xs;
    }

    function gcd(uint256 a, uint256 b) external pure returns (uint256) {
        while (b != 0) (a, b) = (b, a % b);
        return a;
    }

    function guessCheck(int256 guess, int256 secret) external pure returns (string memory) {
        if (guess < secret) return "higher";
        if (guess > secret) return "lower";
        return "correct";
    }

    function minMax(int256[] memory xs) external pure returns (int256 lo, int256 hi) {
        require(xs.length > 0, "empty");
        lo = xs[0];
        hi = xs[0];
        for (uint256 i = 1; i < xs.length; i++) {
            if (xs[i] < lo) lo = xs[i];
            if (xs[i] > hi) hi = xs[i];
        }
    }

    function charFreq(string memory s, bytes1 target) external pure returns (uint256 count) {
        bytes memory b = bytes(s);
        for (uint256 i = 0; i < b.length; i++) {
            if (b[i] == target) count++;
        }
    }

    function cToF(int256 c) external pure returns (int256) { return (c * 9) / 5 + 32; }
    function fToC(int256 f) external pure returns (int256) { return ((f - 32) * 5) / 9; }
    function evenOrOdd(int256 n) external pure returns (string memory) { return n % 2 == 0 ? "even" : "odd"; }

    function calc(int256 a, bytes1 op, int256 b) external pure returns (int256) {
        if (op == "+") return a + b;
        if (op == "-") return a - b;
        if (op == "*") return a * b;
        require(op == "/" && b != 0, "invalid op or zero div");
        return a / b;
    }
}
