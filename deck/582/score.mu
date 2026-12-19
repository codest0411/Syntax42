score := 6 * 7:

fibonacci := proc(n)
    local seq, i;
begin
    seq := [];
    for i from 0 to n - 1 do
        seq := append(seq, if i < 2 then i else seq[i] + seq[i - 1] end_if);
    end_for;
    return(seq);
end_proc:

isPrimeCheck := proc(n) begin return(isprime(n)); end_proc:

reverseStr := proc(s)
    local i, res;
begin
    res := "";
    for i from length(s) downto 1 do res := res . s[i]; end_for;
    return(res);
end_proc:

isPalindrome := proc(s) begin return(bool(s = reverseStr(s))); end_proc:
factorialVal := proc(n) begin return(fact(n)); end_proc:

binToDec := proc(bits)
    local i, val;
begin
    val := 0;
    for i from 1 to length(bits) do
        val := val * 2 + (if bits[i] = "1" then 1 else 0 end_if);
    end_for;
    return(val);
end_proc:

sortList := proc(nums) begin return(sort(nums)); end_proc:
gcdVal := proc(a, b) begin return(igcd(a, b)); end_proc:

guessCheck := proc(secret, guess)
begin
    if guess < secret then return("higher");
    elif guess > secret then return("lower");
    else return("correct");
    end_if;
end_proc:

minMax := proc(nums) begin return([min(op(nums)), max(op(nums))]); end_proc:

charFreq := proc(s)
    local t, i, ch;
begin
    t := table();
    for i from 1 to length(s) do
        ch := s[i];
        t[ch] := if contains(t, ch) then t[ch] + 1 else 1 end_if;
    end_for;
    return(t);
end_proc:

cToF := proc(c) begin return(float(c * 9 / 5 + 32)); end_proc:
fToC := proc(f) begin return(float((f - 32) * 5 / 9)); end_proc:
evenOrOdd := proc(n) begin return(if n mod 2 = 0 then "even" else "odd" end_if); end_proc:

calc := proc(a, b, opStr)
begin
    case opStr
        of "+" do return(a + b);
        of "-" do return(a - b);
        of "*" do return(a * b);
        of "/" do return(if b <> 0 then a / b else FAIL end_if);
    end_case;
end_proc:

print(score, fibonacci(7), isPrimeCheck(29), isPalindrome("radar"), binToDec("101010"), calc(6, 7, "*")):
