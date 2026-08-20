import std/unittest

import nimaroma/metrics

suite "AST-based complexity":
  test "counts compile-time branches and short-circuit expressions":
    let report = analyzeSource("""
when defined(windows) or defined(linux):
  discard
else:
  discard
""")

    check report.cyclomaticComplexity == 3

  test "counts each case arm but not its else arm":
    let report = analyzeSource("""
proc classify(value: int): int =
  case value
  of 1:
    1
  of 2:
    2
  else:
    0
""")

    check report.cyclomaticComplexity == 3
