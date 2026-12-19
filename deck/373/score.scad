// Syntax42 Parametric Geometry in OpenSCAD
answer = 6 * 7;

function fib(n) =
    n < 2 ? n : fib(n - 1) + fib(n - 2);

function is_prime(n, d = 2) =
    n < 2 ? false : (d * d > n ? true : (n % d == 0 ? false : is_prime(n, d + 1)));

function factorial(n) =
    n <= 1 ? 1 : n * factorial(n - 1);

function gcd(a, b) =
    b == 0 ? abs(a) : gcd(b, a % b);

function quicksort(arr) =
    len(arr) == 0 ? [] :
    let(
        pivot = arr[0],
        lesser = [for (i = [1:len(arr)-1]) if (arr[i] < pivot) arr[i]],
        equal = [for (x = arr) if (x == pivot) x],
        greater = [for (i = [1:len(arr)-1]) if (arr[i] > pivot) arr[i]]
    ) concat(quicksort(lesser), equal, quicksort(greater));

function c_to_f(c) = c * 9 / 5 + 32;
function is_even(n) = (n % 2) == 0;

module fib_bar_chart(count = 7) {
    for (i = [1:count]) {
        h = fib(i);
        translate([i * 8, 0, 0])
            color(is_prime(h) ? "SteelBlue" : "Coral")
                cube([6, 6, h]);
    }
}

sorted_nums = quicksort([9, 3, 7, 1, 5]);
echo(answer = answer, fib10 = fib(10), fact6 = factorial(6), gcd = gcd(84, 30),
     sorted = sorted_nums, min_val = min(sorted_nums), max_val = max(sorted_nums),
     tempF = c_to_f(25), even42 = is_even(answer));

union() {
    fib_bar_chart(7);
    translate([8, -10, 0])
        linear_extrude(height = 2)
            text(str("42"), size = 8);
}
