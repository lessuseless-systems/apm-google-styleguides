---
created: 2025-11-29T22:10:15 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/pyguide.html
applyTo: "**/*.py"
author: 
---

### 2.16 Lexical Scoping[](https://google.github.io/styleguide/pyguide.html#216-lexical-scoping)

Okay to use.

#### 2.16.1 Definition[](https://google.github.io/styleguide/pyguide.html#2161-definition)

A nested Python function can refer to variables defined in enclosing functions, but cannot assign to them. Variable bindings are resolved using lexical scoping, that is, based on the static program text. Any assignment to a name in a block will cause Python to treat all references to that name as a local variable, even if the use precedes the assignment. If a global declaration occurs, the name is treated as a global variable.

An example of the use of this feature is:

```python
def get_adder(summand1):
  """Returns a function that adds numbers to a given summand."""
  def adder(summand2):
    return summand1 + summand2

  return adder
```

#### 2.16.2 Pros[](https://google.github.io/styleguide/pyguide.html#2162-pros)

Often results in clearer, more elegant code. Especially comforting to experienced Lisp and Scheme (and Haskell and ML and …) programmers.

#### 2.16.3 Cons[](https://google.github.io/styleguide/pyguide.html#2163-cons)

Can lead to confusing bugs. For example:

```python
i = 4
def foo(x):
  def bar():
    print(i, end='')
  # ...
  # A bunch of code here
  # ...
  for i in x:  # Ah, i *is* local to foo, so this is what bar sees
    print(i, end='')
  bar()
```

So `foo([1, 2, 3])` will print `1 2 3 3`, not `1 2 3 4`.

#### 2.16.4 Decision[](https://google.github.io/styleguide/pyguide.html#2164-decision)

Okay to use.

### 2.17 Function and Method Decorators[](https://google.github.io/styleguide/pyguide.html#217-function-and-method-decorators)

Use decorators judiciously when there is a clear advantage.

#### 2.17.1 Definition[](https://google.github.io/styleguide/pyguide.html#2171-definition)

[Decorators for Functions and Methods](https://docs.python.org/3/glossary.html#term-decorator) (known as “Java Annotations” in Java). One can say `@my_decorator` on the line before a function definition, and that function is then equivalent to `my_decorator(function_name)`. The decorator is a function that takes the function as an argument and returns a replacement for the function. See [python.org for more details](https://docs.python.org/3/reference/compound_stmts.html#function-definitions).

#### 2.17.2 Pros[](https://google.github.io/styleguide/pyguide.html#2172-pros)

Elegantly specifies some transformation on a method; the transformation might eliminate some repetitive code, enforce invariants, etc.

#### 2.17.3 Cons[](https://google.github.io/styleguide/pyguide.html#2173-cons)

Decorators can perform arbitrary operations on a function’s arguments or return values, resulting in surprising implicit behavior. Additionally, decorators can change the object that is being decorated. For example, a decorator might return a class instead of a function, or a different function entirely. This can make the code harder to understand and debug.

#### 2.17.4 Decision[](https://google.github.io/styleguide/pyguide.html#2174-decision)

Use decorators judiciously when there is a clear advantage. Decorators should follow the same import and naming guidelines as functions. Decorator pydoc should clearly state that the function is a decorator. Write unit tests for decorators.

Avoid external dependencies in the decorator itself (e.g. don’t rely on files, sockets, database connections, etc.), since they might not be available when the decorator runs (at import time, perhaps from `pydoc` or other tools). A decorator that is called with valid parameters should (as much as possible) guarantee to succeed in all cases.

Decorators are a special case of “top level code” - see [main](https://google.github.io/styleguide/pyguide.html#s3.17-main) for more discussion.
