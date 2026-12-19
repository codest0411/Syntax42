private _score = 6 * 7;

private _fnc_fib = {
    params ["_n"];
    private _seq = [];
    private ["_a", "_b"] = [0, 1];
    for "_i" from 1 to _n do {
        _seq pushBack _a;
        private _next = _a + _b;
        _a = _b;
        _b = _next;
    };
    _seq
};

private _fnc_isPrime = {
    params ["_n"];
    if (_n < 2) exitWith { false };
    private _ok = true;
    for "_d" from 2 to floor sqrt _n do {
        if (_n % _d == 0) exitWith { _ok = false };
    };
    _ok
};

private _fnc_reverse = {
    params ["_s"];
    private _chars = toArray _s;
    reverse _chars;
    toString _chars
};

private _fnc_isPalindrome = {
    params ["_s"];
    private _clean = toLower _s;
    _clean == ([_clean] call _fnc_reverse)
};

private _fnc_factorial = {
    params ["_n"];
    private _acc = 1;
    for "_i" from 2 to _n do { _acc = _acc * _i };
    _acc
};

private _fnc_binToDec = {
    params ["_bits"];
    private _acc = 0;
    { _acc = _acc * 2 + (if (_x == 49) then { 1 } else { 0 }) } forEach toArray _bits;
    _acc
};

private _fnc_gcd = {
    params ["_a", "_b"];
    while { _b != 0 } do {
        private _t = _a % _b;
        _a = _b;
        _b = _t;
    };
    _a
};

private _fnc_guess = {
    params ["_guess", ["_secret", 42]];
    if (_guess < _secret) exitWith { "higher" };
    if (_guess > _secret) exitWith { "lower" };
    "correct"
};

private _fnc_charFreq = {
    params ["_s"];
    private _map = createHashMap;
    {
        private _ch = toString [_x];
        _map set [_ch, (_map getOrDefault [_ch, 0]) + 1];
    } forEach toArray _s;
    _map
};

private _fnc_calc = {
    params ["_a", "_op", "_b"];
    switch (_op) do {
        case "+": { _a + _b };
        case "-": { _a - _b };
        case "*": { _a * _b };
        case "/": { if (_b == 0) then { nil } else { _a / _b } };
        default { nil };
    }
};

private _nums = [5, 1, 9, 3, 7, 2];
_nums sort true;
private _minMax = [_nums select 0, _nums select (count _nums - 1)];
private _tempF = 100 * 9 / 5 + 32;
private _parity = if (_score % 2 == 0) then { "even" } else { "odd" };

diag_log [_score, [8] call _fnc_fib, [29] call _fnc_isPrime, ["RaceCar"] call _fnc_isPalindrome, [6] call _fnc_factorial, ["101010"] call _fnc_binToDec, _nums, [42, 30] call _fnc_gcd, [35] call _fnc_guess, _minMax, ["syntax42"] call _fnc_charFreq, _tempF, _parity, [84, "/", 2] call _fnc_calc];
