---
created: 2025-11-29T15:02:44 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/tsguide.html
applyTo: "**/*.ts"
author: 
---

### Array literals[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#array-literals)

#### Do not use the `Array` constructor[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#array-constructor)

_Do not_ use the `Array()` constructor, with or without `new`. It has confusing and contradictory usage:

```ts
const a = new Array(2); // [undefined, undefined]
const b = new Array(2, 3); // [2, 3];
```

```ts
const a = [2];
const b = [2, 3];

// Equivalent to Array(2):
const c = [];
c.length = 2;

// [0, 0, 0, 0, 0]
Array.from<number>({length: 5}).fill(0);
```

Do not define or use non-numeric properties on an array (other than `length`). Use a `Map` (or `Object`) instead.

#### Using spread syntax[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#array-spread-syntax)

Using spread syntax `[...foo];` is a convenient shorthand for shallow-copying or concatenating iterables.

```ts
const foo = [
  1,
];

const foo2 = [
  ...foo,
  6,
  7,
];

const foo3 = [
  5,
  ...foo,
];

foo2[1] === 6;
foo3[1] === 1;
```

```ts
const foo = [7];
const bar = [5, ...(shouldUseFoo && foo)]; // might be undefined

// Creates {0: 'a', 1: 'b', 2: 'c'} but has no length
const fooStrings = ['a', 'b', 'c'];
const ids = {...fooStrings};
```

#### Array destructuring[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#array-destructuring)

Array literals may be used on the left-hand side of an assignment to perform destructuring (such as when unpacking multiple values from a single array or iterable). A final rest element may be included (with no space between the `...` and the variable name). Elements should be omitted if they are unused.

```ts
const [a, b, c, ...rest] = generateResults();
let [, b,, d] = someArray;
```

```ts
function destructured([a = 4, b = 2] = []) { … }
```

```ts
function badDestructuring([a, b] = [4, 2]) { … }
```
