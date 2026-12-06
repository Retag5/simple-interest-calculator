#!/bin/bash

# Simple Interest Calculator
# Formula: SI = (Principal * Rate * Time) / 100

echo "=== Simple Interest Calculator ==="

read -p "Enter principal amount: " principal
read -p "Enter rate of interest (%): " rate
read -p "Enter time period (years): " time

# Validate that inputs are positive numbers
valid='^[0-9]+([.][0-9]+)?$'
if ! [[ $principal =~ $valid && $rate =~ $valid && $time =~ $valid ]]; then
  echo "Error: Please enter positive numbers only."
  exit 1
fi

si=$(echo "scale=2; ($principal * $rate * $time) / 100" | bc)
total=$(echo "scale=2; $principal + $si" | bc)

echo "Simple Interest: $si"
echo "Total Amount: $total"
