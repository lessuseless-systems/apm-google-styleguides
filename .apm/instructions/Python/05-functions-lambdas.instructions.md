---
created: 2025-11-29T22:10:15 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/pyguide.html
applyTo: "**/*.py"
author: 
---

### 2.10 Lambda Functions[](https://google.github.io/styleguide/pyguide.html#210-lambda-functions)

Okay for one-liners.

#### 2.10.1 Definition[](https://google.github.io/styleguide/pyguide.html#2101-definition)

Lambdas define anonymous functions in an expression, as opposed to a statement.

#### 2.10.2 Pros[](https://google.github.io/styleguide/pyguide.html#2102-pros)

Convenient.

#### 2.10.3 Cons[](https://google.github.io/styleguide/pyguide.html#2103-cons)

Harder to read and debug than local functions. The lack of names means stack traces are more difficult to understand. Expressiveness is limited because the function may only contain an expression.

#### 2.10.4 Decision[](https://google.github.io/styleguide/pyguide.html#2104-decision)

Okay to use them for one-liners. If the code inside the lambda function is any longer than 60–80 chars, it’s probably better to define it as a regular (nested) function.

For common operations like multiplication, use the functions from the `operator` module instead of lambda functions. For example, prefer `operator.mul` to `lambda x, y: x * y`.

### 2.11 Conditional Expressions[](https://google.github.io/styleguide/pyguide.html#211-conditional-expressions)

Okay for one-liners.

#### 2.11.1 Definition[](https://google.github.io/styleguide/pyguide.html#2111-definition)

Conditional expressions (sometimes referred to as a ternary operator) are mechanisms that provide a shorter syntax for if statements. For example: `x = 1 if cond else 2`.

#### 2.11.2 Pros[](https://google.github.io/styleguide/pyguide.html#2112-pros)

Shorter and more convenient than an if statement.

#### 2.11.3 Cons[](https://google.github.io/styleguide/pyguide.html#2113-cons)

May be harder to read than an if statement. The condition may be difficult to locate if the expression is long.

#### 2.11.4 Decision[](https://google.github.io/styleguide/pyguide.html#2114-decision)

Okay to use for one-liners. In other cases prefer to use a complete if statement.

### 2.12 Default Argument Values[](https://google.github.io/styleguide/pyguide.html#212-default-argument-values)

Okay in most cases.

#### 2.12.1 Definition[](https://google.github.io/styleguide/pyguide.html#2121-definition)

You can specify values for variables at the end of a function’s parameter list, e.g., `def foo(a, b=0):`. If `foo` is called with only one argument, `b` is set to 0. If it is called with two arguments, `b` has the value of the second argument.

#### 2.12.2 Pros[](https://google.github.io/styleguide/pyguide.html#2122-pros)

Often you have a function that uses lots of default values, but on rare occasions you want to override the defaults. Default argument values provide an easy way to do this, without having to define a lot of functions for the rare exceptions. Also, Python does not support overloaded methods/functions and default arguments are an easy way of “faking” the overloading behavior.

#### 2.12.3 Cons[](https://google.github.io/styleguide/pyguide.html#2123-cons)

Default argument values are evaluated once at module load time. This may cause problems if the argument is a mutable object such as a list or a dictionary. If the function modifies the object (e.g., by appending an item to a list), the default value is modified.

#### 2.12.4 Decision[](https://google.github.io/styleguide/pyguide.html#2124-decision)

Okay to use with the following caveat:

Do not use mutable objects as default values in the function or method definition.

```python
Yes: def foo(a, b=None):
         if b is None:
             b = []
```

```python
Yes: def foo(a, b: Sequence | None = None):
         if b is None:
             b = []
```

```python
No:  def foo(a, b=[]):
         ...
```

```python
No:  def foo(a, b=time.time()):  # The time the module was loaded???
         ...
```

```python
No:  def foo(a, b=FLAGS.my_thing):  # sys.argv has not yet been parsed...
         ...
```

### 3.18 Function length[](https://google.github.io/styleguide/pyguide.html#318-function-length)

Prefer small and focused functions.

We recognize that long functions are sometimes appropriate, so no hard limit is placed on function length. If a function exceeds about 40 lines, think about whether it can be broken up without harming the structure of the program.

Even if your long function works perfectly now, someone modifying it in a few months may add new behavior. This could result in bugs that are hard to find. Keeping your functions short and simple makes it easier for other people to read and modify your code.

You could find long and complicated functions when working with some code. Do not be intimidated by modifying existing code: if working with such a function proves to be difficult, you find that errors are hard to debug, or you want to use a piece of it in several different contexts, consider breaking up the function into smaller and more manageable pieces.
