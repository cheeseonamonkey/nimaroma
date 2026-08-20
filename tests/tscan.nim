import std/[os, strutils, unittest]

import nimaroma/scan

suite "project scanning":
  test "analyzes Nim files recursively and ignores other files":
    let project = currentSourcePath.parentDir / "fixtures" / "project"
    let reports = analyzePath(project)

    check reports.len == 2
    check reports[0].path.endsWith("first.nim")
    check reports[0].metrics.cyclomaticComplexity == 2
    check reports[1].path.endsWith("nested/second.nim")
