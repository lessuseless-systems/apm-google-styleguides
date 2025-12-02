---
created: 2025-11-29T22:10:15 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/pyguide.html
applyTo: "**/*.py"
author: 
---

### 2.7 Comprehensions & Generator Expressions[](https://google.github.io/styleguide/pyguide.html#27-comprehensions--generator-expressions)

Okay to use for simple cases.

#### 2.7.1 Definition[](https://google.github.io/styleguide/pyguide.html#271-definition)

List, Dict, and Set comprehensions as well as generator expressions provide a concise and efficient way to create container types and iterators without resorting to the use of traditional loops, `map()`, `filter()`, or `lambda`.

#### 2.7.2 Pros[](https://google.github.io/styleguide/pyguide.html#272-pros)

Simple comprehensions can be clearer and simpler than other dict, list, or set creation techniques. Generator expressions can be very efficient, since they avoid the creation of a list entirely.

#### 2.7.3 Cons[](https://google.github.io/styleguide/pyguide.html#273-cons)

Complicated comprehensions or generator expressions can be hard to read.

#### 2.7.4 Decision[](https://google.github.io/styleguide/pyguide.html#274-decision)

Comprehensions are allowed, however multiple `for` clauses or filter expressions are not permitted. Optimize for readability, not conciseness.

```java
Yes:
  result = [mapping_expr for value in iterable if filter_expr]

  result = [
      is_valid(metric={'key': value})
      for value in interesting_iterable
      if a_longer_filter_expression(value)
  ]

  descriptive_name = [
      transform({'key': key, 'value': value}, color='black')
      for key, value in generate_iterable(some_input)
      if complicated_condition_is_met(key, value)
  ]

  result = []
  for x in range(10):
    for y in range(5):
      if x * y > 10:
        result.append((x, y))

  return {
      x: complicated_transform(x)
      for x in long_generator_function(parameter)
      if x is not None
  }

  return (x**2 for x in range(10))

  unique_names = {user.name for user in users if user is not None}
```

```sql
No:
  result = [(x, y) for x in range(10) for y in range(5) if x * y > 10]

  return (
      (x, y, z)
      for x in range(5)
      for y in range(5)
      if x != y
      for z in range(5)
      if y != z
  )
```

### 2.8 Default Iterators and Operators[](https://google.github.io/styleguide/pyguide.html#28-default-iterators-and-operators)

Use default iterators and operators for types that support them, like lists, dictionaries, and files.

#### 2.8.1 Definition[](https://google.github.io/styleguide/pyguide.html#281-definition)

Container types, like dictionaries and lists, define default iterators and membership test operators (“in” and “not in”).

#### 2.8.2 Pros[](https://google.github.io/styleguide/pyguide.html#282-pros)

The default iterators and operators are simple and efficient. They express the operation directly, without extra method calls. A function that uses default operators is generic. It can be used with any type that supports the operation.

#### 2.8.3 Cons[](https://google.github.io/styleguide/pyguide.html#283-cons)

You can’t tell the type of objects by reading the method names (unless the variable has type annotations). This is also an advantage.

#### 2.8.4 Decision[](https://google.github.io/styleguide/pyguide.html#284-decision)

Use default iterators and operators for types that support them, like lists, dictionaries, and files. The built-in types define iterator methods, too. Prefer these methods to methods that return lists, except that you should not mutate a container while iterating over it.

```yaml
Yes:  for key in adict: ...
      if obj in alist: ...
      for line in afile: ...
      for k, v in adict.items(): ...
```

```css
No:   for key in adict.keys(): ...
      for line in afile.readlines(): ...
```

### 2.9 Generators[](https://google.github.io/styleguide/pyguide.html#29-generators)

Use generators as needed.

#### 2.9.1 Definition[](https://google.github.io/styleguide/pyguide.html#291-definition)

A generator function returns an iterator that yields a value each time it executes a yield statement. After it yields a value, the runtime state of the generator function is suspended until the next value is needed.

#### 2.9.2 Pros[](https://google.github.io/styleguide/pyguide.html#292-pros)

Simpler code, because the state of local variables and control flow are preserved for each call. A generator uses less memory than a function that creates an entire list of values at once.

#### 2.9.3 Cons[](https://google.github.io/styleguide/pyguide.html#293-cons)

Local variables in the generator will not be garbage collected until the generator is either consumed to exhaustion or itself garbage collected.

#### 2.9.4 Decision[](https://google.github.io/styleguide/pyguide.html#294-decision)

Fine. Use “Yields:” rather than “Returns:” in the docstring for generator functions.

If the generator manages an expensive resource, make sure to force the clean up.

A good way to do the clean up is by wrapping the generator with a context manager [PEP-0533](https://peps.python.org/pep-0533/).
