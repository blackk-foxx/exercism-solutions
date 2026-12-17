"""
    Bottle song solution.
"""

STRING_FOR_NUMBER = [
    "no",
    "one",
    "two",
    "three",
    "four",
    "five",
    "six",
    "seven",
    "eight",
    "nine",
    "ten",
]

def recite(start, take=1):
    """
        Return the subset of song verses where `start` is the starting 
        number of bottles and `take` is the total number of bottles that 
        fall over the course of the song subset.
    """
    verses = [verse(n) for n in range(start, start - take, -1)]
    return join(verses)


def verse(number):
    """
        Return the verse for the given number of bottles.
    """
    current_count = STRING_FOR_NUMBER[number].capitalize()
    current_items = format_items(number)
    next_count = STRING_FOR_NUMBER[number - 1]
    next_items = format_items(number - 1)
    fall_count = STRING_FOR_NUMBER[1]
    fallen_items = format_items(1)

    return [
        f"{current_count} {current_items} hanging on the wall,",
        f"{current_count} {current_items} hanging on the wall,",
        f"And if {fall_count} {fallen_items} should accidentally fall,",
        f"There'll be {next_count} {next_items} hanging on the wall.",
    ]


def format_items(number):
    """
        Return a string representing plural bottles or singular bottle
        given the number of bottles.
    """
    plural = number != 1
    return "green bottle" + ("s" if plural else "")


def join(lists, separator=""):
    """
        Join a list of lists with the given separator.
    """
    if len(lists) == 1:
        return lists[0]
    return lists[0] + [separator] + join(lists[1:])
