#! /usr/bin/env python
from sys import argv
from sys import stderr
import json


def maxLitTimeLPT(lanterns, batteries):
    sorted_batteries = sorted(batteries, reverse=True)
    light_charges = [0] * lanterns
    battery_assignments = [[] for _ in range(lanterns)]

    for duration in sorted_batteries:
        on_the_blink = light_charges.index(min(light_charges))
        battery_assignments[on_the_blink].append(duration)
        light_charges[on_the_blink] += duration

    return min(light_charges)

def maxLitTime(lanterns, batteries):
    if len(batteries) < lanterns:
        return 0

    batteries.sort()
    total_charge = sum(batteries)

    while batteries[-1] > total_charge // lanterns:
        total_charge -= batteries.pop()
        lanterns -= 1

    return total_charge // lanterns

if __name__ == '__main__':
    if len(argv) == 3:
        lanterns = int(argv[1])
        batteries = json.loads(argv[2])
        print("# Given:", file=stderr)
        print("# * lanterns:", lanterns, file=stderr)
        print("# * batteries:", batteries, file=stderr)
        print("# Result:", file=stderr)
        print(maxLitTime(lanterns, batteries))
    else:
        print("Usage: challenge.py <no-of-lanterns> '<csv-batteries>'", file=stderr)
