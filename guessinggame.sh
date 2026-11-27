#!/usr/bin/env bash
# guessinggame.sh - guess how many files are in the current directory

# Count the regular and hidden files/directories in the current directory
function count_files {
	ls -1A | wc -l
}

correct=$(count_files)
guess=-1

echo "Welcome to the guessing game!"
echo "How many files are in the current directory?"

while [[ $guess -ne $correct ]]
do
	# Exit cleanly if input ends (e.g. Ctrl-D)
	read -p "Enter your guess: " guess || { echo; exit 1; }

	# Make sure the input is a whole number before comparing
	if ! [[ $guess =~ ^[0-9]+$ ]]
	then
		echo "Please enter a whole number."
		guess=-1
		continue
	fi

	if [[ $guess -lt $correct ]]
	then
		echo "Your guess is too low. Try again."
	elif [[ $guess -gt $correct ]]
	then
		echo "Your guess is too high. Try again."
	fi
done

echo "Congratulations! You guessed correctly: there are $correct files."
