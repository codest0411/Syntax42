int answer42() {
    return 6 * 7;
}

array<int> fibonacci(int count) {
    array<int> seq;
    int a = 0, b = 1;
    for (int i = 0; i < count; i++) {
        seq.insertLast(a);
        int next = a + b;
        a = b;
        b = next;
    }
    return seq;
}

bool isPrime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++) {
        if (n % d == 0) return false;
    }
    return true;
}

string reverseString(const string &in text) {
    string out = "";
    for (int i = int(text.length()) - 1; i >= 0; i--) {
        out += text.substr(i, 1);
    }
    return out;
}

bool isPalindrome(const string &in text) {
    return text == reverseString(text);
}

int64 factorial(int n) {
    int64 acc = 1;
    for (int i = 2; i <= n; i++) acc *= i;
    return acc;
}

int binaryToDecimal(const string &in bits) {
    int val = 0;
    for (uint i = 0; i < bits.length(); i++) {
        val = val * 2 + (bits.substr(i, 1) == "1" ? 1 : 0);
    }
    return val;
}

void sortArray(array<int> &inout arr) {
    arr.sortAsc();
}

int gcd(int a, int b) {
    while (b != 0) {
        int t = a % b;
        a = b;
        b = t;
    }
    return a;
}

string guessCheck(int guess, int target) {
    if (guess < target) return "higher";
    if (guess > target) return "lower";
    return "correct";
}

void minMax(const array<int> &in arr, int &out lo, int &out hi) {
    lo = arr[0];
    hi = arr[0];
    for (uint i = 1; i < arr.length(); i++) {
        if (arr[i] < lo) lo = arr[i];
        if (arr[i] > hi) hi = arr[i];
    }
}

dictionary charFrequency(const string &in text) {
    dictionary counts;
    for (uint i = 0; i < text.length(); i++) {
        string ch = text.substr(i, 1);
        int cur = counts.exists(ch) ? int(counts[ch]) : 0;
        counts[ch] = cur + 1;
    }
    return counts;
}

double cToF(double c) { return (c * 9.0 / 5.0) + 32.0; }
string evenOrOdd(int n) { return (n % 2 == 0) ? "even" : "odd"; }

double calculate(double a, double b, const string &in op) {
    if (op == "+") return a + b;
    if (op == "-") return a - b;
    if (op == "*") return a * b;
    if (op == "/" && b != 0.0) return a / b;
    return 0.0;
}

void main() {
    array<int> nums = {42, 7, 19, 3, 25};
    sortArray(nums);
    int lo, hi;
    minMax(nums, lo, hi);
    print("42=" + answer42() + " gcd=" + gcd(42, 30) + " lo=" + lo + " hi=" + hi);
}
