#!/bin/bash
# MY BIOINFORMATICS LAB NOTES - BASIC UNIX COMMANDS
# Lec 1 Notes
pwd        # Displays the full filename of the current working directory
ls         # Lists the contents (files and directories) of the current directory 
ls -ltr    # Long list sorted by modification time in reverse order (newest files at bottom) 
ls *.py    # Lists all files that end with the ".py" 

cd /path   # Changes the current directory to a specific path 
cd ~       # Quickly change to your home directory 
cd ..      # Change to the directory immediately above the current one (parent directory) 
mkdir lab1 # Creates a new directory named "lab1" 
clear      # Clears the terminal screen for a fresh start 

echo "Hello"          # Prints the specified text to the terminal screen
echo "Hi" > file1.txt # Redirects the output text into a file called "file1.txt" 

cp file1 file2        # Copies a file from one location/name to another 
mv file1 file2        # Moves or renames a file 
rm file1              # Removes/deletes a file (Warning: There is NO UNDO in UNIX!) 

man ls     # Displays the manual/help page for the "ls" command (Press 'q' to quit) 
# Up Arrow   Recalls previous commands you have typed in the terminal 
# Tab Key    Used for auto-completing paths and filenames (e.g., after /usr/b) 

# --- Lec 2 & 3 Notes - Working with Text Files 

head -n 5 file.txt    # View the first 5 lines of a file (check headers)
tail -n 5 file.txt    # View the last 5 lines of a file
wc -l file.txt        # Count the total number of lines (useful for read counts)

grep "pattern" file.txt        # Search for a specific string or sequence in a file
sort file.txt | uniq           # Sort lines alphabetically and remove duplicates
cut -d',' -f2 file.txt         # Extract the 2nd column from a comma-separated file
awk '{print $2, $4}' file.txt  #  Print specific columns (2nd and 4th) from a file
sed 's/old/new/g' file.txt     #  Globally search and replace text in a file
tr '[:lower:]' '[:upper:]'     # Translate all lowercase letters to uppercase

