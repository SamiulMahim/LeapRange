#!/bin/bash

echo "Enter starting year:"
read start
echo "Enter ending year:"
read end

count=0
echo "Leap years are:"

for ((year=start; year<=end; year++)); do
    if [ $((year % 400)) -eq 0 ] || ([ $((year % 4)) -eq 0 ] && [ $((year % 100)) -ne 0 ]); then
        echo $year
        count=$((count + 1))
    fi
done

echo "Total leap years: $count"
