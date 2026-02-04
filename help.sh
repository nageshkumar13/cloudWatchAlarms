#!/bin/bash

# -----------------------------
# CONFIG
# -----------------------------
INCOMING_DIR="incoming/fixed_income"
PROCESSING_DIR="processing/fixed_income"

# Date format in filename: mm.dd.yy
TODAY_DASH=$(date +"%-m.%d.%y")   # 2.04.26
TODAY_UNDER=$(date +"%m_%d_%y")   # 02_04_26

# Ensure processing directory exists
mkdir -p "$PROCESSING_DIR"

# -----------------------------
# PROCESS FILES
# -----------------------------
find "$INCOMING_DIR" -type f -name "*$TODAY_DASH*.csv" | while IFS= read -r FILE
do
    BASENAME=$(basename "$FILE")

    # Detect TYPE (exact, space-safe)
    if [[ "$BASENAME" =~ (^|[[:space:]])SRTB([[:space:]]|$) ]]; then
        TYPE="SRTB"
    elif [[ "$BASENAME" =~ (^|[[:space:]])TJM([[:space:]]|$) ]]; then
        TYPE="TJM"
    else
        echo "Skipping unknown file: $BASENAME"
        continue
    fi

    # Extract prefix (everything before TYPE)
    PREFIX=$(echo "$BASENAME" | sed "s/[[:space:]]$TYPE.*//")

    # Build new filename (preserve extension)
    NEW_NAME="${PREFIX}_${TYPE}_${TODAY_UNDER}.csv"
    NEW_NAME=$(echo "$NEW_NAME" | tr ' ' '_')

    # Move file safely
    mv -n "$FILE" "$PROCESSING_DIR/$NEW_NAME"

    echo "Moved: $BASENAME → $NEW_NAME"
done

