import std/unittest

import nimaroma/metrics

suite "metric edge cases":
  test "ignores nested-looking control flow inside block comments":
    let report = analyzeSource("""
#[
if dangerous and confusing:
  discard
]#
proc answer(): int =
  42
""")

    check report.cyclomaticComplexity == 1
    check report.cognitiveComplexity == 0
    check report.commentLines == 4
    check report.sourceLines == 2

  test "empty source has stable zero-size metrics":
    let report = analyzeSource("")

    check report.cyclomaticComplexity == 1
    check report.cognitiveComplexity == 0
    check report.sourceLines == 0
    check report.halstead.volume == 0.0
    check report.maintainabilityIndex == 100.0

  test "starts a new cognitive increment when boolean operators change":
    let report = analyzeSource("""
proc valid(a, b, c: bool): bool =
  a and b or c
""")

    check report.cognitiveComplexity == 2

  test "counts a case as one cognitive flow break":
    let report = analyzeSource("""
case value
of 1:
  discard
of 2:
  discard
else:
  discard
""")

    check report.cognitiveComplexity == 1
