This document will showcase me tackling the Over the wire bandit game from level 0-20

Bash - How to start

To begin we must sign in to ssh to do sign on to the ubuntu terminal 


Bandit level 0 - 1 password- 6y2kwnwK6grgvwvpvLaa2T1cpFEKOhNR

Ls to read the file 

then ls -l


![alt text](image.png)






Bandit level 1- 2 

Goal
The password for the next level is stored in the file data.txt, which contains base64 encoded data

**Solution : **


ls
cat readme
Explanation:
• ls lists the files in the current folder
• cat prints a file’s contents

Bandit 2 - 3

The password for the next level is stored in a file called --spaces in this filename-- located in the home directory


Commands used - ls 

Spaces in this file name 
If the command cat was used it would try take each word as an argument 

We need to use ""



 pwd  7ZZ2LFrykP2zEyvBl4m3clcL7tGYJPM

 Bandit 4-5
Completed
6C7h9GD8M6ai5nr7wo1RonrzFjj9yIrG

Bandit Level 5 → Level 6


**Challenge:** Find the password file under `inhere`. It is human-readable, 1033 bytes, and not executable.

**Solution:**
cd inhere
find . -type f -size 1033c ! -executable
cat ./maybehere07/.file2

**How it works:**
- `cd inhere` moves into the directory.
- `find` searches every subfolder. `-type f` means files only, `-size 1033c` means exactly 1033 bytes, and `! -executable` excludes executables.
- `find` printed `./maybehere07/.file2`, a hidden file.
- `cat` printed its contents, which is the password for Level 6.

**Lesson:** A stray space splits a path in two, so keep paths unbroken.

# Bandit Level 6

**Challenge:** Find the password file somewhere on the server. It is owned by user bandit7, owned by group bandit6, and 33 bytes in size.

**Solution:**
find / -user bandit7 -group bandit6 -size 33c 2>/dev/null
cat <path that find printed>

**My thought process:**
- The task gave three clues, so I matched each one to a find option: owner, group and size.
- "Somewhere on the server" meant starting the search at the top of the file system, which is `/`.
- My first run printed lots of "permission denied" errors, so I hid them with `2>/dev/null`.
- My first attempt printed nothing because I missed a space, so now I check spacing first.

**What the commands do:**
- `find /` searches the whole server.
- `-user bandit7` matches files owned by that user.
- `-group bandit6` matches files owned by that group.
- `-size 33c` matches files of exactly 33 bytes.
- `2>/dev/null` discards the error messages.
- `cat` prints the file's contents, which is the password for Level 7.






# Bandit Level 7

**Challenge:** The password for the next level is stored in the file data.txt, next to the word millionth.

**Solution:**
grep millionth data.txt

**My thought process:**
- The task gave two clues: the file name, data.txt, and the word millionth.
- The file is huge, so reading it by hand would take ages. I needed a command that shows only the lines containing a certain word.
- That's grep. I gave it the word and the file, and it printed one line with the password next to the word.



# Bandit Level 8

**Challenge:** The password for the next level is stored in the file data.txt and is the only line of text that occurs only once.

**Solution:**
sort data.txt | uniq -u

**My thought process:**
- The key clue was "the only line that occurs only once", so every other line in the file is repeated.
- `uniq` can filter lines by how often they repeat, but it only compares neighbouring lines. So I needed to sort the file first to put identical lines next to each other.
- That meant combining two commands, which is what a pipe is for.

**How I used my command guide:**
- Before running anything, I went back to my own command guide to check what each command in the list does, so I understood why I was choosing it and not just copying it.
- Looking up `sort` and `uniq` there showed me why they work as a pair: sort groups the duplicates, and uniq picks out the line that stands alone.
- I want to keep doing this for every level, so I learn which command to reach for and why.

**What the commands do:**
- `sort data.txt` sorts the lines alphabetically, so duplicates end up together.
- `|` is the pipe. It sends the output of the command on its left into the command on its right.
- `uniq -u` prints only the lines that appear once. The `-u` stands for unique.

**Lesson:** When one command's output needs to feed into another, use a pipe. The pipe belongs to the shell, so it's not in the man page of any single command.





 







