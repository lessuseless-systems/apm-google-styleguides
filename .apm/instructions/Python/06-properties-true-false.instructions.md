---
created: 2025-11-29T22:10:15 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/pyguide.html
applyTo: "**/*.py"
author: 
---

### 2.13 Properties[](https://google.github.io/styleguide/pyguide.html#213-properties)

Properties may be used to control getting or setting attributes that require trivial calculations or logic. Property implementations must match the expectations of regular attribute access: they should be cheap, straightforward, and unsurprising.

#### 2.13.1 Definition[](https://google.github.io/styleguide/pyguide.html#2131-definition)

A way to wrap method calls for getting and setting attributes as standard attribute access.

#### 2.13.2 Pros[](https://google.github.io/styleguide/pyguide.html#2132-pros)

-   Allows for an access control interface for an attribute instead of a simple field access.
-   Allows for trivial calculations of an attribute.
-   Allows a class to present an interface that looks like a set of attributes, when it is actually a set of methods.

#### 2.13.3 Cons[](https://google.github.io/styleguide/pyguide.html#2133-cons)

-   Hides side-effects, which can be confusing.
-   Can be expensive, which can be confusing.

#### 2.13.4 Decision[](https://google.github.io/styleguide/pyguide.html#2134-decision)

Properties are allowed, but must be used carefully.

-   Properties should be used for getting and setting attributes that require trivial calculations or logic.
-   Properties should not be used for computationally expensive operations.
-   Properties should not be used for operations that have side effects.
-   Properties should not be used for operations that might fail.
-   Properties should not be used for operations that are not idempotent.

If a property implementation does not satisfy these criteria, use a method instead.

### 2.14 True/False Evaluations[](https://google.github.io/styleguide/pyguide.html#214-truefalse-evaluations)

Use the “implicit” false if at all possible.

#### 2.14.1 Definition[](https://google.github.io/styleguide/pyguide.html#2141-definition)

Python evaluates certain values as `False` in a boolean context. A quick “rule of thumb” is that all “empty” values are considered false, so `0`, `None`, `[]`, `{}`, `''` all evaluate as false in a boolean context.

#### 2.14.2 Pros[](https://google.github.io/styleguide/pyguide.html#2142-pros)

Simpler and easier to read.

#### 2.14.3 Cons[](https://google.github.io/styleguide/pyguide.html#2143-cons)

May be confusing for C/C++ developers.

#### 2.14.4 Decision[](https://google.github.io/styleguide/pyguide.html#2144-decision)

Use the “implicit” false if at all possible, e.g., `if foo:` rather than `if foo != []:`. There are a few caveats that you should keep in mind though:

-   Never use `==` or `!=` to compare singletons like `None`. Use `is` or `is not`.
    
-   Beware of writing `if x:` when you really mean `if x is not None:`—e.g., when testing whether a variable or argument that defaults to `None` was set to some other value. The other value might be a value that’s false in a boolean context!
    
-   Never compare a boolean variable to `False` using `==`. Use `if not x:` instead. If you need to distinguish `False` from `None` then chain the expressions, such as `if not x and x is not None:`.
    
-   For sequences (strings, lists, tuples), use the fact that empty sequences are false, so `if seq:` and `if not seq:` are preferable to `if len(seq):` and `if not len(seq):`.
    
-   When handling integers, implicit false may involve more risk than benefit (i.e., accidentally handling `None` as 0). You may compare a value which is known to be an integer (and is not the result of `len()`) against the integer 0.
    

```python
Yes: if not users:
         print('no users')

     if foo == 0:
         self.handle_zero()

     if i % 10 == 0:
         self.handle_multiple_of_ten()

     def f(x=None):
         if x is None:
             x = []
```

```python
No:  if len(users) == 0:
         print('no users')

     if foo is not None and not foo:
         self.handle_zero()

     if not i % 10:
         self.handle_multiple_of_ten()

     def f(x=None):
         x = x or []
```
