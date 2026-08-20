## Nimaroma finds metric-based maintainability smells in Nim source code.

import nimaroma/[metrics, report, scan]

export metrics, report, scan

proc analyze*(path: string): string =
  ## Analyzes a Nim file or directory and returns a terminal-ready report.
  formatReports(analyzePath(path))

when isMainModule:
  import std/os

  if paramCount() != 1:
    quit("Usage: nimaroma <file-or-directory>", QuitFailure)
  try:
    echo analyze(paramStr(1))
  except ValueError as error:
    quit("nimaroma: " & error.msg, QuitFailure)
