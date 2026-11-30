#!/usr/bin/env bash

kind=$1
option1=$2
option2=$3
original_price=$4
age=$5

# Task 1
if [[ $kind == "car" || $kind == "truck" ]]; then
    license_needed="yes"
else
    license_needed="no"
fi
echo "License needed for ${kind}: ${license_needed}"

# Task 2
if [[ $option1 < $option2 ]]; then
    choice=$option1
else
    choice=$option2
fi
echo "${choice} is clearly the better choice."

# Task 3
if (( age < 3 )); then
    percentage=80
elif (( age > 10 )); then
    percentage=50
else
    percentage=70
fi
price=$(( original_price * percentage / 100 ))
echo "Estimated price: ${price}"
