# nimaroma

`nimaroma` finds metric-based maintainability smells in Nim source code.
It uses Nim 2.2.10's compiler AST for syntax-aware complexity analysis.

## Metrics

- Cyclomatic Complexity (CC): one plus each decision (`if`, `elif`, `while`,
  `for`, `of`, `except`, `when`, `and`, and `or`).
- Maintainability Index (MI): Radon's documented 0–100 derivative, based on
  Halstead volume, CC, source lines, and comment percentage.
- Cognitive Complexity: a nesting-sensitive control-flow readability score.
- Halstead vocabulary, length, calculated length, volume, difficulty, and effort.

Metrics prioritize code to inspect; they are signals, not bug reports.

## Install and run

```sh
nimble install nimaroma
nimaroma src/
```

Or run from a checkout:

```sh
nimble run -- src/
```

## Library

The Nim compiler AST is an internal module, so consumers must use Nim 2.2.10
and make the compiler root importable. Add this to the consuming project's
`config.nims`:

```nim
import std/os
switch("path", parentDir(parentDir(selfExe())))
```

Then use the library normally:

```nim
import nimaroma

echo analyze("src")
```

## Development

```sh
nimble test
```
