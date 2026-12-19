access(all) contract Syntax42 {
    access(all) fun answer(): Int { return 6 * 7 }

    access(all) fun fib(_ n: Int): [Int] {
        let seq: [Int] = []
        var a = 0
        var b = 1
        var i = 0
        while i < n {
            seq.append(a)
            let next = a + b
            a = b
            b = next
            i = i + 1
        }
        return seq
    }

    access(all) fun isPrime(_ n: Int): Bool {
        if n < 2 { return false }
        var d = 2
        while d * d <= n {
            if n % d == 0 { return false }
            d = d + 1
        }
        return true
    }

    access(all) fun reverseStr(_ s: String): String {
        var out = ""
        var i = s.length - 1
        while i >= 0 {
            out = out.concat(s.slice(from: i, upTo: i + 1))
            i = i - 1
        }
        return out
    }

    access(all) fun isPalindrome(_ s: String): Bool {
        return s == self.reverseStr(s)
    }

    access(all) fun factorial(_ n: Int): Int {
        var acc = 1
        var i = 2
        while i <= n { acc = acc * i; i = i + 1 }
        return acc
    }

    access(all) fun binToDec(_ bits: String): Int {
        var val = 0
        var i = 0
        while i < bits.length {
            let ch = bits.slice(from: i, upTo: i + 1)
            val = val * 2 + (ch == "1" ? 1 : 0)
            i = i + 1
        }
        return val
    }

    access(all) fun sortInts(_ input: [Int]): [Int] {
        let arr = input
        var i = 1
        while i < arr.length {
            let key = arr[i]
            var j = i - 1
            while j >= 0 && arr[j] > key {
                arr[j + 1] = arr[j]
                j = j - 1
            }
            arr[j + 1] = key
            i = i + 1
        }
        return arr
    }

    access(all) fun gcd(_ a: Int, _ b: Int): Int {
        var x = a; var y = b
        while y != 0 { let t = x % y; x = y; y = t }
        return x
    }

    access(all) fun guess(_ target: Int, _ g: Int): String {
        if g < target { return "higher" }
        if g > target { return "lower" }
        return "correct"
    }

    access(all) fun minMax(_ arr: [Int]): [Int] {
        var mn = arr[0]; var mx = arr[0]
        for x in arr {
            if x < mn { mn = x }
            if x > mx { mx = x }
        }
        return [mn, mx]
    }

    access(all) fun charFreq(_ s: String): {String: Int} {
        let freq: {String: Int} = {}
        var i = 0
        while i < s.length {
            let ch = s.slice(from: i, upTo: i + 1)
            freq[ch] = (freq[ch] ?? 0) + 1
            i = i + 1
        }
        return freq
    }

    access(all) fun cToF(_ c: Fix64): Fix64 { return c * 9.0 / 5.0 + 32.0 }
    access(all) fun fToC(_ f: Fix64): Fix64 { return (f - 32.0) * 5.0 / 9.0 }
    access(all) fun evenOrOdd(_ n: Int): String { return n % 2 == 0 ? "even" : "odd" }

    access(all) fun calc(_ op: String, _ a: Fix64, _ b: Fix64): Fix64 {
        switch op {
            case "+": return a + b
            case "-": return a - b
            case "*": return a * b
            case "/": return b == 0.0 ? 0.0 : a / b
            default: return 0.0
        }
    }
}
