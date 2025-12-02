---
created: 2025-11-29T22:19:14 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/jsguide.html
applyTo: "**/*.js"
author: 
---

## 9 Appendices[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices)

### 9.1 JSDoc tag reference[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-jsdoc-tag-reference)

JSDoc serves multiple purposes in JavaScript. In addition to being used to generate documentation it is also used to control tooling. The best known are the Closure Compiler type annotations.

#### 9.1.1 Type annotations and other Closure Compiler annotations[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-type-annotations)

Documentation for JSDoc used by the Closure Compiler is described in [Annotating JavaScript for the Closure Compiler](https://github.com/google/closure-compiler/wiki/Annotating-JavaScript-for-the-Closure-Compiler) and [Types in the Closure Type System](https://github.com/google/closure-compiler/wiki/Types-in-the-Closure-Type-System).

#### 9.1.2 Documentation annotations[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-documentation-annotations)

In addition to the JSDoc described in [Annotating JavaScript for the Closure Compiler](https://github.com/google/closure-compiler/wiki/Annotating-JavaScript-for-the-Closure-Compiler) the following tags are common and well supported by various documentation generation tools (such as [JsDossier](https://github.com/jleyba/js-dossier)) for purely documentation purposes.

##### 9.1.2.1 `@author` or `@owner` - _Not recommended._

**Not recommended.**

Syntax: `@author username@google.com (First Last)`

```js
/**
 * @fileoverview Utilities for handling textareas.
 * @author kuth@google.com (Uthur Pendragon)
 */
```

##### 9.1.2.2 `@bug`

Syntax: `@bug bugnumber`

```js
/** @bug 1234567 */
function testSomething() {
  // …
}

/**
 * @bug 1234568
 * @bug 1234569
 */
function testTwoBugs() {
  // …
}
```

Multiple bugs should each have their own `@bug` line, to make searching for regression tests as easy as possible.

##### 9.1.2.3 `@code` - _Deprecated. Do not use._

**Deprecated. Do not use. Use Markdown backticks instead.**

Syntax: `{@code ...}`

Historically, `` `BatchItem` `` was written as `{@code BatchItem}`.

```js
/** Processes pending `BatchItem` instances. */
function processBatchItems() {}
```

##### 9.1.2.4 `@desc`

Syntax: `@desc Message description`

```js
/** @desc Notifying a user that their account has been created. */
exports.MSG_ACCOUNT_CREATED = goog.getMsg(
    'Your account has been successfully created.');
```

##### 9.1.2.5 `@link`

Syntax: `{@link ...}`

This tag is used to generate cross-reference links within generated documentation.

```js
/** Processes pending {@link BatchItem} instances. */
function processBatchItems() {}
```

```js
/**
 * This class implements a useful subset of the
 * [native Event interface](https://dom.spec.whatwg.org/#event).
 */
class ApplicationEvent {}
```

##### 9.1.2.6 `@see`

Syntax: `@see Link`

```js
/**
 * Adds a single item, recklessly.
 * @see #addSafely
 * @see goog.Collect
 * @see goog.RecklessAdder#add
 */
```

##### 9.1.2.7 `@supported`

Syntax: `@supported Description`

```js
/**
 * @fileoverview Event Manager
 * Provides an abstracted interface to the browsers' event systems.
 * @supported IE10+, Chrome, Safari
 */
```

You may also see other types of JSDoc annotations in third-party code. These annotations appear in the [JSDoc Toolkit Tag Reference](http://code.google.com/p/jsdoc-toolkit/wiki/TagReference) but are not considered part of valid Google style.

#### 9.1.3 Framework specific annotations[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-framework-specific-annotations)

The following annotations are specific to a particular framework.

##### 9.1.3.1 `@ngInject` for Angular 1

##### 9.1.3.2 `@polymerBehavior` for Polymer

[https://github.com/google/closure-compiler/wiki/Polymer-Pass](https://github.com/google/closure-compiler/wiki/Polymer-Pass)

#### 9.1.4 Notes about standard Closure Compiler annotations[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-notes-about-standard-closure-compiler-annotations)

The following tags used to be standard but are now deprecated.

##### 9.1.4.1 `@expose` - _Deprecated. Do not use._

**Deprecated. Do not use. Use `@export` and/or `@nocollapse` instead.**

##### 9.1.4.2 `@inheritDoc` - _Deprecated. Do not use._

**Deprecated. Do not use. Use `@override` instead.**

### 9.2 Commonly misunderstood style rules[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-commonly-misunderstood-style-rules)

Here is a collection of lesser-known or commonly misunderstood facts about Google Style for JavaScript. (The following are true statements; this is not a list of myths.)

-   Neither a copyright statement nor `@author` credit is required in a source file. (Neither is explicitly recommended, either.)
-   There is no hard and fast rule governing how to order the members of a class ([5.4 Classes](https://google.github.io/styleguide/jsguide.html#features-classes)).
-   Empty blocks can usually be represented concisely as `{}`, as detailed in ([4.1.3 Empty blocks: may be concise](https://google.github.io/styleguide/jsguide.html#formatting-empty-blocks)).
-   The prime directive of line-wrapping is: prefer to break at a higher syntactic level ([4.5.1 Where to break](https://google.github.io/styleguide/jsguide.html#formatting-where-to-break)).
-   Non-ASCII characters are allowed in string literals, comments and JSDoc, and in fact are recommended when they make the code easier to read than the equivalent Unicode escape would ([2.3.3 Non-ASCII characters](https://google.github.io/styleguide/jsguide.html#non-ascii-characters)).

### 9.3 Style tools[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-tools)

The following tools exist to support various aspects of Google Style.

#### 9.3.1 Closure Compiler[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-tools-closure-compiler)

This program performs type checking and other checks, optimizations and other transformations (such as lowering code to ECMAScript 5).

#### 9.3.2 `clang-format`[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-clang-format)

This program reformats JavaScript source code into Google Style, and also follows a number of non-required but frequently readability-enhancing formatting practices. The output produced by `clang-format` is compliant with the style guide.

`clang-format` is not required. Authors are allowed to change its output, and reviewers are allowed to ask for such changes; disputes are worked out in the usual way. However, subtrees may choose to opt in to such enforcement locally.

#### 9.3.3 Closure compiler linter[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-closure-compiler-linter)

This program checks for a variety of missteps and anti-patterns.

#### 9.3.4 Conformance framework[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-conformance-framework)

The JS Conformance Framework is a tool that is part of the Closure Compiler that provides developers a simple means to specify a set of additional checks to be run against their code base above the standard checks. Conformance checks can, for example, forbid access to a certain property, or calls to a certain function, or missing type information (unknowns).

These rules are commonly used to enforce critical restrictions (such as defining globals, which could break the codebase) and security patterns (such as using `eval` or assigning to `innerHTML`), or more loosely to improve code quality.

For additional information see the official documentation for the [JS Conformance Framework](https://github.com/google/closure-compiler/wiki/JS-Conformance-Framework).

### 9.4 Exceptions for legacy platforms[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-legacy-exceptions)

#### 9.4.1 Overview[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-legacy-exceptions-overview)

This section describes exceptions and additional rules to be followed when modern ECMAScript syntax is not available to the code authors. Exceptions to the recommended style are required when modern ECMAScript syntax is not possible and are outlined here:

-   Use of `var` declarations is allowed
-   Use of `arguments` is allowed
-   Optional parameters without default values are allowed

#### 9.4.2 Use `var`[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-legacy-exceptions-var)

##### 9.4.2.1 `var` declarations are NOT block-scoped

`var` declarations are scoped to the beginning of the nearest enclosing function, script or module, which can cause unexpected behavior, especially with function closures that reference `var` declarations inside of loops. The following code gives an example:

```js
for (var i = 0; i < 3; ++i) {
  var iteration = i;
  setTimeout(function() { console.log(iteration); }, i*1000);
}

// logs 2, 2, 2 -- NOT 0, 1, 2
// because `iteration` is function-scoped, not local to the loop.
```

Even though `var` declarations are scoped to the beginning of the enclosing function, `var` declarations should be as close as possible to their first use, for readability purposes. However, do not put a `var` declaration inside a block if that variable is referenced outside the block. For example:

```js
function sillyFunction() {
  var count = 0;
  for (var x in y) {
    // "count" could be declared here, but don't do that.
    count++;
  }
  console.log(count + ' items in y');
}
```

For global declarations where the `const` keyword would be used, if it were available, annotate the `var` declaration with `@const` instead (this is optional for local variables).

#### 9.4.3 Do not use block scoped functions declarations[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-legacy-exceptions-function)

Do **not** do this:

```js
if (x) {
  function foo() {}
}
```

To get consistent behavior, instead use a `var` initialized with a function expression to define a function within a block:

```js
if (x) {
  var foo = function() {};
}
```

#### 9.4.4 Dependency management with `goog.provide`/`goog.require`[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#appendices-legacy-exceptions-goog-provide)

##### 9.4.4.1 Summary

**WARNING: `goog.provide` dependency management is deprecated.** All new files, even in projects using `goog.provide` for older files, should use [`goog.module`](https://google.github.io/styleguide/jsguide.html#source-file-structure). The following rules are for pre-existing `goog.provide` files only.

-   Place all `goog.provide`s first, `goog.require`s second. Separate provides from requires with an empty line.
-   Sort the entries alphabetically (uppercase first).
-   Don't wrap `goog.provide` and `goog.require` statements. Exceed 80 columns if necessary.
-   Only provide top-level symbols.

##### 9.4.4.2 `goog.provide`

`goog.provide` statements should be grouped together and placed first. All `goog.require` statements should follow. The two lists should be separated with an empty line.

Similar to import statements in other languages, `goog.provide` and `goog.require` statements should be written in a single line, even if they exceed the 80 column line length limit.

The lines should be sorted alphabetically, with uppercase letters coming first:

```js
goog.provide('namespace.MyClass');
goog.provide('namespace.helperFoo');

goog.require('an.extremelyLongNamespace.thatSomeoneThought.wouldBeNice.andNowItIsLonger.Than80Columns');
goog.require('goog.dom');
goog.require('goog.dom.TagName');
goog.require('goog.dom.classes');
goog.require('goog.dominoes');
```

All members defined on a class should be in the same file. So only top-level classes should be provided.

Do this:

```js
goog.provide('namespace.MyClass');
```

Disallowed:

```js
goog.provide('namespace.MyClass');
goog.provide('namespace.MyClass.CONSTANT');
goog.provide('namespace.MyClass.Enum');
goog.provide('namespace.MyClass.InnerClass');
goog.provide('namespace.MyClass.TypeDef');
goog.provide('namespace.MyClass.staticMethod');
```

Members on namespaces may be provided:

```js
goog.provide('foo.bar');
goog.provide('foo.bar.CONSTANT');
goog.provide('foo.bar.method');
```

##### 9.4.4.3 Aliasing with `goog.scope`

**WARNING: `goog.scope` is deprecated.** New files should not use `goog.scope` even in projects with existing `goog.scope` usage.

`goog.scope` may be used to shorten references to namespaced symbols in code using `goog.provide`/`goog.require` dependency management.

Only one `goog.scope` invocation may be added per file. Always place it in the global scope.

The opening `goog.scope(function() {` invocation must be preceded by exactly one blank line and follow any `goog.provide` statements, `goog.require` statements, or top-level comments. The invocation must be closed on the last line in the file. Append `// goog.scope` to the closing statement of the scope. Separate the comment from the semicolon by two spaces.

Similar to C++ namespaces, do not indent under `goog.scope` declarations. Instead, continue from the 0 column.

Only make aliases for names that will not be re-assigned to another object (e.g., most constructors, enums, and namespaces). Do not do this (see below for how to alias a constructor):

```js
goog.scope(function() {
var Button = goog.ui.Button;

Button = function() { ... };
...
```

Aliases must be the same name as the last component of the namespaced symbol.

```js
goog.provide('my.module.SomeType');

goog.require('goog.dom');
goog.require('goog.ui.Button');

goog.scope(function() {
var Button = goog.ui.Button;
var dom = goog.dom;

// Alias new types after the constructor declaration.
my.module.SomeType = function() { ... };
var SomeType = my.module.SomeType;

// Declare methods on the prototype as usual:
SomeType.prototype.findButton = function() {
  // Button as aliased above.
  this.button = new Button(dom.getElement('my-button'));
};
...
});  // goog.scope
```

##### 9.4.4.4 `goog.forwardDeclare`

Prefer to use `goog.requireType` instead of `goog.forwardDeclare` to break circular dependencies between files in the same library. Unlike `goog.require`, a `goog.requireType` statement is allowed to import a namespace before it is defined.

`goog.forwardDeclare` statements must follow the same style rules as `goog.require` and `goog.requireType`. The entire block of `goog.forwardDeclare`, `goog.require` and `goog.requireType` statements is sorted alphabetically.

`goog.forwardDeclare` is used in legacy code to break circular references spanning _across library boundaries_. This pattern however is poorly supported by build tools and should not be used. Code should be organized to avoid circular dependencies across libraries (by splitting/merging libraries).

##### 9.4.4.4 `goog.module.get(name)`

If a `goog.provide` file depends on a `goog.module` file, the `goog.provide` file can not normally refer to the module's exports via a global name. Instead, in addition to `goog.require()`ing the module, the `goog.provide` file must fetch the module's export object by calling `goog.module.get('module.name')`.

Note: Only calling `goog.module.get('module.name')` does not create a build-time dependency of your code on the module. The `goog.require` is needed for the build dependency.

##### 9.4.4.5 `goog.module.declareLegacyNamespace()`

**WARNING: `goog.module.declareLegacyNamespace` is only for transitional use.**

`goog.module.declareLegacyNamespace` is only for use while migrating a JavaScript file and its consumers from `goog.provide` to `goog.module` . Update consumers of your [`goog.module`](https://google.github.io/styleguide/jsguide.html#source-file-structure) to use `goog.module` themselves. Remove calls to `goog.module.declareLegacyNamespace` whenever possible.

If you can't update consumers of a legacy namespace from `goog.provide` to `goog.module` soon, please wrap the contents of your file in a call to `goog.scope`, use `goog.module.get` to import the legacy namespace--and then delete the call to `goog.module.declareLegacyNamespace` in your `goog.module`.

Calling `goog.module.declareLegacyNamespace()` inside a `goog.module(name)` will declare the module's namespace as a global name just like a `goog.provide()` call does. This allows a non `goog.module` namespace to access the module's exports without calling `goog.module.get(name)`.
