#!/usr/bin/env bash
# Guess how many files are in the current directory

set -u

count_entries() {
  # Count items in the current directory 
  ls -1 | wc -l
}

is_integer() {
  [[ "${1:-}" =~ ^[0-9]+$ ]]
}

target=$(count_entries)

echo "How many files are in the current directory?"
while true; do
  read -rp "Enter your guess: " guess

  if ! is_integer "$guess"; then
    echo "Please enter a non-negative integer."
    continue
  fi

  if (( guess < target )); then
    echo "Too low. Try again."
  elif (( guess > target )); then
    echo "Too high. Try again."
  else
    echo "🎉 Correct! There are $target entries here."
    break
  fi
done

