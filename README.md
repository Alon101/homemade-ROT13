# homemade-ROT13
this is a bash script I made that imitates the ROT13 Cipher, which is also an instance of the Caesar cipher.
becuase ROT13 works on letters only, the script takes input and breaks it down letter by letter, then converts letters to ASCII, and leaves other characters (like ! ? . , etc...) as-is.
it then creates a 'loop' to make sure that we dont cross the range of ASCII that has to do with letters (a-z is 97-122, A-Z is 65-90), then rotating the letters 13 letters further in the alphabet
so that, for example a, become n.
