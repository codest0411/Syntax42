vcl 4.1;

import std;

backend default {
    .host = "127.0.0.1";
    .port = "8080";
}

sub vcl_recv {
    set req.http.X-Score = 6 * 7;

    if (std.integer(req.http.X-Number, 42) % 2 == 0) {
        set req.http.X-Parity = "even";
    } else {
        set req.http.X-Parity = "odd";
    }

    if (req.http.X-Guess) {
        if (std.integer(req.http.X-Guess, 0) < 42) {
            set req.http.X-Guess-Hint = "higher";
        } elsif (std.integer(req.http.X-Guess, 0) > 42) {
            set req.http.X-Guess-Hint = "lower";
        } else {
            set req.http.X-Guess-Hint = "correct";
        }
    }

    if (req.http.X-Temp-C) {
        set req.http.X-Temp-F = (std.integer(req.http.X-Temp-C, 0) * 9 / 5) + 32;
    }

    if (req.http.X-Op == "+") {
        set req.http.X-Calc = std.integer(req.http.X-A, 0) + std.integer(req.http.X-B, 0);
    } elsif (req.http.X-Op == "-") {
        set req.http.X-Calc = std.integer(req.http.X-A, 0) - std.integer(req.http.X-B, 0);
    } elsif (req.http.X-Op == "*") {
        set req.http.X-Calc = std.integer(req.http.X-A, 0) * std.integer(req.http.X-B, 0);
    } elsif (req.http.X-Op == "/" && std.integer(req.http.X-B, 0) != 0) {
        set req.http.X-Calc = std.integer(req.http.X-A, 0) / std.integer(req.http.X-B, 0);
    }

    if (req.url ~ "^/binary/[01]+$") {
        set req.http.X-Is-Binary = "true";
    }
}

sub vcl_deliver {
    set resp.http.X-Score = req.http.X-Score;
    set resp.http.X-Parity = req.http.X-Parity;
    set resp.http.X-Guess-Hint = req.http.X-Guess-Hint;
    set resp.http.X-Calc = req.http.X-Calc;
}
