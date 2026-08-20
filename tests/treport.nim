import std/[strutils, unittest]

import nimaroma/[metrics, report, scan]

suite "terminal report":
  test "shows the metrics useful for prioritizing a file":
    let output = formatReport(FileReport(
      path: "src/example.nim",
      metrics: MetricsReport(
        cyclomaticComplexity: 7,
        cognitiveComplexity: 5,
        sourceLines: 20,
        maintainabilityIndex: 56.25,
        halstead: HalsteadMetrics(volume: 123.4, difficulty: 4.5, effort: 555.3,
          distinctOperators: 4, distinctOperands: 8, totalOperators: 12,
          totalOperands: 16, vocabulary: 12, length: 28, calculatedLength: 32.0)
      )
    ))

    check output.contains("src/example.nim")
    check output.contains("CC 7")
    check output.contains("Cognitive 5")
    check output.contains("MI 56.25")
    check output.contains("Halstead volume 123.40")
    check output.contains("difficulty 4.50")
    check output.contains("effort 555.30")
