package syntax42 {
    public class Score {
        public static function answer42():int {
            return 6 * 7;
        }

        public static function fibonacci(n:int):Array {
            var seq:Array = [];
            var a:int = 0, b:int = 1;
            for (var i:int = 0; i < n; i++) {
                seq.push(a);
                var next:int = a + b;
                a = b;
                b = next;
            }
            return seq;
        }

        public static function isPrime(n:int):Boolean {
            if (n < 2) return false;
            for (var d:int = 2; d * d <= n; d++) {
                if (n % d == 0) return false;
            }
            return true;
        }

        public static function reverseString(text:String):String {
            var out:String = "";
            for (var i:int = text.length - 1; i >= 0; i--) {
                out += text.charAt(i);
            }
            return out;
        }

        public static function isPalindrome(text:String):Boolean {
            var norm:String = text.toLowerCase();
            return norm == reverseString(norm);
        }

        public static function factorial(n:int):Number {
            var acc:Number = 1;
            for (var i:int = 2; i <= n; i++) acc *= i;
            return acc;
        }

        public static function binaryToDecimal(bits:String):int {
            return parseInt(bits, 2);
        }

        public static function sortNumbers(items:Array):Array {
            var copy:Array = items.concat();
            copy.sort(Array.NUMERIC);
            return copy;
        }

        public static function gcd(a:int, b:int):int {
            while (b != 0) {
                var t:int = a % b;
                a = b;
                b = t;
            }
            return a;
        }

        public static function guessCheck(guess:int, target:int):String {
            if (guess < target) return "higher";
            if (guess > target) return "lower";
            return "correct";
        }

        public static function arrayMinMax(items:Array):Object {
            var minVal:Number = items[0];
            var maxVal:Number = items[0];
            for each (var x:Number in items) {
                if (x < minVal) minVal = x;
                if (x > maxVal) maxVal = x;
            }
            return { min: minVal, max: maxVal };
        }

        public static function charFrequency(text:String):Object {
            var counts:Object = {};
            for (var i:int = 0; i < text.length; i++) {
                var ch:String = text.charAt(i);
                counts[ch] = (counts[ch] || 0) + 1;
            }
            return counts;
        }

        public static function cToF(c:Number):Number { return (c * 9 / 5) + 32; }
        public static function evenOrOdd(n:int):String { return (n % 2 == 0) ? "even" : "odd"; }

        public static function calculate(a:Number, b:Number, op:String):Number {
            switch (op) {
                case "+": return a + b;
                case "-": return a - b;
                case "*": return a * b;
                case "/": return b != 0 ? a / b : NaN;
                default: throw new Error("Unknown op");
            }
        }

        public static function run():void {
            trace(answer42(), fibonacci(8), isPrime(17), isPalindrome("Racecar"), factorial(6));
        }
    }
}
