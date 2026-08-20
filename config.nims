import std/os

# The AST modules live beside the active Nim compiler, not in its standard lib.
switch("path", parentDir(parentDir(selfExe())))
# begin Nimble config (version 2)
when withDir(thisDir(), system.fileExists("nimble.paths")):
  include "nimble.paths"
# end Nimble config
