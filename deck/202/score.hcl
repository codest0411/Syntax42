variable "secret" {
  type    = number
  default = 42
}

variable "guess" {
  type    = number
  default = 30
}

variable "celsius" {
  type    = number
  default = 20
}

variable "samples" {
  type    = list(number)
  default = [42, 7, 19, 3, 25]
}

variable "word" {
  type    = string
  default = "racecar"
}

locals {
  answer         = 6 * 7
  reversed_word  = strrev(var.word)
  is_palindrome  = var.word == local.reversed_word
  bin_to_dec     = parseint("101010", 2)
  sorted_samples = sort([for n in var.samples : format("%04d", n)])
  min_val        = min(var.samples...)
  max_val        = max(var.samples...)
  guess_hint     = var.guess < var.secret ? "higher" : (var.guess > var.secret ? "lower" : "correct")
  temp_f         = var.celsius * 9 / 5 + 32
  temp_c         = (local.temp_f - 32) * 5 / 9
  parity         = local.answer % 2 == 0 ? "even" : "odd"
  calc_results = {
    add = 6 + 7
    sub = 6 - 7
    mul = 6 * 7
    div = 42 / 7
  }
  char_freq = {
    for ch in distinct(split("", "syntax42")) :
    ch => length([for c in split("", "syntax42") : c if c == ch])
  }
}

output "syntax42_summary" {
  value = {
    answer        = local.answer
    is_palindrome = local.is_palindrome
    bin_to_dec    = local.bin_to_dec
    min_val       = local.min_val
    max_val       = local.max_val
    guess_hint    = local.guess_hint
    temp_f        = local.temp_f
    temp_c        = local.temp_c
    parity        = local.parity
    calc          = local.calc_results
    char_freq     = local.char_freq
  }
}
