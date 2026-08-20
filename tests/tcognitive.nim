import std/unittest

import nimaroma/metrics

suite "cognitive complexity":
  test "penalizes nested flow breaks more than flat branches":
    let report = analyzeSource("""
proc search(values: seq[int], target: int): bool =
  for value in values:
    if value == target:
      return true
  false
""")

    check report.cognitiveComplexity == 3

  test "counts a homogeneous logical chain once":
    let report = analyzeSource("""
proc valid(a, b, c: bool): bool =
  a and b and c
""")

    check report.cognitiveComplexity == 1
