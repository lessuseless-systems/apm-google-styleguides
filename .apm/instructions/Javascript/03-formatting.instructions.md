---
created: 2025-11-29T22:19:14 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/jsguide.html
applyTo: "**/*.js"
author: 
---

## 4 Formatting[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting)

**Terminology Note**: _block-like construct_ refers to the body of a class, function, method, or brace-delimited block of code. Note that, by [5.2 Array literals](https://google.github.io/styleguide/jsguide.html#features-array-literals) and [5.3 Object literals](https://google.github.io/styleguide/jsguide.html#features-object-literals), any array or object literal may optionally be treated as if it were a block-like construct.

Tip: Use `clang-format`. The JavaScript community has invested effort to make sure clang-format does the right thing on JavaScript files. `clang-format` has integration with several popular editors.

### 4.1 Braces[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-braces)

#### 4.1.1 Braces are used for all control structures[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-braces-all)

Braces are required for all control structures (i.e. `if`, `else`, `for`, `do`, `while`, as well as any others), even if the body contains only a single statement. The first statement of a non-empty block must begin on its own line.

Disallowed:

```js
if (someVeryLongCondition())
  doSomething();

for (let i = 0; i < foo.length; i++) bar(foo[i]);
```

```js
if (shortCondition()) foo();
```

Braces follow the Kernighan and Ritchie style ([Egyptian brackets](https://blog.codinghorror.com/new-programming-jargon/#3)) for _nonempty_ blocks and block-like constructs:

-   No line break before the opening brace.
-   Line break after the opening brace.
-   Line break before the closing brace.
-   Line break after the closing brace _if_ that brace terminates a statement or the body of a function or class statement, or a class method. Specifically, there is _no_ line break after the brace if it is followed by `else`, `catch`, `while`, or a comma, semicolon, or right-parenthesis.

Example:

```js
class InnerClass {
  constructor() {}

  /** @param {number} foo */
  method(foo) {
    if (condition(foo)) {
      try {
        // Note: this might fail.
        something();
      } catch (err) {
        recover();
      }
    }
  }
}
```

An empty block or block-like construct _may_ be closed immediately after it is opened, with no characters, space, or line break in between (i.e. `{}`), **unless** it is a part of a _multi-block statement_ (one that directly contains multiple blocks: `if`/`else` or `try`/`catch`/`finally`).

Example:

```js
function doNothing() {}
```

```js
if (condition) {
  // …
} else if (otherCondition) {} else {
  // …
}

try {
  // …
} catch (e) {}
```

Each time a new block or block-like construct is opened, the indent increases by two spaces. When the block ends, the indent returns to the previous indent level. The indent level applies to both code and comments throughout the block. (See the example in [4.1.2 Nonempty blocks: K&R style](https://google.github.io/styleguide/jsguide.html#formatting-nonempty-blocks)).

#### 4.2.1 Array literals: optionally block-like[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-array-literals)

Any array literal may optionally be formatted as if it were a “block-like construct.” For example, the following are all valid (**not** an exhaustive list):

```js
const a = [
  0,
  1,
  2,
];

const b =
    [0, 1, 2];
```

Other combinations are allowed, particularly when emphasizing semantic groupings between elements, but should not be used only to reduce the vertical size of larger arrays.

#### 4.2.2 Object literals: optionally block-like[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-object-literals)

Any object literal may optionally be formatted as if it were a “block-like construct.” The same examples apply as [4.2.1 Array literals: optionally block-like](https://google.github.io/styleguide/jsguide.html#formatting-array-literals). For example, the following are all valid (**not** an exhaustive list):

```js
const a = {
  a: 0,
  b: 1,
};

const b =
    {a: 0, b: 1};
```

#### 4.2.3 Class literals[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-class-literals)

Class literals (whether declarations or expressions) are indented as blocks. Do not add semicolons after methods, or after the closing brace of a class _declaration_ (statements—such as assignments—that contain class _expressions_ are still terminated with a semicolon). For inheritance, the `extends` keyword is sufficient unless the superclass is templatized. Subclasses of templatized types must explicitly specify the template type in an `@extends` JSDoc annotation, even if it is just passing along the same template name.

Example:

```js
/** @template T */
class Foo {
  /** @param {T} x */
  constructor(x) {
    /** @type {T} */
    this.x = x;
  }
}

/** @extends {Foo<number>} */
class Bar extends Foo {
  constructor() {
    super(42);
  }
}

exports.Baz = class extends Bar {
  /** @return {number} */
  method() {
    return this.x;
  }
};
```

#### 4.2.4 Function expressions[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-function-expressions)

When declaring an anonymous function in the list of arguments for a function call, the body of the function is indented two spaces more than the preceding indentation depth.

Example:

```js
prefix.something.reallyLongFunctionName('whatever', (a1, a2) => {
  // Indent the function body +2 relative to indentation depth
  // of the 'prefix' statement one line above.
  if (a1.equals(a2)) {
    someOtherLongFunctionName(a1);
  } else {
    andNowForSomethingCompletelyDifferent(a2.parrot);
  }
});

some.reallyLongFunctionCall(arg1, arg2, arg3)
    .thatsWrapped()
    .then((result) => {
      // Indent the function body +2 relative to the indentation depth
      // of the '.then()' call.
      if (result) {
        result.use();
      }
    });
```

As with any other block, the contents of a switch block are indented +2.

After a switch label, a newline appears, and the indentation level is increased +2, exactly as if a block were being opened. An explicit block may be used if required by lexical scoping. The following switch label returns to the previous indentation level, as if a block had been closed.

A blank line is optional between a `break` and the following case.

Example:

```js
switch (animal) {
  case Animal.BANDERSNATCH:
    handleBandersnatch();
    break;

  case Animal.JABBERWOCK:
    handleJabberwock();
    break;

  default:
    throw new Error('Unknown animal');
}
```

#### 4.3.1 One statement per line[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-one-statement-perline)

Each statement is followed by a line-break.

#### 4.3.2 Semicolons are required[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-semicolons-are-required)

Every statement must be terminated with a semicolon. Relying on automatic semicolon insertion is forbidden.

### 4.4 Column limit: 80[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-column-limit)

JavaScript code has a column limit of 80 characters. Except as noted below, any line that would exceed this limit must be line-wrapped, as explained in [4.5 Line-wrapping](https://google.github.io/styleguide/jsguide.html#formatting-line-wrapping).

**Exceptions:**

1.  `goog.module`, `goog.require` and `goog.requireType` statements (see [3.3 goog.module statement](https://google.github.io/styleguide/jsguide.html#file-goog-module) and [3.6 goog.require and goog.requireType statements](https://google.github.io/styleguide/jsguide.html#file-goog-require)).
2.  ES module `import` and `export from` statements (see [3.4.1 Imports](https://google.github.io/styleguide/jsguide.html#es-module-imports) and [3.4.2.3 export from](https://google.github.io/styleguide/jsguide.html#es-module-export-from)).
3.  Lines where obeying the column limit is not possible or would hinder discoverability. Examples include:
    -   A long URL which should be clickable in source.
    -   A shell command intended to be copied-and-pasted.
    -   A long string literal which may need to be copied or searched for wholly (e.g., a long file path).

### 4.5 Line-wrapping[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-line-wrapping)

**Terminology Note**: _Line wrapping_ is breaking a chunk of code into multiple lines to obey column limit, where the chunk could otherwise legally fit in a single line.

There is no comprehensive, deterministic formula showing _exactly_ how to line-wrap in every situation. Very often there are several valid ways to line-wrap the same piece of code.

Note: While the typical reason for line-wrapping is to avoid overflowing the column limit, even code that would in fact fit within the column limit may be line-wrapped at the author's discretion.

Tip: Extracting a method or local variable may solve the problem without the need to line-wrap.

#### 4.5.1 Where to break[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-where-to-break)

The prime directive of line-wrapping is: prefer to break at a **higher syntactic level**.

Preferred:

```js
currentEstimate =
    calc(currentEstimate + x * currentEstimate) /
        2.0;
```

```js
currentEstimate = calc(currentEstimate + x *
    currentEstimate) / 2.0;
```

Operators are wrapped as follows:

1.  When a line is broken at an operator the break comes after the symbol. (Note that this is not the same practice used in Google style for Java.)
    1.  This does not apply to the dot (`.`), which is not actually an operator.
2.  A method or constructor name stays attached to the open parenthesis (`(`) that follows it.
3.  A comma (`,`) stays attached to the token that precedes it.
4.  A line break is never added between a return and the return value as this would change the meaning of the code.
5.  JSDoc annotations with type names break after {. This is necessary as annotations with optional types (@const, @private, @param, etc) do not scan the next line.

> Note: The primary goal for line wrapping is to have clear code, not necessarily code that fits in the smallest number of lines.

#### 4.5.2 Indent continuation lines at least +4 spaces[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-indent)

When line-wrapping, each line after the first (each _continuation line_) is indented at least +4 from the original line, unless it falls under the rules of block indentation.

When there are multiple continuation lines, indentation may be varied beyond +4 as appropriate. In general, continuation lines at a deeper syntactic level are indented by larger multiples of 4, and two lines use the same indentation level if and only if they begin with syntactically parallel elements.

[4.6.3 Horizontal alignment: discouraged](https://google.github.io/styleguide/jsguide.html#formatting-horizontal-alignment) addresses the discouraged practice of using a variable number of spaces to align certain tokens with previous lines.

### 4.6 Whitespace[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-whitespace)

#### 4.6.1 Vertical whitespace[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-vertical-whitespace)

A single blank line appears:

1.  Between consecutive methods in a class or object literal
    1.  Exception: A blank line between two consecutive properties definitions in an object literal (with no other code between them) is optional. Such blank lines are used as needed to create _logical groupings_ of fields.
2.  Within method bodies, sparingly to create _logical groupings_ of statements. Blank lines at the start or end of a function body are not allowed.
3.  _Optionally_ before the first or after the last method in a class or object literal (neither encouraged nor discouraged).
4.  As required by other sections of this document (e.g. [3.6 goog.require and goog.requireType statements](https://google.github.io/styleguide/jsguide.html#file-goog-require)).

_Multiple_ consecutive blank lines are permitted, but never required (nor encouraged).

#### 4.6.2 Horizontal whitespace[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-horizontal-whitespace)

Use of horizontal whitespace depends on location, and falls into three broad categories: _leading_ (at the start of a line), _trailing_ (at the end of a line), and _internal_. Leading whitespace (i.e., indentation) is addressed elsewhere. Trailing whitespace is forbidden.

Beyond where required by the language or other style rules, and apart from literals, comments, and JSDoc, a single internal ASCII space also appears in the following places **only**.

1.  Separating any reserved word (such as `if`, `for`, or `catch`) except for `function` and `super`, from an open parenthesis (`(`) that follows it on that line.
2.  Separating any reserved word (such as `else` or `catch`) from a closing curly brace (`}`) that precedes it on that line.
3.  Before any open curly brace (`{`), with two exceptions:
    1.  Before an object literal that is the first argument of a function or the first element in an array literal (e.g. `foo({a: [{c: d}]})`).
    2.  In a template expansion, as it is forbidden by the language (e.g. valid: `` `ab${1 + 2}cd` ``, invalid: `` `xy$ {3}z` ``).
4.  On both sides of any binary or ternary operator.
5.  After a comma (`,`) or semicolon (`;`). Note that spaces are _never_ allowed before these characters.
6.  After the colon (`:`) in an object literal.
7.  On both sides of the double slash (`//`) that begins an end-of-line comment. Here, multiple spaces are allowed, but not required.
8.  After an open-block comment character and on both sides of close characters (e.g. for short-form type declarations, casts, and parameter name comments: `this.foo = /** @type {number} */ (bar)`; or `function(/** string */ foo) {`; or `baz(/* buzz= */ true)`).

#### 4.6.3 Horizontal alignment: discouraged[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-horizontal-alignment)

**Terminology Note**: _Horizontal alignment_ is the practice of adding a variable number of additional spaces in your code with the goal of making certain tokens appear directly below certain other tokens on previous lines.

This practice is permitted, but it is **generally discouraged** by Google Style. It is not even required to _maintain_ horizontal alignment in places where it was already used.

Here is an example without alignment, followed by one with alignment. Both are allowed, but the latter is discouraged:

```js
{
  tiny: 42, // this is great
  longer: 435, // this too
};

{
  tiny:   42,  // permitted, but future edits
  longer: 435, // may leave it unaligned
};
```

#### 4.6.4 Function arguments[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#formatting-function-arguments)

Prefer to put all function arguments on the same line as the function name. If doing so would exceed the 80-column limit, the arguments must be line-wrapped in a readable way. To save space, you may wrap as close to 80 as possible, or put each argument on its own line to enhance readability. Indentation should be four spaces. Aligning to the parenthesis is allowed, but discouraged. Below are the most common patterns for argument wrapping:

```js
// Arguments start on a new line, indented four spaces. Preferred when the
// arguments don't fit on the same line with the function name (or the keyword
// "function") but fit entirely on the second line. Works with very long
// function names, survives renaming without reindenting, low on space.
doSomething(
    descriptiveArgumentOne, descriptiveArgumentTwo, descriptiveArgumentThree) {
  // …
}

// If the argument list is longer, wrap at 80. Uses less vertical space,
// but violates the rectangle rule and is thus not recommended.
doSomething(veryDescriptiveArgumentNumberOne, veryDescriptiveArgumentTwo,
    tableModelEventHandlerProxy, artichokeDescriptorAdapterIterator) {
  // …
}

// Four-space, one argument per line.  Works with long function names,
// survives renaming, and emphasizes each argument.
doSomething(
    veryDescriptiveArgumentNumberOne,
    veryDescriptiveArgumentTwo,
    tableModelEventHandlerProxy,
    artichokeDescriptorAdapterIterator) {
  // …
}
```

Optional grouping parentheses are omitted only when the author and reviewer agree that there is no reasonable chance that the code will be misinterpreted without them, nor would they have made the code easier to read. It is _not_ reasonable to assume that every reader has the entire operator precedence table memorized.

Do not use unnecessary parentheses around the entire expression following `delete`, `typeof`, `void`, `return`, `throw`, `case`, `in`, `of`, or `yield`.

Parentheses are required for type casts: `/** @type {!Foo} */ (foo)`.

This section addresses _implementation comments_. JSDoc is addressed separately in [7 JSDoc](https://google.github.io/styleguide/jsguide.html#jsdoc).

Block comments are indented at the same level as the surrounding code. They may be in `/* … */` or `//`\-style. For multi-line `/* … */` comments, subsequent lines must start with `*` aligned with the `*` on the previous line, to make comments obvious with no extra context.

```js
/*
 * This is
 * okay.
 */

// And so
// is this.

/* This is fine, too. */
```

Do not use JSDoc (`/** … */`) for implementation comments.

“Parameter name” comments should be used whenever the value and method name do not sufficiently convey the meaning, and refactoring the method to be clearer is infeasible . Their preferred format is before the value with \=:

```js
someFunction(obviousParam, /* shouldRender= */ true, /* name= */ 'hello');
```

```js
someFunction(obviousParam, true /* shouldRender */, 'hello' /* name */);
```
