require ["variables", "relational", "comparator-i;ascii-numeric", "fileinto", "editheader", "envelope"];

set "secret" "42";
set "guess" "35";
set "temp_c" "100";

if header :value "eq" :comparator "i;ascii-numeric" "X-Syntax42-Score" "${secret}" {
    addheader "X-Score-Status" "exact-42";
}

if allof(
    header :is "X-Guess-Mode" "active",
    header :value "lt" :comparator "i;ascii-numeric" "X-Guess" "${secret}"
) {
    addheader "X-Guess-Hint" "higher";
} elsif header :value "gt" :comparator "i;ascii-numeric" "X-Guess" "${secret}" {
    addheader "X-Guess-Hint" "lower";
} else {
    addheader "X-Guess-Hint" "correct";
}

if header :matches "X-Parity-Digit" "*[02468]" {
    addheader "X-Parity" "even";
} else {
    addheader "X-Parity" "odd";
}

if header :regex "X-Binary" "^[01]+$" {
    if header :is "X-Binary" "101010" {
        addheader "X-Decoded" "42";
    }
}

if header :value "ge" :comparator "i;ascii-numeric" "X-Temp-C" "${temp_c}" {
    addheader "X-Temp-State" "boiling-or-above";
    fileinto "Alerts";
    stop;
}

if envelope :is "from" "syntax42@example.org" {
    fileinto "Syntax42";
} else {
    keep;
}
