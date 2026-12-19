package syntax42 {
    import system.Application;

    public class ScoreApp extends Application {
        public function multiply(a:int, b:int):int {
            return a * b;
        }

        public function fibonacci(n:int):Vector.<int> {
            var out:Vector.<int> = new Vector.<int>();
            var a:int = 0;
            var b:int = 1;
            for (var i:int = 0; i < n; i++) {
                out.push(a);
                var nxt:int = a + b;
                a = b;
                b = nxt;
            }
            return out;
        }

        public function isPrime(n:int):Boolean {
            if (n < 2) return false;
            for (var d:int = 2; d * d <= n; d++) {
                if (n % d == 0) return false;
            }
            return true;
        }

        public function revStr(s:String):String {
            var out:String = "";
            for (var i:int = s.length - 1; i >= 0; i--) {
                out += s.charAt(i);
            }
            return out;
        }

        public function isPalindrome(s:String):Boolean {
            var lower:String = s.toLowerCase();
            return lower == revStr(lower);
        }

        public function factorial(n:int):Number {
            var res:Number = 1;
            for (var i:int = 2; i <= n; i++) res *= i;
            return res;
        }

        public function binToDec(bits:String):int {
            var acc:int = 0;
            for (var i:int = 0; i < bits.length; i++) {
                acc = acc * 2 + (bits.charAt(i) == "1" ? 1 : 0);
            }
            return acc;
        }

        public function sortNums(xs:Vector.<int>):Vector.<int> {
            var arr:Vector.<int> = xs.concat();
            for (var i:int = 1; i < arr.length; i++) {
                var key:int = arr[i];
                var j:int = i - 1;
                while (j >= 0 && arr[j] > key) {
                    arr[j + 1] = arr[j];
                    j--;
                }
                arr[j + 1] = key;
            }
            return arr;
        }

        public function gcd(a:int, b:int):int {
            while (b != 0) {
                var t:int = a % b;
                a = b;
                b = t;
            }
            return a;
        }

        public function guessCheck(target:int, guess:int):String {
            if (guess < target) return "higher";
            if (guess > target) return "lower";
            return "correct";
        }

        public function minMax(xs:Vector.<int>):Vector.<int> {
            var mn:int = xs[0], mx:int = xs[0];
            for each (var v:int in xs) {
                if (v < mn) mn = v;
                if (v > mx) mx = v;
            }
            return new <int>[mn, mx];
        }

        public function charFreq(s:String):Dictionary.<String, int> {
            var counts:Dictionary.<String, int> = new Dictionary.<String, int>();
            for (var i:int = 0; i < s.length; i++) {
                var ch:String = s.charAt(i);
                counts[ch] = (counts[ch] != null ? counts[ch] : 0) + 1;
            }
            return counts;
        }

        public function cToF(c:Number):Number { return c * 9.0 / 5.0 + 32.0; }
        public function fToC(f:Number):Number { return (f - 32.0) * 5.0 / 9.0; }
        public function evenOrOdd(n:int):String { return (n % 2 == 0) ? "even" : "odd"; }

        public function calc(a:Number, op:String, b:Number):Number {
            if (op == "+") return a + b;
            if (op == "-") return a - b;
            if (op == "*") return a * b;
            if (op == "/" && b != 0) return a / b;
            return NaN;
        }

        override public function run():void {
            trace("mul=" + multiply(6, 7), "prime=" + isPrime(17), "gcd=" + gcd(42, 18));
        }
    }
}
