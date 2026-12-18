Linux Basics: Commands

What is Linux?

Linux is an open-source operating system originally developed by Linus Torvalds. It's known for its security, flexibility and strong community support.

Navigating

Command	What it does
pwd	Prints the working directory (where I am now)
cd <directory>	Changes into a directory
cd	Goes back to my home directory (e.g. /home/ubuntu)
ls	Lists the contents of a directory

To change into a directory, I need to state which one:

bash
cd Desktop

This takes me to the Desktop folder. Linux is case-sensitive.

Creating and removing directories
bash
mkdir hello    # creates a directory called "hello"
rmdir hello    # removes the directory called "hello" (it must be empty)
Manual pages

The manual (man) shows documentation for a command.

bash
man man    # the manual page for man itself, explaining how to use it
man ls     # the manual page for ls: what it does and its options

Press q to quit a manual page.

Working with files
bash
echo "Hello World" > file.txt    # writes the text into file.txt
cat file.txt                     # prints the contents of the file
# Hello World
echo prints text. The > sends that output into a file instead of the screen (it overwrites anything already in the file).
cat reads a file and prints its contents.
./ means "the current directory", so cat ./file.txt reads file.txt in the folder I'm in.
Searching text

grep searches for text within a file:

bash
grep "Hello" file.txt    # prints the lines in file.txt that contain "Hello"
Shortcuts
Shortcut	What it does
Ctrl + L	Clears the screen