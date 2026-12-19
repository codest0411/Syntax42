shader_type canvas_item;

uniform int u_secret = 42;
uniform int u_guess = 30;
uniform float u_celsius = 20.0;
uniform int u_op = 2;

int answer_42() {
	return 6 * 7;
}

int fib(int n) {
	int a = 0;
	int b = 1;
	for (int i = 0; i < n; i++) {
		int nxt = a + b;
		a = b;
		b = nxt;
	}
	return a;
}

bool is_prime(int n) {
	if (n < 2) return false;
	for (int d = 2; d * d <= n; d++) {
		if (n % d == 0) return false;
	}
	return true;
}

int factorial(int n) {
	int acc = 1;
	for (int i = 2; i <= n; i++) {
		acc *= i;
	}
	return acc;
}

int gcd(int a, int b) {
	while (b != 0) {
		int t = a % b;
		a = b;
		b = t;
	}
	return a;
}

int guess_check(int secret, int guess) {
	if (guess < secret) return -1;
	if (guess > secret) return 1;
	return 0;
}

float c_to_f(float c) { return c * 9.0 / 5.0 + 32.0; }
float f_to_c(float f) { return (f - 32.0) * 5.0 / 9.0; }
bool is_even(int n) { return (n % 2) == 0; }

float calc(int op, float a, float b) {
	if (op == 0) return a + b;
	if (op == 1) return a - b;
	if (op == 2) return a * b;
	return b != 0.0 ? a / b : 0.0;
}

void fragment() {
	int idx = int(clamp(UV.x * 10.0, 0.0, 9.0));
	float f_norm = float(fib(idx)) / 55.0;
	float temp_norm = clamp(c_to_f(u_celsius) / 212.0, 0.0, 1.0);
	float hint = float(guess_check(u_secret, u_guess) + 1) * 0.5;
	float prime_glow = is_prime(answer_42() - 13) ? 0.8 : 0.2;
	float par = is_even(int(calc(u_op, 6.0, 7.0))) ? 1.0 : 0.4;
	COLOR = vec4(f_norm, temp_norm * par, hint * prime_glow, 1.0);
}
