---
created: 2025-11-29T15:02:44 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/tsguide.html
applyTo: "**/*.ts"
author: 
---

## Naming[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#naming)

### Identifiers[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#identifiers)

Identifiers _must_ use only ASCII letters, digits, underscores (for constants and structured test method names), and (rarely) the '$' sign.

#### Naming style[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#naming-style)

TypeScript expresses information in types, so names _should not_ be decorated with information that is included in the type. (See also [Testing Blog](https://testing.googleblog.com/2017/10/code-health-identifiernamingpostforworl.html) for more about what not to include.)

Some concrete examples of this rule:

-   Do not use trailing or leading underscores for private properties or methods.
-   Do not use the `opt_` prefix for optional parameters.
    -   For accessors, see [accessor rules](https://google.github.io/styleguide/tsguide.html#getters-and-setters-accessors) below.
-   Do not mark interfaces specially (~`IMyInterface`~ or ~`MyFooInterface`~) unless it's idiomatic in its environment. When introducing an interface for a class, give it a name that expresses why the interface exists in the first place (e.g. `class TodoItem` and `interface TodoItemStorage` if the interface expresses the format used for storage/serialization in JSON).
-   Suffixing `Observable`s with `$` is a common external convention and can help resolve confusion regarding observable values vs concrete values. Judgement on whether this is a useful convention is left up to individual teams, but _should_ be consistent within projects.

#### Descriptive names[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#descriptive-names)

Names _must_ be descriptive and clear to a new reader. Do not use abbreviations that are ambiguous or unfamiliar to readers outside your project, and do not abbreviate by deleting letters within a word.

-   **Exception:** Variables that are in scope for 10 lines or fewer, including arguments that are _not_ part of an exported API, _may_ use short (e.g. single letter) variable names.

```ts
// Good identifiers:
errorCount          // No abbreviation.
dnsConnectionIndex  // Most people know what "DNS" stands for.
referrerUrl         // Ditto for "URL".
customerId          // "Id" is both ubiquitous and unlikely to be misunderstood.
```

#### Camel case[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#camel-case)

Treat abbreviations like acronyms in names as whole words, i.e. use `loadHttpUrl`, not ~`loadHTTPURL`~, unless required by a platform name (e.g. `XMLHttpRequest`).

#### Dollar sign[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#identifiers-dollar-sign)

Identifiers _should not_ generally use `$`, except when required by naming conventions for third party frameworks. [See above](https://google.github.io/styleguide/tsguide.html#naming-style) for more on using `$` with `Observable` values.

### Rules by identifier type[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#naming-rules-by-identifier-type)

Most identifier names should follow the casing in the table below, based on the identifier's type.

|     Style      |                                                        Category                                                        |
|----------------|------------------------------------------------------------------------------------------------------------------------|
| `UpperCamelCase` | class / interface / type / enum / decorator / type parameters / component functions in TSX / JSXElement type parameter |
| `lowerCamelCase` |                           variable / parameter / function / method / property / module alias                           |
| `CONSTANT_CASE`  |                          global constant values, including enum values. See Constants below.                           |
|     `#ident`     |                                          private identifiers are never used.                                           |

#### Type parameters[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#identifiers-type-parameters)

Type parameters, like in `Array<T>`, _may_ use a single upper case character (`T`) or `UpperCamelCase`.

#### Test names[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#identifiers-test-names)

Test method names inxUnit-style test frameworks _may_ be structured with `_` separators, e.g. `testX_whenY_doesZ()`.

#### `_` prefix/suffix[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#identifiers-underscore-prefix-suffix)

Identifiers must not use `_` as a prefix or suffix.

This also means that `_` _must not_ be used as an identifier by itself (e.g. to indicate a parameter is unused).

> Tip: If you only need some of the elements from an array (or TypeScript tuple), you can insert extra commas in a destructuring statement to ignore in-between elements:
> 
> ```ts
> const [a, , b] = [1, 5, 10];  // a <- 1, b <- 10
> ```

#### Imports[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#identifiers-imports)

Module namespace imports are `lowerCamelCase` while files are `snake_case`, which means that imports correctly will not match in casing style, such as

```ts
import * as fooBar from './foo_bar';
```

-   [jquery](https://jquery.com/), using the `$` prefix
-   [threejs](https://threejs.org/), using the `THREE` prefix

#### Constants[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#identifiers-constants)

**Immutable**: `CONSTANT_CASE` indicates that a value is _intended_ to not be changed, and _may_ be used for values that can technically be modified (i.e. values that are not deeply frozen) to indicate to users that they must not be modified.

```ts
const UNIT_SUFFIXES = {
  'milliseconds': 'ms',
  'seconds': 's',
};
// Even though per the rules of JavaScript UNIT_SUFFIXES is
// mutable, the uppercase shows users to not modify it.
```

```ts
class Foo {
  private static readonly MY_SPECIAL_NUMBER = 5;

  bar() {
    return 2 * Foo.MY_SPECIAL_NUMBER;
  }
}
```

If a value is an arrow function that implements an interface, then it _may_ be declared `lowerCamelCase`.

#### Aliases[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#aliases)

When creating a local-scope alias of an existing symbol, use the format of the existing identifier. The local alias _must_ match the existing naming and format of the source. For variables use `const` for your local aliases, and for class fields use the `readonly` attribute.

> Note: If you're creating an alias just to expose it to a template in your framework of choice, remember to also apply the proper [access modifiers](https://google.github.io/styleguide/tsguide.html#properties-used-outside-of-class-lexical-scope).

```ts
const {BrewStateEnum} = SomeType;
const CAPACITY = 5;

class Teapot {
  readonly BrewStateEnum = BrewStateEnum;
  readonly CAPACITY = CAPACITY;
}
```
