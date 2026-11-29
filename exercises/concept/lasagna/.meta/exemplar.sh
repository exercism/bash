#!/usr/bin/env bash

expected_minutes_in_oven=40
minutes_per_layer=2

actual_minutes_in_oven=${1:-0}
number_of_layers=${2:-1}

# Task 1
echo "Expected minutes in oven: ${expected_minutes_in_oven}"

# Task 2
remaining_minutes_in_oven=$(( expected_minutes_in_oven - actual_minutes_in_oven ))
echo "Remaining minutes in oven: ${remaining_minutes_in_oven}"

# Task 3
preparation_time=$(( number_of_layers * minutes_per_layer ))
echo "Preparation time in minutes: ${preparation_time}"

# Task 4
total_time=$(( preparation_time + actual_minutes_in_oven ))
echo "Total time in minutes: ${total_time}"
