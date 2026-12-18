 Piping in Bash Functions

## What piping is

- The pipe `|` sends the **output of one command** into another command as its **input**.
- It lets you chain simple commands into more powerful operations.

## Storing piped output in a variable
Wrap the command in `$( )` (command substitution) to capture its output:

#!/bin/bash

get_file_count() {
    local directory="$1"
    local file_count

    file_count=$(ls "$directory" | wc -l)

    echo "Number of files in $directory: $file_count"
}

get_file_count "./"