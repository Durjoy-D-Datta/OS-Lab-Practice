#!/bin/bash

for i in 1 2 3 4 5
do
    echo "$i"
done

i=1
while [ $i -le 5 ]
do
    echo "$i"
    i=$((i + 1))
done

i=1
until [ $i -gt 5 ]
do
    echo "$i"
    i=$((i + 1))
done