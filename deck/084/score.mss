@answer: 42;
@prime-fill: #2ecc71;
@even-fill: #3498db;
@odd-fill: #e67e22;
@hot-line: #e74c3c;
@cold-line: #2980b9;

Map {
  background-color: #11161d;
}

#syntax42_nodes {
  marker-width: 10;
  marker-allow-overlap: true;
  marker-line-color: #ffffff;
  marker-line-width: 1.5;

  [score = @answer] {
    marker-width: 24;
    marker-fill: #f1c40f;
    text-name: "[label] + ' (42)'";
    text-face-name: "DejaVu Sans Bold";
    text-fill: #ffffff;
    text-dy: -16;
  }

  [is_prime = true] {
    marker-fill: @prime-fill;
    [zoom >= 10] {
      marker-width: 16;
      ::halo {
        marker-width: 22;
        marker-fill: fadeout(@prime-fill, 75%);
        marker-line-width: 0;
      }
    }
  }

  [parity = "even"][is_prime = false] {
    marker-fill: @even-fill;
  }

  [parity = "odd"][is_prime = false] {
    marker-fill: @odd-fill;
  }
}

#temperature_contours {
  line-width: 2;
  line-opacity: 0.85;
  [temp_c >= 25] { line-color: @hot-line; }
  [temp_c < 25]  { line-color: @cold-line; }
  [zoom >= 12] {
    text-name: "[temp_c] + 'C / ' + [temp_f] + 'F'";
    text-placement: line;
    text-fill: #ecf0f1;
  }
}

#fibonacci_arcs {
  line-color: #9b59b6;
  line-dasharray: 6, 3;
  [fib_index <= 5] { line-width: 1.5; }
  [fib_index > 5]  { line-width: 3.0; }
}
