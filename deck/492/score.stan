functions {
    array[] int fib_seq(int n) {
        array[n] int seq;
        int a = 0;
        int b = 1;
        for (i in 1:n) {
            seq[i] = a;
            int nxt = a + b;
            a = b;
            b = nxt;
        }
        return seq;
    }

    int is_prime(int n) {
        if (n < 2) return 0;
        int d = 2;
        while (d * d <= n) {
            if (n % d == 0) return 0;
            d += 1;
        }
        return 1;
    }

    int fact_num(int n) {
        int acc = 1;
        for (i in 2:n) acc *= i;
        return acc;
    }

    int gcd_num(int a, int b) {
        int x = a;
        int y = b;
        while (y != 0) {
            int t = x % y;
            x = y;
            y = t;
        }
        return x;
    }

    int guess_cmp(int guess, int secret) {
        if (guess < secret) return -1;
        if (guess > secret) return 1;
        return 0;
    }

    real c_to_f(real c) { return c * 9.0 / 5.0 + 32.0; }
    real f_to_c(real f) { return (f - 32.0) * 5.0 / 9.0; }
    int is_even(int n) { return n % 2 == 0; }
}

data {
    int<lower=1> N;
    vector[N] nums;
}

parameters {
    real mu;
    real<lower=0> sigma;
}

model {
    mu ~ normal(42, 5);
    sigma ~ exponential(1);
    nums ~ normal(mu, sigma);
}

generated quantities {
    int score = 6 * 7;
    array[8] int fib8 = fib_seq(8);
    int prime29 = is_prime(29);
    int fact6 = fact_num(6);
    int gcd42_30 = gcd_num(42, 30);
    int hint = guess_cmp(35, score);
    vector[N] sorted_nums = sort_asc(nums);
    real lo = min(nums);
    real hi = max(nums);
    real temp_f = c_to_f(100.0);
    int even42 = is_even(score);
    real calc_div = 84.0 / 2.0;
}
