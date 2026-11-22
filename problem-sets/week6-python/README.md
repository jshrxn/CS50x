# Week 6 — Python

High-level abstraction applied to familiar problems: earlier C programs reimplemented in Python, and new ones built on its native data structures, file handling, and standard library.

---

## Hello

A Python reimplementation of Week 1's first program. Prompts the user for their name with `input` and prints a greeting.

**Concepts:** Python program structure, `input` and `print`, and the absence of compilation, headers, and format specifiers.

---

## Mario (More)

A reimplementation of Week 1's double half-pyramid. The program prompts for a height between 1 and 8 with `get_int`, re-prompting until the input is valid, then prints two right-aligned pyramids of `#` separated by a two-space gap. For height `h`, row `x` (0-indexed) has `h - x - 1` leading spaces and `x + 1` bricks on each side, and each row is assembled with `print(..., end="")` followed by a single newline.

**Concepts:** nested loops with `range`, input validation with a `while` loop, controlling output with `print`'s `end` argument, porting identical logic across languages.

---

## Credit

A reimplementation of Week 1's card validator, classifying a card number as **AMEX**, **MASTERCARD**, **VISA**, or **INVALID** using Luhn's Algorithm and prefix rules.

Digits are extracted arithmetically, with `% 10` for the last digit and `//=` to drop it, and the loop counts the number's length as it goes. Every second digit is doubled, and any two-digit product is reduced to the sum of its digits. If the checksum's last digit is 0, a copy of the number is floor-divided down to its first two digits, and the card type is determined from those digits together with the total length. Negative input is rejected at the prompt.

Python's integers have arbitrary precision, so the overflow concern that required `get_long` in C does not arise here.

**Concepts:** floor division (`//`) versus true division (`/`), arbitrary-precision integers, single-pass digit processing, compound conditionals.

---

## Readability

A reimplementation of Week 2's reading-level calculator using the Coleman-Liau index. The logic is decomposed into three functions:

- **`count_letters`:** counts alphabetic characters with `isalpha`.
- **`count_words`:** counts transitions from whitespace to non-whitespace using a state flag, so runs of consecutive spaces are not counted as extra words.
- **`count_sentences`:** counts the terminators `.`, `!`, and `?`.

The results feed the Coleman-Liau formula, which uses letters and sentences per 100 words. The output is formatted with an f-string and bounded to `Before Grade 1` and `Grade 16+` at the extremes.

**Concepts:** function decomposition, string methods, state tracking across a loop, floating-point arithmetic, f-string formatting.

---

## DNA

A DNA profiling tool that identifies a person from a DNA sequence using Short Tandem Repeats (STRs), short sequences that repeat consecutively at specific locations in the genome. The number of repeats varies between individuals, so a set of STR counts acts as a fingerprint.

The program takes a CSV database and a sequence file as command-line arguments and validates the argument count and the file extensions before doing any work. It then:

1. Parses the database with `csv.DictReader`, taking the STR names directly from the header row.
2. Reads the DNA sequence from the text file.
3. Computes the longest run of consecutive repeats for each STR, using the provided `longest_match` helper, and stores the results in a dictionary keyed by STR.
4. Compares those counts against each person in the database and prints the name of the first profile that matches on every STR, or `No match` if none does.

Files are opened with context managers so they are closed deterministically, and the comparison exits a profile's check at the first mismatch.

**Concepts:** command-line arguments (`sys.argv`), `csv.DictReader`, dictionaries as lookup tables, context managers (`with`), `pathlib` for extension checks, early exit with `sys.exit`, data-processing pipelines (parse, compute, compare).

---

## Reflections

Week 6 worked as a controlled comparison of two languages. Hello, Mario, and Credit had already been solved in C, so rewriting them in Python isolated what changes and what does not: the algorithms are identical, but the bookkeeping disappears. There are no types to declare, no header files, no overflow to guard against, and no memory to manage. Readability and DNA then showed what the language adds, with strings, dictionaries, CSV parsing, and file handling available as built-ins instead of structures to build by hand. DNA in particular had the shape of real-world scripting: read structured data, compute over it, and compare the results.

The main lesson was that abstraction removes the bookkeeping but not the need to understand the algorithm. Having built the same logic where the machine was visible makes it clear what Python is doing on the programmer's behalf.
