---
created: 2025-11-29T15:02:44 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/tsguide.html
applyTo: "**/*.ts"
author: 
---

## Language features[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#language-features)

This section delineates which features may or may not be used, and any additional constraints on their use.

Language features which are not discussed in this style guide _may_ be used with no recommendations of their usage.

### Local variable declarations[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#local-variable-declarations)

#### Use const and let[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#use-const-and-let)

Always use `const` or `let` to declare variables. Use `const` by default, unless a variable needs to be reassigned. Never use `var`.

```ts
const foo = otherValue;  // Use if "foo" never changes.
let bar = someValue;     // Use if "bar" is ever assigned into later on.
```

```ts
var foo = someValue;     // Don't use - var scoping is complex and causes bugs.
```

#### One variable per declaration[![](Google%20TypeScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/tsguide.html#one-variable-per-declaration)

Every local variable declaration declares only one variable: declarations such as `let a = 1, b = 2;` are not used.
