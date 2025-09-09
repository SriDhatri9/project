#!/usr/bin/env bash
if [ "$#" -eq 3 ]; then
  P="$1"
  R="$2"
  T="$3"
else
  printf "Enter principal: "
  read P
  printf "Enter annual rate (%%): "
  read R
  printf "Enter time (years): "
  read T
fi
SI=$(echo "scale=2; $P * $R * $T / 100" | bc -l)
AMOUNT=$(echo "scale=2; $P + $SI" | bc -l)
printf "Simple Interest: %s\n" "$SI"
printf "Total Amount: %s\n" "$AMOUNT"
