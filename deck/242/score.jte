@import java.util.List

@param int a = 6
@param int b = 7
@param int limit = 7
@param String word = "racecar"
@param List<Integer> scores = List.of(5, 1, 4, 2, 8)
@param double celsius = 100.0

!{
    int product = a * b;
    int minVal = scores.stream().min(Integer::compareTo).orElse(0);
    int maxVal = scores.stream().max(Integer::compareTo).orElse(0);
    List<Integer> sorted = scores.stream().sorted().toList();
    String reversed = new StringBuilder(word).reverse().toString();
    boolean palindrome = word.equalsIgnoreCase(reversed);
    double fahrenheit = celsius * 9.0 / 5.0 + 32.0;
    String parity = (product % 2 == 0) ? "even" : "odd";
}

<section class="syntax42">
  <h2>Syntax42 JTE Output</h2>
  <p>Product: ${a} * ${b} = ${product} (${parity})</p>
  <p>Word "${word}" reversed is "${reversed}", palindrome: ${palindrome}</p>
  <p>Min/Max: ${minVal} / ${maxVal}</p>
  <p>Temperature: ${celsius} C = ${fahrenheit} F</p>
  <p>Sorted scores:</p>
  <ul>
  @for(var item : sorted)
    <li>${item}</li>
  @endfor
  </ul>
  @if(product == 42)
    <p>Target 42 reached!</p>
  @else
    <p>Keep trying.</p>
  @endif
</section>
