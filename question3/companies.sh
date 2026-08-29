#!/bin/bash

# Check whether a URL was provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <CSV_URL>"
    exit 1
fi

URL="$1"
TEMP_FILE=$(mktemp)

# Download the CSV file
if ! curl -fsSL "$URL" -o "$TEMP_FILE"; then
    echo "Error: Failed to retrieve the CSV dataset."
    rm -f "$TEMP_FILE"
    exit 1
fi

# Check whether the downloaded file is empty
if [ ! -s "$TEMP_FILE" ]; then
    echo "Error: Downloaded CSV file is empty."
    rm -f "$TEMP_FILE"
    exit 1
fi

# Display table header
printf "%-45s %-35s %-10s\n" "Company" "Location" "Founded"
printf "%-45s %-35s %-10s\n" \
       "---------------------------------------------" \
       "-----------------------------------" \
       "----------"

# Process CSV
awk '
BEGIN {
    OFS = "|"
}

# Skip the header
NR == 1 {
    next
}

{
    line = $0
    field = ""
    field_no = 0
    in_quotes = 0

    # Parse CSV fields while respecting quoted commas
    for (i = 1; i <= length(line); i++) {
        char = substr(line, i, 1)

        if (char == "\"") {
            in_quotes = !in_quotes
        }
        else if (char == "," && !in_quotes) {
            field_no++

            if (field_no == 2)
                company = field

            if (field_no == 5)
                location = field

            field = ""
        }
        else {
            field = field char
        }
    }

    # Last field
    field_no++

    if (field_no == 8)
        founded = field

    # Remove surrounding quotes
    gsub(/^"|"$/, "", company)
    gsub(/^"|"$/, "", location)
    gsub(/^"|"$/, "", founded)

    # Only process records with a valid founding year
    if (founded ~ /^[0-9]+$/) {
        print founded, company, location
    }
}
' "$TEMP_FILE" |
sort -t'|' -k1,1n |
while IFS='|' read -r founded company location
do
    printf "%-45s %-35s %-10s\n" "$company" "$location" "$founded"
done

# Remove temporary file
rm -f "$TEMP_FILE"