---
created: 2025-11-29T22:10:15 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/pyguide.html
applyTo: "**/*.py"
author: 
---

### 2.18 Threading[](https://google.github.io/styleguide/pyguide.html#218-threading)

Do not rely on the atomicity of built-in types.

While Python’s built-in data types such as dictionaries appear to have atomic operations, there are corner cases where they are not atomic (e.g. if `__hash__` or `__eq__` are implemented as Python methods) and their atomicity should not be relied upon. Neither should you rely on atomic variable assignment (since this in turn depends on dictionaries).

Use the `queue` module’s `Queue` data type as the preferred way to communicate data between threads. Otherwise, use the `threading` module and its locking primitives. Learn about the proper use of condition variables so you can use `threading.Condition` instead of using lower-level locks.

### 2.19 Power Features[](https://google.github.io/styleguide/pyguide.html#219-power-features)

Avoid these features.

#### 2.19.1 Definition[](https://google.github.io/styleguide/pyguide.html#2191-definition)

Python is an extremely flexible language and gives you many fancy features such as custom metaclasses, access to bytecode, on-the-fly compilation, dynamic inheritance, object reparenting, import hacks, reflection (e.g. some uses of `getattr()`), modification of system internals, etc.

#### 2.19.2 Pros[](https://google.github.io/styleguide/pyguide.html#2192-pros)

These are powerful language features. They can make your code more compact.

#### 2.19.3 Cons[](https://google.github.io/styleguide/pyguide.html#2193-cons)

It’s very tempting to use these “cool” features when they’re not absolutely necessary. It’s harder to read, understand, and debug code that’s using unusual features underneath. It doesn’t seem that way at first (to the original author), but when revisiting the code, it tends to be more difficult than code that is longer but straightforward.

#### 2.19.4 Decision[](https://google.github.io/styleguide/pyguide.html#2194-decision)

Avoid these features.

Standard library modules and classes that internally use these features are okay to use (for example, `abc.ABCMeta`, `dataclasses`, and `enum`).
