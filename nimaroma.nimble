# Package

import std/os

version       = "0.1.0"
author        = "cheeseonamonkey"
description   = "A Nim code-metric analyzer for cyclomatic complexity, maintainability, and Halstead volume"
license       = "MIT"
srcDir        = "src"
installExt    = @["nim"]
bin           = @["nimaroma"]


# Dependencies

# Nimaroma uses Nim's compiler AST. The API is internal, so keep this pinned
# until compatibility with another compiler version is explicitly verified.
requires "nim == 2.2.10"

let nimExe = findExe("nim")
if nimExe.len == 0:
  quit "Nimaroma needs the Nim compiler to parse Nim source."
switch("path", parentDir(parentDir(nimExe)))
