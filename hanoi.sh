#!/bin/bash

# Tower of Hanoi in Bash
# Usage: ./hanoi.sh 3

# Recursive function:
# move n disks from source to destination using auxiliary.
solve_hanoi() {
    local n=$1
    local source=$2
    local auxiliary=$3
    local destination=$4

    # Base case: if there is only one disk, move it directly.
    if [ "$n" -eq 1 ]; then
        echo "Move disk 1 from $source to $destination"
        return
    fi

    # Recursive step 1:
    # Move top n-1 disks to auxiliary peg.
    solve_hanoi $((n - 1)) "$source" "$destination" "$auxiliary"

    # Move the largest disk.
    echo "Move disk $n from $source to $destination"

    # Recursive step 2:
    # Move n-1 disks from auxiliary to destination peg.
    solve_hanoi $((n - 1)) "$auxiliary" "$source" "$destination"
}

# Check input
if [ $# -ne 1 ]; then
    echo "Usage: $0 <number_of_disks>"
    exit 1
fi

disks=$1

if ! [[ "$disks" =~ ^[0-9]+$ ]] || [ "$disks" -lt 1 ]; then
    echo "Please enter a positive integer."
    exit 1
fi

echo "Tower of Hanoi with $disks disk(s):"
echo "----------------------------------"

# Start the recursive solution.
solve_hanoi "$disks" "A" "B" "C"