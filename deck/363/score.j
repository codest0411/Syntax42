@import <Foundation/CPObject.j>
@import <Foundation/CPString.j>
@import <Foundation/CPArray.j>
@import <Foundation/CPDictionary.j>

@implementation Syntax42 : CPObject
{
}

+ (int)answer { return 6 * 7; }

+ (int)fib:(int)n
{
    var a = 0, b = 1;
    for (var i = 0; i < n; i++) { var t = a + b; a = b; b = t; }
    return a;
}

+ (BOOL)isPrime:(int)n
{
    if (n < 2) return NO;
    for (var d = 2; d * d <= n; d++) if (n % d === 0) return NO;
    return YES;
}

+ (CPString)reverseStr:(CPString)s
{
    return s.split("").reverse().join("");
}

+ (BOOL)isPalindrome:(CPString)s { return s === [self reverseStr:s]; }

+ (int)factorial:(int)n
{
    var r = 1;
    for (var i = 2; i <= n; i++) r *= i;
    return r;
}

+ (int)binToDec:(CPString)bits { return parseInt(bits, 2); }

+ (CPArray)sortNums:(CPArray)xs
{
    return xs.slice().sort(function(a, b) { return a - b; });
}

+ (int)gcdA:(int)a b:(int)b
{
    while (b !== 0) { var t = a % b; a = b; b = t; }
    return Math.abs(a);
}

+ (CPString)guessCheckSecret:(int)secret guess:(int)guess
{
    return guess < secret ? @"higher" : (guess > secret ? @"lower" : @"correct");
}

+ (CPArray)minMax:(CPArray)xs
{
    var s = [self sortNums:xs];
    return [s[0], s[s.length - 1]];
}

+ (CPDictionary)charFreq:(CPString)s
{
    var d = [CPDictionary dictionary];
    for (var i = 0; i < s.length; i++) {
        var ch = s.charAt(i);
        var cur = [d objectForKey:ch] || 0;
        [d setObject:(cur + 1) forKey:ch];
    }
    return d;
}

+ (float)cToF:(float)c { return c * 9.0 / 5.0 + 32.0; }
+ (float)fToC:(float)f { return (f - 32.0) * 5.0 / 9.0; }
+ (BOOL)isEven:(int)n { return n % 2 === 0; }

+ (float)calcA:(float)a b:(float)b op:(CPString)op
{
    if (op === @"+") return a + b;
    if (op === @"-") return a - b;
    if (op === @"*") return a * b;
    return (op === @"/" && b !== 0) ? a / b : 0;
}

@end

var nums = [9, 3, 7, 1, 5];
CPLog(@"%d %d %d %d %d %@ %d %@ %d %@ %@ %.1f %d %.1f",
      [Syntax42 answer], [Syntax42 fib:10], [Syntax42 isPrime:17],
      [Syntax42 isPalindrome:@"radar"], [Syntax42 factorial:6],
      [Syntax42 reverseStr:@"ObjJ"], [Syntax42 binToDec:@"101010"],
      [Syntax42 sortNums:nums], [Syntax42 gcdA:84 b:30],
      [Syntax42 guessCheckSecret:42 guess:40], [Syntax42 minMax:nums],
      [Syntax42 cToF:25.0], [Syntax42 isEven:42], [Syntax42 calcA:6 b:7 op:@"*"]);
