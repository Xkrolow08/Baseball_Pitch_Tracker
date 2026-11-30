pitch_counts=(80 90 100)

total=0
highest=0
number_of_starts=${#pitch_counts[@]}

for pitches in "${pitch_counts[@]}"; do
    echo "$pitches pitches"

    total=$((total + pitches))

    if (( pitches > highest )); then
        highest=$pitches
    fi
done

average=$(awk "BEGIN { printf \"%.1f\", $total / $number_of_starts }")

echo ""
echo "SEASON SUMMARY"
echo "-----------------"
echo "Total pitches: $total"
echo "Average pitches per start: $average"
echo "Highest pitch count: $highest"
