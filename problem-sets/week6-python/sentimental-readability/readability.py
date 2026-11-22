from cs50 import get_string

# Get user input
text = get_string("Text: ")

# Return the number of letters in a text given a user's input


def count_letters(text):
    letters = 0

    for i in range(len(text)):
        if str.isalpha(text[i]):
            letters += 1

    return letters

# Return the number of words in a text given the user's input


def count_words(text):
    words = 0
    prev_space = 1

    for i in range(len(text)):
        if not str.isspace(text[i]) and prev_space:
            words += 1
        prev_space = text[i].isspace()

    return words

# Return the number of sentences in a text given the users input


def count_sentences(text):
    sentences = 0

    for i in range(len(text)):
        if text[i] == "." or text[i] == '!' or text[i] == '?':
            sentences += 1

    return sentences


# Initialize variables
letters = count_letters(text)
words = count_words(text)
sentences = count_sentences(text)

# Compute the Coleman-Liau index
L = (100.0 * letters) / words
S = (100.0 * sentences) / words

index = 0.0588 * L - 0.296 * S - 15.8

# Print the Grade level
if index >= 16:
    print("Grade 16+")

elif index < 1:
    print("Before Grade 1")

else:
    print(f"Grade {index:.0f}")
