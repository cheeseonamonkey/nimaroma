import std/[math, unittest]

import nimaroma/metrics

suite "nimaroma metrics":
  test "cyclomatic complexity starts at one and counts decisions":
    let report = analyzeSource("""
proc classify(n: int): int =
  if n > 0 and n < 10:
    1
  elif n == 0:
    0
  else:
    -1
""")

    check report.cyclomaticComplexity == 4

  test "comments and blank lines are not source lines":
    let report = analyzeSource("""
# Explains the module.

proc answer(): int =
  # Explains the return value.
  return 42
""")

    check report.sourceLines == 2
    check report.commentLines == 2

  test "maintainability index uses the documented Radon derivative":
    let volume = 100.0
    let complexity = 4
    let sourceLines = 20
    let commentPercent = 0.0
    let expected = 100.0 * (
      171.0 - 5.2 * ln(volume) - 0.23 * complexity.float -
      16.2 * ln(sourceLines.float) +
      50.0 * sin(sqrt(2.4 * commentPercent))
    ) / 171.0

    check maintainabilityIndex(volume, complexity, sourceLines, commentPercent) == expected

  test "maintainability index is bounded and handles empty input":
    check maintainabilityIndex(0.0, 1, 0, 0.0) == 100.0
    check maintainabilityIndex(1_000_000.0, 100, 10_000, 0.0) == 0.0
