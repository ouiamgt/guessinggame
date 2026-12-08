#!/usr/bin/env bash

# Count regular files in the current directory.
count_files() {
    find . -maxdepth 1 -type f | wc -l | tr -d ' '
}

target=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true; do
    read -r -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid non-negative whole number."
    elif (( guess < target )); then
        echo "Your guess is too low. Try again."
    elif (( guess > target )); then
        echo "Your guess is too high. Try again."
    else
        echo "Congratulations! You guessed the correct number of files!"
        break
    fi
done
