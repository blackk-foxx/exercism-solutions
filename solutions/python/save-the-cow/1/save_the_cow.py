"""
    Save the Cow solution
"""

from enum import Enum, auto

class GameOverError(Exception):
    pass

class GameStatus(Enum):
    ONGOING = auto()
    LOSE = auto()
    WIN = auto()

class SaveTheCow:
    def __init__(self, word):
        self._word = word
        self._mask = ['_'] * len(word)
        self._status = GameStatus.ONGOING
        self._remaining_guesses = 9

    @property
    def remaining_guesses(self):
        """
            The number of remaining guesses.
        """
        return self._remaining_guesses

    def guess(self, letter):
        """
            Process a guess.
        """
        if self._status != GameStatus.ONGOING:
            raise GameOverError
        letter_indices = find_all(letter, self._word)
        if letter_indices and letter not in self._mask:
            for i in letter_indices:
                self._mask[i] = letter
            self.handle_correct_guess()
        else:
            self.handle_incorrect_guess()

    def handle_correct_guess(self):
        """
            Update the game status on a correct guess.
        """
        if '_' not in self._mask:
            self._status = GameStatus.WIN

    def handle_incorrect_guess(self):
        """
            Update the same status on an incorrect guess.
        """
        if self._remaining_guesses == 0:
            self._status = GameStatus.LOSE
        else:
            self._remaining_guesses -= 1

    def get_masked_word(self):
        return "".join(self._mask)

    def get_status(self):
        """
            Get the game status
        """
        return self._status

def find_all(letter, string):
    """
        Return the index of each occurrence of the given letter in the
        given string.
    """
    return [
        index for index, char in enumerate(string)
        if letter == char
    ]
