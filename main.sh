#!/bin/bash
DATA_DIR="sample_data"
while true; do
    echo "Welcome to Baseball Pitch Tracker!"
    echo ""
    read -r -p "Enter pitcher name: " pitcher < /dev/tty
    read -r -p "Enter season year: " season < /dev/tty
    if [[ -z "$pitcher" ]]; then
        echo "Error: Pitcher name cannot be empty."
        exit 1
    fi

    if [[ ! "$season" =~ ^[0-9]{4}$ ]]; then
        echo "Error: Please enter a valid four-digit season."
        exit 1
    fi

    pitcher_file=$(echo "$pitcher" | tr '[:upper:]' '[:lower:]' | tr ' ' '_')
    DATA_FILE="$DATA_DIR/${pitcher_file}_${season}.txt"

    if [[ ! -f "$DATA_FILE" ]]; then
        echo "No sample data found for $pitcher in $season."
        exit 1
    fi
    exec 3< "$DATA_FILE"
    IFS= read -r data_pitcher <&3
    IFS= read -r data_season <&3
    total=0
    highest=0
    number_of_starts=0
    pitch_counts=()
    game_dates=()
    opponents=()
    echo ""
    echo "Pitcher: $pitcher"
    echo "Season: $season"
    echo ""
    echo "GAME PITCH COUNTS"
    echo ""
    while IFS=, read -r date opponent pitches <&3 || [[ -n "$date$opponent$pitches" ]]; do
	pitches=${pitches%$'\r'}
        [[ -z "$pitches" ]] && continue

        if [[ ! "$pitches" =~ ^[0-9]+$ ]]; then
            echo "Error: Invalid pitch count in data file."
            exit 1
        fi
	echo "Date= $date Opponent= $opponent Pitches= $pitches"
        total=$((total + pitches))
	pitch_counts+=("$pitches")
	game_dates+=("$date")
	opponents+=("$opponent")
        number_of_starts=$((number_of_starts + 1))

        if (( pitches > highest )); then
            highest=$pitches
        fi

    done

    if (( number_of_starts == 0 )); then
        echo "No game data available."
        exit 1
    fi

    average=$(awk "BEGIN { printf \"%.1f\", $total / $number_of_starts }")
    echo ""
    echo "SEASON SUMMARY"
    echo ""
    echo "Total pitches: $total"
    echo "Average pitches per start: $average"
    echo "Highest pitch count: $highest"
    echo ""
    echo "LAST FIVE STARTS"
    echo ""
    start_index=$((number_of_starts - 5))
    if (( start_index < 0 )); then
	start_index=0
    fi
    last_five_total=0

    for ((i=start_index; i<number_of_starts; i++)); do
        last_five_total=$((last_five_total + pitch_counts[i]))
    done

    last_five_count=$((number_of_starts - start_index))
    last_five_average=$(awk "BEGIN { printf \"%.1f\", $last_five_total / $last_five_count }")
    for ((i=start_index; i<number_of_starts; i++)); do
        echo "Date= ${game_dates[i]} Opponent= ${opponents[i]} Pitches= ${pitch_counts[i]}"
    done
    echo ""
    echo "Rolling five-start average: $last_five_average pitches"
    echo ""
    read -r -p "Would you like to search for another pitcher? (y/n): " again < /dev/tty

    if [[ "$again" != "y" && "$again" != "Y" ]]; then
        echo "Thanks for using Baseball Pitch Tracker!"
        break
    fi
    echo ""
done
