#!/bin/bash

# Check whether a URL argument was provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <CSV_URL>"
    exit 1
fi

csv_url="$1"

# Download the CSV data
csv_data=$(curl -fsSL "$csv_url")

# Check whether the download was successful
if [ $? -ne 0 ] || [ -z "$csv_data" ]; then
    echo "Error: Failed to retrieve the CSV dataset."
    exit 1
fi

# Print header
printf "%-45s %-35s %s\n" "Company" "Location" "Founded"
printf "%-45s %-35s %s\n" "---------------------------------------------" \
                            "-----------------------------------" \
                            "-------"

# Extract Company, Location and Founded columns,
# then sort the records by founding year.
echo "$csv_data" |
awk -F',' '
NR == 1 {
    for (i = 1; i <= NF; i++) {
        if ($i == "Name") name_col = i
        if ($i == "Location") location_col = i
        if ($i == "Founded") founded_col = i
    }
    next
}
{
    name = $name_col
    location = $location_col
    founded = $founded_col

    # Remove surrounding double quotes
    gsub(/^"|"$/, "", name)
    gsub(/^"|"$/, "", location)
    gsub(/^"|"$/, "", founded)

    print founded "\t" name "\t" location
}' |
sort -n -k1,1 |
awk -F'\t' '
{
    printf "%-45s %-35s %s\n", $2, $3, $1
}'