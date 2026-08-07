---
description: Refactor Python code to comply with the Google Python Style Guide
---

## What I do

Refactor Python files to match the Google Python Style Guide.

## When to use me

Use this when asked to fix Python code style, review Python code for style compliance, or refactor a Python codebase to meet Google's standards.

## Rules

### Imports

- Only import packages and modules, not individual classes/functions.
- Use full package paths. No relative imports.
- Only `from x import y` when `y` is a module name.
- `from x import y as z` only when: name collision, conflict with local name, or inconveniently long name.

### Exceptions

- Raise built-in exceptions (`ValueError`, `TypeError`) for precondition violations.
- Never use `assert` for validation logic — only for invariants that could be removed without breaking code.
- Never use bare `except:` — always specify exception type.
- Minimize `try` block size. Use `finally` for cleanup.

### Mutable Global State

- Avoid mutable module-level state. Use module-level constants (UPPER_CASE) freely.
- Mutable globals get `_` prefix and must be accessed through public functions.

### Comprehensions

- Simple comprehensions with single `for` and optional single `if` only.
- Nested `for` clauses must be unrolled into regular nested `for` blocks.

### Default Arguments

- Never use mutable defaults (`[]`, `{}`, `set()`, `time.time()`, etc.).
- Use `None` sentinel: `def foo(a: list | None = None): if a is None: a = []`
- Immutable defaults like `()` and `0` are fine.

### True/False Evaluations

- Use implicit truthiness: `if x:` not `if len(x) > 0:` or `if x == True:`.
- Use `if x is None:` for None checks.
- Use `if not x:` rather than `if x == False:`.
- For integers, compare explicitly: `if count == 0:`.

### Properties

- `@property` only for trivially derived values or read-only access.
- Plain attribute access for simple fields — no getter/setter methods.
- Avoid `@staticmethod` — use module-level functions instead.
- `@classmethod` only for named constructors.

### Naming

- `module_name`, `function_name`, `variable_name`, `ClassName`, `CONSTANT_NAME`.
- No `__double_underscore` name mangling unless needed for subclass access.
- No single-letter names except trivial counters (`i`, `j`, `k`) in tight loops.
- Avoid names like `list`, `dict`, `file`, `str` that shadow builtins.

### Line Length & Indentation

- Maximum 80 characters per line.
- 4-space indentation. No tabs.
- Use implicit line continuation (inside `()`, `[]`, `{}`). Never backslash.
- Break at highest syntactic level. Align wrapped elements or use 4-space hanging indent.

### Whitespace

- No spaces inside `()`, `[]`, `{}`.
- Space after `,`, `:`, `;`. No space before them.
- No space before `(` in calls, indexing, or slicing.
- Surround binary operators with single space. No space around `=` in keyword arguments (exception: `param: type = default`).

### Blank Lines

- Two blank lines between top-level definitions (class, function).
- One blank line between methods in a class.
- One blank line between class docstring and first method.

### Docstrings

- `"""triple double quotes"""` only.
- Summary line (≤80 chars) + period/question mark/exclamation + blank line + body.
- Required on every module, class, and public function/method.
- Use `Yields:` (not `Returns:`) for generator functions.

### Type Annotations

- Add type hints to all public APIs.
- Use `| None` syntax (Python 3.10+) or `Optional`.
- Use `Sequence`/`Mapping`/`AbstractSet` for parameters, `list`/`dict`/`set` for return types.
- Type alias complex types. Use `TYPE_CHECKING` for circular imports.

### Miscellaneous Cleanups

- Remove semicolons. Remove trailing whitespace.
- Replace `lambda` spanning >1 line with a nested `def`.
- Use `operator.mul`, `operator.itemgetter`, etc. instead of trivial lambdas.
- `map()`/`filter()` with lambda → generator expressions.
- No `__del__` methods. Use context managers for cleanup.
- Use `for line in file:` not `file.readlines()`.
- Use `for key in dict:` not `dict.keys()`.
