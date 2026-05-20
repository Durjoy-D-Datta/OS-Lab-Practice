#!/bin/bash

read -p "Enter first number: " a
read -p "Enter second number: " b

echo "Addition = $(echo "$a + $b" | bc -l)"

echo "Subtraction = $(echo "$a - $b" | bc -l)"

echo "Multiplication = $(echo "scale=2; $a * $b" | bc -l)"

echo "Division = $(echo "scale=2; $a / $b" | bc -l)"