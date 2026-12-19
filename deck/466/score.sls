{% set score = 6 * 7 %}
{% set nums = [5, 1, 9, 3, 7, 2] %}
{% set sorted_nums = nums | sort %}

{% macro fibonacci(n) -%}
  {%- set state = namespace(a=0, b=1, seq=[]) -%}
  {%- for _ in range(n) -%}
    {%- set _ = state.seq.append(state.a) -%}
    {%- set nxt = state.a + state.b -%}
    {%- set state.a = state.b -%}
    {%- set state.b = nxt -%}
  {%- endfor -%}
  {{ state.seq | join(',') }}
{%- endmacro %}

{% macro is_prime(n) -%}
  {%- set ns = namespace(prime=(n >= 2)) -%}
  {%- for d in range(2, n) -%}
    {%- if d * d <= n and (n % d) == 0 -%}
      {%- set ns.prime = false -%}
    {%- endif -%}
  {%- endfor -%}
  {{ ns.prime }}
{%- endmacro %}

{% macro factorial(n) -%}
  {%- set ns = namespace(acc=1) -%}
  {%- for i in range(2, n + 1) -%}
    {%- set ns.acc = ns.acc * i -%}
  {%- endfor -%}
  {{ ns.acc }}
{%- endmacro %}

{% set text = "syntax42" %}
{% set rev_text = text | reverse %}
{% set pal_word = "racecar" %}
{% set is_pal = (pal_word == (pal_word | reverse)) %}
{% set temp_f = (100 * 9 / 5) + 32 %}
{% set parity = "even" if (score % 2 == 0) else "odd" %}
{% set guess = 35 %}
{% set hint = "higher" if guess < score else ("lower" if guess > score else "correct") %}

syntax42_notice:
  test.show_notification:
    - text: "score={{ score }} fib={{ fibonacci(8) }} prime29={{ is_prime(29) }} pal={{ is_pal }}"

syntax42_state_report:
  file.managed:
    - name: /tmp/syntax42_salt_report.txt
    - contents: |
        score={{ score }}
        fact6={{ factorial(6) }}
        reverse={{ rev_text }}
        sorted={{ sorted_nums | join(',') }}
        minmax={{ nums | min }},{{ nums | max }}
        guess={{ hint }}
        temp_f={{ temp_f }}
        parity={{ parity }}
