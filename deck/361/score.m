#import <Foundation/Foundation.h>

@interface Syntax42 : NSObject
+ (NSInteger)answer;
+ (NSInteger)fib:(NSInteger)n;
+ (BOOL)isPrime:(NSInteger)n;
+ (NSString *)reverseStr:(NSString *)s;
+ (BOOL)isPalindrome:(NSString *)s;
+ (long long)factorial:(NSInteger)n;
+ (NSInteger)binToDec:(NSString *)bits;
+ (NSArray<NSNumber *> *)sortNums:(NSArray<NSNumber *> *)xs;
+ (NSInteger)gcdA:(NSInteger)a b:(NSInteger)b;
+ (NSString *)guessCheckSecret:(NSInteger)secret guess:(NSInteger)guess;
+ (NSArray<NSNumber *> *)minMax:(NSArray<NSNumber *> *)xs;
+ (NSDictionary<NSString *, NSNumber *> *)charFreq:(NSString *)s;
+ (double)cToF:(double)c;
+ (double)fToC:(double)f;
+ (BOOL)isEven:(NSInteger)n;
+ (double)calcA:(double)a b:(double)b op:(char)op;
@end

@implementation Syntax42
+ (NSInteger)answer { return 6 * 7; }
+ (NSInteger)fib:(NSInteger)n {
    NSInteger a = 0, b = 1;
    for (NSInteger i = 0; i < n; i++) { NSInteger t = a + b; a = b; b = t; }
    return a;
}
+ (BOOL)isPrime:(NSInteger)n {
    if (n < 2) return NO;
    for (NSInteger d = 2; d * d <= n; d++) if (n % d == 0) return NO;
    return YES;
}
+ (NSString *)reverseStr:(NSString *)s {
    NSMutableString *out = [NSMutableString stringWithCapacity:s.length];
    for (NSInteger i = (NSInteger)s.length - 1; i >= 0; i--)
        [out appendFormat:@"%C", [s characterAtIndex:(NSUInteger)i]];
    return out;
}
+ (BOOL)isPalindrome:(NSString *)s { return [s isEqualToString:[self reverseStr:s]]; }
+ (long long)factorial:(NSInteger)n {
    long long r = 1; for (NSInteger i = 2; i <= n; i++) r *= i; return r;
}
+ (NSInteger)binToDec:(NSString *)bits {
    NSInteger acc = 0;
    for (NSUInteger i = 0; i < bits.length; i++)
        acc = acc * 2 + ([bits characterAtIndex:i] == '1' ? 1 : 0);
    return acc;
}
+ (NSArray<NSNumber *> *)sortNums:(NSArray<NSNumber *> *)xs {
    return [xs sortedArrayUsingSelector:@selector(compare:)];
}
+ (NSInteger)gcdA:(NSInteger)a b:(NSInteger)b {
    while (b != 0) { NSInteger t = a % b; a = b; b = t; }
    return labs(a);
}
+ (NSString *)guessCheckSecret:(NSInteger)secret guess:(NSInteger)guess {
    if (guess < secret) return @"higher";
    return (guess > secret) ? @"lower" : @"correct";
}
+ (NSArray<NSNumber *> *)minMax:(NSArray<NSNumber *> *)xs {
    NSInteger mn = xs[0].integerValue, mx = mn;
    for (NSNumber *n in xs) {
        if (n.integerValue < mn) mn = n.integerValue;
        if (n.integerValue > mx) mx = n.integerValue;
    }
    return @[@(mn), @(mx)];
}
+ (NSDictionary<NSString *, NSNumber *> *)charFreq:(NSString *)s {
    NSMutableDictionary *m = [NSMutableDictionary dictionary];
    for (NSUInteger i = 0; i < s.length; i++) {
        NSString *k = [s substringWithRange:NSMakeRange(i, 1)];
        m[k] = @([m[k] integerValue] + 1);
    }
    return m;
}
+ (double)cToF:(double)c { return c * 9.0 / 5.0 + 32.0; }
+ (double)fToC:(double)f { return (f - 32.0) * 5.0 / 9.0; }
+ (BOOL)isEven:(NSInteger)n { return (n % 2) == 0; }
+ (double)calcA:(double)a b:(double)b op:(char)op {
    switch (op) {
        case '+': return a + b; case '-': return a - b;
        case '*': return a * b; case '/': return b != 0.0 ? a / b : 0.0;
        default: return 0.0;
    }
}
@end

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        NSArray *nums = @[@9, @3, @7, @1, @5];
        NSLog(@"%ld %ld %d %d %lld %@ %ld %@ %ld %@ %@ %@ %.1f %d %.1f",
              (long)[Syntax42 answer], (long)[Syntax42 fib:10], [Syntax42 isPrime:17],
              [Syntax42 isPalindrome:@"radar"], [Syntax42 factorial:6],
              [Syntax42 reverseStr:@"ObjC"], (long)[Syntax42 binToDec:@"101010"],
              [Syntax42 sortNums:nums], (long)[Syntax42 gcdA:84 b:30],
              [Syntax42 guessCheckSecret:42 guess:40], [Syntax42 minMax:nums],
              [Syntax42 charFreq:@"objc"], [Syntax42 cToF:25.0],
              [Syntax42 isEven:42], [Syntax42 calcA:6.0 b:7.0 op:'*']);
    }
    return 0;
}
