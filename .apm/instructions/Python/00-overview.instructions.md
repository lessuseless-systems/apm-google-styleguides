---
created: 2025-11-29T22:10:15 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/pyguide.html
applyTo: "**/*.py"
author: 
---

# Google Python Style Guide

> ## Excerpt
> Style guides for Google-originated open-source projects

---

## 1 Background[](https://google.github.io/styleguide/pyguide.html#1-background)

Python is the main dynamic language used at Google. This style guide is a list of _dos and don’ts_ for Python programs.

To help you format code correctly, we’ve created a [settings file for Vim](https://google.github.io/styleguide/google_python_style.vim). For Emacs, the default settings should be fine.

Many teams use the [Black](https://github.com/psf/black) or [Pyink](https://github.com/google/pyink) auto-formatter to avoid arguing over formatting.

## 2 Python Language Rules[](https://google.github.io/styleguide/pyguide.html#2-python-language-rules)

### 2.1 Lint[](https://google.github.io/styleguide/pyguide.html#21-lint)

Run `pylint` over your code using this [pylintrc](https://google.github.io/styleguide/pylintrc).

#### 2.1.1 Definition[](https://google.github.io/styleguide/pyguide.html#211-definition)

`pylint` is a tool for finding bugs and style problems in Python source code. It finds problems that are typically caught by a compiler for less dynamic languages like C and C++. Because of the dynamic nature of Python, some warnings may be incorrect; however, spurious warnings should be fairly infrequent.

#### 2.1.2 Pros[](https://google.github.io/styleguide/pyguide.html#212-pros)

Catches easy-to-miss errors like typos, using-vars-before-assignment, etc.

#### 2.1.3 Cons[](https://google.github.io/styleguide/pyguide.html#213-cons)

`pylint` isn’t perfect. To take advantage of it, sometimes we’ll need to write around it, suppress its warnings or fix it.

#### 2.1.4 Decision[](https://google.github.io/styleguide/pyguide.html#214-decision)

Make sure you run `pylint` on your code.

Suppress warnings if they are inappropriate so that other issues are not hidden. To suppress warnings, you can set a line-level comment:

```ruby
def do_PUT(self):  # WSGI name, so pylint: disable=invalid-name
  ...
```

`pylint` warnings are each identified by symbolic name (`empty-docstring`) Google-specific warnings start with `g-`.

If the reason for the suppression is not clear from the symbolic name, add an explanation.

Suppressing in this way has the advantage that we can easily search for suppressions and revisit them.

You can get a list of `pylint` warnings by doing:

To get more information on a particular message, use:

```lua
pylint --help-msg=invalid-name
```

Prefer `pylint: disable` to the deprecated older form `pylint: disable-msg`.

Unused argument warnings can be suppressed by deleting the variables at the beginning of the function. Always include a comment explaining why you are deleting it. “Unused.” is sufficient. For example:

```python
def viking_cafe_order(spam: str, beans: str, eggs: str | None = None) -> str:
    del beans, eggs  # Unused by vikings.
    return spam + spam + spam
```

Other common forms of suppressing this warning include using ‘`_`’ as the identifier for the unused argument or prefixing the argument name with ‘`unused_`’, or assigning them to ‘`_`’. These forms are allowed but no longer encouraged. These break callers that pass arguments by name and do not enforce that the arguments are actually unused.
