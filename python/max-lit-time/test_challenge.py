#! /usr/bin/env python
import unittest
from challenge import maxLitTimeLPT
from challenge import maxLitTime


class MaxLitTimeLPTTests(unittest.TestCase):
    @unittest.expectedFailure
    def test_example1(self):
        self.assertEqual(4, maxLitTimeLPT(2, [3, 3, 3]))

    def test_example2(self):
        self.assertEqual(8, maxLitTimeLPT(3, [10, 10, 3, 5]))

    def test_example3(self):
        self.assertEqual(2, maxLitTimeLPT(2, [100, 1, 1]))

    def test_example4(self):
        self.assertEqual(0, maxLitTimeLPT(3, [100, 100]))


class ChallengeTests(unittest.TestCase):
    def test_example1(self):
        self.assertEqual(4, maxLitTime(2, [3, 3, 3]))

    def test_example2(self):
        self.assertEqual(8, maxLitTime(3, [10, 10, 3, 5]))

    def test_example3(self):
        self.assertEqual(2, maxLitTime(2, [100, 1, 1]))

    def test_example4(self):
        self.assertEqual(0, maxLitTime(3, [100, 100]))


if __name__ == '__main__':
    unittest.main()
