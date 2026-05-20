#!/bin/bash

file="todo.txt"

if [ "$1" = "add" ]
then
    echo "[ ] $2" >> "$file"
    echo "Task added"

elif [ "$1" = "list" ]
then
    cat -n "$file"

elif [ "$1" = "done" ]
then
    sed -i "" "${2}s/\[ \]/[x]/" "$file"
    echo "Nice job "

elif [ "$1" = "clear" ]
then
    > "$file"
    echo "Todo list cleared"

elif [ "$1" = "search" ]
then
    grep -i "$2" "$file"

else
    echo "Use: add/list/done/clear/search"
fi