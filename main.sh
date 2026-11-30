#!/bin/bash
DATA_FILE="sample_data/sample_game_logs.txt"

if [[ ! -f "$DATA_FILE" ]]; then
    echo "Error: Sample data file not found."
    exit 1
fi

{
    IFS= read -r pitcher
    IFS= read -r season
    total=0
    highest=0
    number_of_starts=0
    echo ""
    echo "Pitcher: $pitcher"
    echo "Season: $season"
    echo ""
    echo "GAME PITCH COUNTS"
    echo ""
    while IFS=, read -r date opponent pitches || [[ -n "$date$opponent$pitches" ]]; do
	pitches=${pitches%$'\r'}
	echo "Date= $date Opponent= $opponent Pitches= $pitches"
        [[ -z "$pitches" ]] && continue

        if [[ ! "$pitches" =~ ^[0-9]+$ ]]; then
            echo "Error: Invalid pitch count in data file."
            exit 1
        fi

        total=$((total + pitches))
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
    echo "-----------------"
    echo "Total pitches: $total"
    echo "Average pitches per start: $average"
    echo "Highest pitch count: $highest"
} < "$DATA_FILE"