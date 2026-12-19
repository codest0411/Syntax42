proc fcmp outlib=work.funcs.syntax42;
    function is_prime(n);
        if n < 2 then return(0);
        do d = 2 to floor(sqrt(n));
            if mod(n, d) = 0 then return(0);
        end;
        return(1);
    endsub;

    function fact_num(n);
        acc = 1;
        do i = 2 to n;
            acc = acc * i;
        end;
        return(acc);
    endsub;

    function gcd_num(a, b);
        x = a;
        y = b;
        do while (y ne 0);
            t = mod(x, y);
            x = y;
            y = t;
        end;
        return(x);
    endsub;

    function guess_cmp(guess, secret) $8;
        if guess < secret then return("higher");
        else if guess > secret then return("lower");
        else return("correct");
    endsub;

    function c_to_f(c);
        return(c * 9 / 5 + 32);
    endsub;

    function f_to_c(f);
        return((f - 32) * 5 / 9);
    endsub;
run;

options cmplib=work.funcs;

data syntax42;
    score = 6 * 7;
    array nums[6] (5 1 9 3 7 2);
    array fibs[8];
    fibs[1] = 0;
    fibs[2] = 1;
    do i = 3 to 8;
        fibs[i] = fibs[i - 1] + fibs[i - 2];
    end;
    prime_29 = is_prime(29);
    fact_6 = fact_num(6);
    rev_str = reverse("syntax42");
    is_pal = (lowcase("RaceCar") = reverse(lowcase("RaceCar")));
    bin_42 = input("101010", binary6.);
    call sortn(of nums[*]);
    lo = min(of nums[*]);
    hi = max(of nums[*]);
    gcd_val = gcd_num(42, 30);
    hint = guess_cmp(35, score);
    temp_f = c_to_f(100);
    temp_c = f_to_c(212);
    parity = ifc(mod(score, 2) = 0, "even", "odd");
    calc_val = 84 / 2;
    put score= prime_29= fact_6= rev_str= is_pal= bin_42= lo= hi= gcd_val= hint= temp_f= temp_c= parity= calc_val=;
run;
