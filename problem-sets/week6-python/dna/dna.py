import csv
import sys
from pathlib import Path


def main():

    # Check for command-line usage
    if len(sys.argv) != 3:
        sys.exit("Usage: datapy <file.csv> <file.txt>")

    csv_file = sys.argv[1]
    txt_file = sys.argv[2]

    if Path(csv_file).suffix.lower() != '.csv':
        sys.exit(f"Error: '{csv_file}' must be a .csv file")

    if Path(txt_file).suffix.lower() != '.txt':
        sys.exit(f"Error: '{txt_file}' must be a .txt file")

    # Read database file into a variable
    with open(csv_file, 'r') as file:
        reader = csv.DictReader(file)
        strs = reader.fieldnames[1:]
        csv_data = list(reader)

    # Read DNA sequence file into a variable
    with open(txt_file, 'r', encoding='utf-8') as file:
        txt_data = file.read()

    # Find longest match of each STR in DNA sequence
    STR_counts = {}

    for STR in strs:
        STR_counts[STR] = longest_match(txt_data, STR)

    # Check database for matching profiles
    found = False

    for person in csv_data:

        match = True

        for STR in strs:

            if int(person[STR]) != STR_counts[STR]:
                match = False
                break

        if match:
            print(person["name"])
            found = True
            break

    if not found:
        print("No match")

    return


def longest_match(sequence, subsequence):
    """Returns length of longest run of subsequence in sequence."""

    # Initialize variables
    longest_run = 0
    subsequence_length = len(subsequence)
    sequence_length = len(sequence)

    # Check each character in sequence for most consecutive runs of subsequence
    for i in range(sequence_length):

        # Initialize count of consecutive runs
        count = 0

        # Check for a subsequence match in a "substring" (a subset of characters) within sequence
        # If a match, move substring to next potential match in sequence
        # Continue moving substring and checking for matches until out of consecutive matches
        while True:

            # Adjust substring start and end
            start = i + count * subsequence_length
            end = start + subsequence_length

            # If there is a match in the substring
            if sequence[start:end] == subsequence:
                count += 1

            # If there is no match in the substring
            else:
                break

        # Update most consecutive matches found
        longest_run = max(longest_run, count)

    # After checking for runs at each character in sequence, return longest run found
    return longest_run


main()
