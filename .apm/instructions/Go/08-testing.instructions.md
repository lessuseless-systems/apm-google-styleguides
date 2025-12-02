---
created: 2025-12-01T13:48:00 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/go/guide
applyTo: "**/*.go"
author: 
---

## Testing

<a id="useful-test-failures"></a>

### Useful test failures

When a test fails, the failure message should clearly explain what went wrong,
what was expected, and what the actual result was. This allows the maintainer to
diagnose the problem quickly.

```go
// Good:
if got, want := 0, 1; got != want {
    t.Errorf("got %d, want %d", got, want)
}
```

Avoid vague failure messages that require the maintainer to read the test code to
understand what went wrong.

```go
// Bad:
if got, want := 0, 1; got != want {
    t.Errorf("failure")
}
```

When comparing complex types, use a library like [`cmp`] to generate a diff.

```go
// Good:
if diff := cmp.Diff(want, got); diff != "" {
    t.Errorf("Process() mismatch (-want +got):\n%s", diff)
}
```

[`cmp`]: https://pkg.go.dev/github.com/google/go-cmp/cmp

See also:

*   [Test double packages](02-naming.instructions.md#naming-doubles)
