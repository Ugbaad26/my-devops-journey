#!/bin/bash

echo "Enter first number:"
read number1
echo "Enter second number:"
read number2


addition=$((number1 + number2))
subtraction=$((number1 - number2))
multiplication=$((number1 * number2))

if [ "$number2" -eq 0 ]; then
    division="undefined (division by zero is not allowed)"
else
    division=$((number1 / number2))
fi

echo "Results:"
echo "$number1 + $number2 = $addition"
echo "$number1 - $number2 = $subtraction"
echo "$number1 × $number2 = $multiplication"
echo "$number1 ÷ $number2 = $division"