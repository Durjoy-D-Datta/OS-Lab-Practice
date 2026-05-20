read -p "Enter a number: " n

if [ $n -lt 0 ]; then
    echo "Error: Negative number not allowed in factorial!"
    exit 1
fi

fact=1
seq=""

for (( i=n; i>=1; i-- )) ; do
    fact=$((fact * i))
    if [ $i -gt 1 ]; then
        seq="$seq${i}x"
    else
        seq="$seq$i"
    fi
done

echo "Factorial of $n is $fact ($seq)"