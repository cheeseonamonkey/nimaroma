import std/[os, strutils, unittest]

import nimaroma

suite "library facade":
  test "analyzes a path through the public API":
    let project = currentSourcePath.parentDir / "fixtures" / "project"
    let output = analyze(project)

    check output.contains("first.nim")
    check output.contains("second.nim")
