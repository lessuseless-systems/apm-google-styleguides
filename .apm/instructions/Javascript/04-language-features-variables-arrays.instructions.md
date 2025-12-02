---
created: 2025-11-29T22:19:14 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/jsguide.html
applyTo: "**/*.js"
author: 
---

## 5 Language features[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#language-features)

JavaScript includes many dubious (and even dangerous) features. This section delineates which features may or may not be used, and any additional constraints on their use.

Language features which are not discussed in this style guide may be used with no recommendations of their usage.

### 5.1 Local variable declarations[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-local-variable-declarations)

#### 5.1.1 Use `const` and `let`[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-use-const-and-let)

Declare all local variables with either `const` or `let`. Use `const` by default, unless a variable needs to be reassigned. The `var` keyword must not be used.

#### 5.1.2 One variable per declaration[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-one-variable-per-declaration)

Every local variable declaration declares only one variable: declarations such as `let a = 1, b = 2;` are not used.

#### 5.1.3 Declared when needed, initialized as soon as possible[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-declared-when-needed)

Local variables are **not** habitually declared at the start of their containing block or block-like construct. Instead, local variables are declared close to the point they are first used (within reason), to minimize their scope, and initialized as soon as possible.

#### 5.1.4 Declare types as needed[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-declare-types-as-needed)

JSDoc type annotations may be added either on the line above the declaration, or else inline before the variable name if no other JSDoc is present.

Example:

```js
const /** !Array<number> */ data = [];

/**
 * Some description.
 * @type {!Array<number>}
 */
const data = [];
```

```js
/** Some description. */
const /** !Array<number> */ data = [];
```

### 5.2 Array literals[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-array-literals)

#### 5.2.1 Use trailing commas[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-arrays-trailing-comma)

Include a trailing comma whenever there is a line break between the final element and the closing bracket.

Example:

```js
const values = [
  'first value',
  'second value',
];
```

#### 5.2.2 Do not use the `Array` constructor[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-arrays-ctor)

The constructor is error-prone if arguments are added or removed. Use a literal instead.

Disallowed:

```js
const a1 = new Array(x1, x2, x3);
const a2 = new Array(x1, x2);
const a3 = new Array(x1);
const a4 = new Array();
```

Instead, write

```js
const a1 = [x1, x2, x3];
const a2 = [x1, x2];
const a3 = [x1];
const a4 = [];
```

#### 5.2.3 Non-numeric properties[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-arrays-non-numeric-properties)

Do not define or use non-numeric properties on an array (other than `length`). Use a `Map` (or `Object`) instead.

#### 5.2.4 Destructuring[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-arrays-destructuring)

Array literals may be used on the left-hand side of an assignment to perform destructuring (such as when unpacking multiple values from a single array or iterable). A final rest element may be included (with no space between the `...` and the variable name). Elements should be omitted if they are unused.

```js
const [a, b, c, ...rest] = generateResults();
let [, b,, d] = someArray;
```

```js
/** @param {!Array<number>=} param1 */
function optionalDestructuring([a = 4, b = 2] = []) { … };
```

```js
function badDestructuring([a, b] = [4, 2]) { … };
```

#### 5.2.5 Spread operator[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-arrays-spread-operator)

Array literals may include the spread operator (`...`) to flatten elements out of one or more other iterables. The spread operator should be used instead of more awkward constructs with `Array.prototype`. There is no space after the `...`.

Example:

```js
[...foo]   // preferred over Array.prototype.slice.call(foo)
[...foo, ...bar]   // preferred over foo.concat(bar)
```
