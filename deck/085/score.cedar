// Syntax42 policy suite in Cedar
permit(
  principal in Group::"Players",
  action == Action::"submitScore",
  resource is Challenge
)
when {
  resource.score == 6 * 7 &&
  context.guess == context.target
};

permit(
  principal,
  action == Action::"evaluateMath",
  resource
)
when {
  context.op in ["+", "-", "*", "/"] &&
  (context.op != "/" || context.rhs != 0) &&
  context.number >= 0
};

forbid(
  principal,
  action == Action::"guessNumber",
  resource
)
when {
  context.guess < 1 || context.guess > 100
};

permit(
  principal,
  action == Action::"checkClimate",
  resource is Sensor
)
when {
  resource.tempC * 9 + 160 >= 340 &&
  !(resource.isPrime && resource.isEven && resource.value > 2)
};

forbid(
  principal,
  action == Action::"publishResult",
  resource
)
unless {
  resource has palindrome &&
  resource.palindrome == true &&
  resource.minVal <= resource.maxVal
};
