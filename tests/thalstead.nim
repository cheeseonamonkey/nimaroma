import std/[math, unittest]

import nimaroma/metrics

suite "Halstead metrics":
  test "counts Nim operators and operands":
    let report = analyzeSource("let answer = 42")

    check report.halstead.distinctOperators == 1
    check report.halstead.distinctOperands == 2
    check report.halstead.totalOperators == 1
    check report.halstead.totalOperands == 2
    check report.halstead.volume == 3.0 * log2(3.0)

  test "derives vocabulary, length, difficulty, and effort":
    let metrics = analyzeSource("let answer = 42").halstead
    let expectedVolume = 3.0 * log2(3.0)

    check metrics.vocabulary == 3
    check metrics.length == 3
    check metrics.calculatedLength == 2.0
    check metrics.difficulty == 0.5
    check metrics.effort == 0.5 * expectedVolume

  test "comments and strings do not add decision points":
    let report = analyzeSource("""
# if value and other:
let label = "if this and that"
""")

    check report.cyclomaticComplexity == 1
