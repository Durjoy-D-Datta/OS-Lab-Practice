#!/bin/bash

greet() {

    echo "Hello, $1!"
}

greet "Farhan"

echo ""



sum() {

    echo $(($1 + $2))
}

echo "Sum (1 + 2) = $(sum 1 2)"

echo ""



add() {
    
    local result=$(($1 + $2))
    echo $result
}

result=$(add 5 3)

echo "The sum is $result"