import("stdfaust.lib");

answer = 6 * 7;

celsius = hslider("Celsius", 20.0, -50.0, 120.0, 0.5);
opSel = nentry("Op[style:menu{'+':0;'-':1;'*':2;'/':3}]", 2, 0, 3, 1);
operandA = hslider("Operand A", 6.0, -100.0, 100.0, 1.0);
operandB = hslider("Operand B", 7.0, -100.0, 100.0, 1.0);
guessVal = nentry("Guess", 42, 0, 100, 1);

c_to_f(c) = c * 9.0 / 5.0 + 32.0;
f_to_c(f) = (f - 32.0) * 5.0 / 9.0;

is_even(n) = (int(n) % 2) == 0;

guess_hint(secret, g) = ba.if(g < secret, -1, ba.if(g > secret, 1, 0));

calc(op, a, b) = ba.selectn(4, int(op), a + b, a - b, a * b, a / max(1e-6, abs(b)));

fib_step = (+ ~ _) : mem;

min_max_track(x) = min(x, 42.0), max(x, 42.0);

synth_tone = os.osc(220.0 + answer + c_to_f(celsius))
           * ba.if(is_even(guessVal), 0.25, 0.15)
           : fi.lowpass(2, 1200.0);

dsp_calc = calc(opSel, operandA, operandB);
dsp_guess = guess_hint(answer, guessVal);

process = synth_tone + 0.001 * (dsp_calc + dsp_guess + f_to_c(c_to_f(celsius)))
        <: min_max_track;
