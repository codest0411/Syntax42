#import <Foundation/Foundation.h>

static int s42_gcd(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a;
}

static BOOL s42_is_prime(int n) {
    if (n < 2) return NO;
    for (int d = 2; d * d <= n; d++) {
        if (n % d == 0) return NO;
    }
    return YES;
}

static long s42_factorial(int n) {
    long acc = 1;
    for (int i = 2; i <= n; i++) acc *= i;
    return acc;
}

@interface ScoreManager : NSObject
- (int)computeScoreWithA:(int)a b:(int)b;
- (NSString *)guessCheckTarget:(int)target guess:(int)guess;
- (double)celsiusToFahrenheit:(double)c;
@end

%hook ScoreManager

- (int)computeScoreWithA:(int)a b:(int)b {
    int base = %orig;
    return (base > 0) ? base : (a * b);
}

- (NSString *)guessCheckTarget:(int)target guess:(int)guess {
    if (guess < target) return @"higher";
    if (guess > target) return @"lower";
    return %orig ?: @"correct";
}

- (double)celsiusToFahrenheit:(double)c {
    return c * 9.0 / 5.0 + 32.0;
}

%end

%ctor {
    NSLog(@"[Syntax42] 6*7=%d prime(17)=%d fact(6)=%ld gcd(42,18)=%d",
          6 * 7, s42_is_prime(17), s42_factorial(6), s42_gcd(42, 18));
}
