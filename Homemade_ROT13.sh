#!/bin/bash
if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    echo "Usage:"
    echo "this tool is a basic 'rot13' encryption script, which takes input, and handles the letters so that their value is"
    echo "rotated 13 letters forward\backward"
    echo "in that way, if we give the letter 'a' as input, we will get 'n' as output."
    echo "  rotten.sh (text here)"
    echo "  echo TEXT | rotten.sh"
    echo "it utilizes the ASCII value of the letters to rotate them. it takes into account the range of the letter"
    echo "in ASCII form, and avoids turning letters to other characters, such as ',', '!', '?' etc."
    exit 0
fi
if [[ $# -gt 0 ]]; then
	input="$*"
else
	echo "insert content:"
#ask the user for  something to encrypt
	read input
fi

output=""

for (( i=0; i<${#input}; i++)); do
	letter="${input:$i:1}"

	if [[ $letter =~ [a-z] ]]; then
	   ascii=$(printf "%d" "'$letter")
	   base=97
	   newval=$(( base + ( (ascii - base + 13) % 26 ) ))
#its possible to use the tr command here instead of printf, but that'll take out the fun in this exercise :>
	   rot13=$(printf "\\$(printf '%03o' "$newval")")
	   output+="$rot13"
	elif [[ $letter =~ [A-Z] ]]; then
	   ascii=$(printf "%d" "'$letter")
	   base=65
	   newval=$(( base + ( (ascii - base + 13) % 26 ) ))
	   rot13=$(printf "\\$(printf '%03o' "$newval")")
	   output+="$rot13"
	else
	   output+="$letter"
	fi
done

echo "Rotated Value: $output"
