---
created: 2025-11-29T22:19:14 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/jsguide.html
applyTo: "**/*.js"
author: 
---

## 3 Source file structure[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#source-file-structure)

All new source files should either be a `goog.module` file (a file containing a `goog.module` call) or an ECMAScript (ES) module (uses `import` and `export` statements).

Files consist of the following, **in order**:

1.  License or copyright information, if present
2.  `@fileoverview` JSDoc, if present
3.  `goog.module` statement, if a `goog.module` file
4.  ES `import` statements, if an ES module
5.  `goog.require` and `goog.requireType` statements
6.  The file’s implementation

**Exactly one blank line** separates each section that is present, except the file's implementation, which may be preceded by 1 or 2 blank lines.

### 3.1 License or copyright information, if present[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#file-copyright)

If license or copyright information belongs in a file, it belongs here.

### 3.2 `@fileoverview` JSDoc, if present[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#file-fileoverview)

See [7.5 Top/file-level comments](https://google.github.io/styleguide/jsguide.html#jsdoc-top-file-level-comments) for formatting rules.

### 3.3 `goog.module` statement[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#file-goog-module)

All `goog.module` files must declare exactly one `goog.module` name on a single line: lines containing a `goog.module` declaration must not be wrapped, and are therefore an exception to the 80-column limit.

The entire argument to `goog.module` is what defines a namespace. It is the package name (an identifier that reflects the fragment of the directory structure where the code lives) plus, optionally, the main class/enum/interface that it defines concatenated to the end in `lowerCamelCase`.

Example:

```js
goog.module('search.urlHistory.urlHistoryService');
```

Module namespaces may never be named as a _direct_ child of another module's namespace.

Disallowed:

```js
goog.module('foo.bar');   // 'foo.bar.qux' would be fine, though
goog.module('foo.bar.baz');
```

#### 3.3.2 `goog.module.declareLegacyNamespace`[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#file-declare-legacy-namespace)

The single `goog.module` statement may optionally be followed by a call to `goog.module.declareLegacyNamespace();`. Avoid `goog.module.declareLegacyNamespace()` when possible.

Example:

```js
goog.module('my.test.helpers');
goog.module.declareLegacyNamespace();
goog.setTestOnly();
```

#### 3.3.3 `goog.module` Exports[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#file-goog-module-exports)

Classes, enums, functions, constants, and other symbols are exported using the `exports` object. Exported symbols may be defined directly on the `exports` object, or else declared locally and exported separately. Symbols are only exported if they are meant to be used outside the module. Non-exported module-local symbols are not declared `@private`. There is no prescribed ordering for exported and module-local symbols.

Examples:

```js
const /** !Array<number> */ exportedArray = [1, 2, 3];

const /** !Array<number> */ moduleLocalArray = [4, 5, 6];

/** @return {number} */
function moduleLocalFunction() {
  return moduleLocalArray.length;
}

/** @return {number} */
function exportedFunction() {
  return moduleLocalFunction() * 2;
}

exports = {exportedArray, exportedFunction};
```

Do not annotate the `exports` object as `@const` as it is already treated as a constant by the compiler.

```js
/** @const */
exports = {exportedFunction};
```

```js
exports = FancyClass;
```

ES modules are files that use the `import` and `export` keywords.

#### 3.4.1 Imports[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#es-module-imports)

Import statements must not be line wrapped and are therefore an exception to the 80-column limit.

##### 3.4.1.1 Import paths

ES module files must use the `import` statement to import other ES module files. Do not `goog.require` another ES module.

```js
import './sideeffects.js';

import * as goog from '../closure/goog/goog.js';
import * as parent from '../parent.js';

import {name} from './sibling.js';
```

The `.js` file extension is not optional in import paths and must always be included.

```js
import '../directory/file';
```

##### 3.4.1.2 Importing the same file multiple times

Do not import the same file multiple times. This can make it hard to determine the aggregate imports of a file.

```js
// Imports have the same path, but since it doesn't align it can be hard to see.
import {short} from './long/path/to/a/file.js';
import {aLongNameThatBreaksAlignment} from './long/path/to/a/file.js';
```

###### 3.4.1.3.1 Naming module imports

Module import names (`import * as name`) are `lowerCamelCase` names that are derived from the imported file name.

```js
import * as fileOne from '../file-one.js';
import * as fileTwo from '../file_two.js';
import * as fileThree from '../filethree.js';
```

Some libraries might commonly use a namespace import prefix that violates this naming scheme, but overbearingly common open source use makes the violating style more readable. The only library that currently falls under this exception is [threejs](https://threejs.org/), using the `THREE` prefix.

###### 3.4.1.3.2 Naming default imports

Default import names are derived from the imported file name and follow the rules in [6.2 Rules by identifier type](https://google.github.io/styleguide/jsguide.html#naming-rules-by-identifier-type).

```js
import MyClass from '../my-class.js';
import myFunction from '../my_function.js';
import SOME_CONSTANT from '../someconstant.js';
```

###### 3.4.1.3.3 Naming named imports

In general symbols imported via the named import (`import {name}`) should keep the same name. Avoid aliasing imports (`import {SomeThing as SomeOtherThing}`). Prefer fixing name collisions by using a module import (`import *`) or renaming the exports themselves.

```js
import * as bigAnimals from './biganimals.js';
import * as domesticatedAnimals from './domesticatedanimals.js';

new bigAnimals.Cat();
new domesticatedAnimals.Cat();
```

```js
import {Cat as BigCat} from './biganimals.js';
import {Cat as DomesticatedCat} from './domesticatedanimals.js';

new BigCat();
new DomesticatedCat();
```

Symbols are only exported if they are meant to be used outside the module. Non-exported module-local symbols are not declared `@private`. There is no prescribed ordering for exported and module-local symbols.

##### 3.4.2.1 Named vs default exports

Use named exports in all code. You can apply the `export` keyword to a declaration, or use the `export {name};` syntax.

Do not use default exports. Importing modules must give a name to these values, which can lead to inconsistencies in naming across modules.

```js
// Do not use default exports:
export default class Foo { ... } // BAD!
```

```js
// Alternate style named exports:
class Foo { ... }

export {Foo};
```

Exported variables must not be mutated outside of module initialization.

There are alternatives if mutation is needed, including exporting a constant reference to an object that has mutable fields or exporting accessor functions for mutable data.

```js
// Bad: both foo and mutateFoo are exported and mutated.
export let /** number */ foo = 0;

/**
 * Mutates foo.
 */
export function mutateFoo() {
  ++foo;
}

/**
 * @param {function(number): number} newMutateFoo
 */
export function setMutateFoo(newMutateFoo) {
  // Exported classes and functions can be mutated!
  mutateFoo = () => {
    foo = newMutateFoo(foo);
  };
}
```

##### 3.4.2.3 export from

`export from` statements must not be line wrapped and are therefore an exception to the 80-column limit. This applies to both `export from` flavors.

```js
export {specificName} from './other.js';
export * from './another.js';
```

Do not create cycles between ES modules, even though the ECMAScript specification allows this. Note that it is possible to create cycles with both the `import` and `export` statements.

```js
// a.js
import './b.js';
```

```js
// c.js
import './b.js';

export let x;
```

##### 3.4.4.1 Referencing goog

To reference the Closure `goog` namespace, import Closure's `goog.js`.

```js
import * as goog from '../closure/goog/goog.js';

const {compute} = goog.require('a.name');

export const CONSTANT = compute();
```

##### 3.4.4.2 goog.require in ES modules

`goog.require` in ES modules works as it does in `goog.module` files. You can require any Closure namespace symbol (i.e., symbols created by `goog.provide` or `goog.module`) and `goog.require` will return the value.

```js
import * as goog from '../closure/goog/goog.js';
import * as anEsModule from './anEsModule.js';

const GoogPromise = goog.require('goog.Promise');
const myNamespace = goog.require('my.namespace');
```

`goog.declareModuleId` can be used within ES modules to declare a `goog.module`\-like module ID. This means that this module ID can be `goog.require`d, `goog.module.get`d etc. as if it were a `goog.module` that did not call `goog.module.declareLegacyNamespace`. It does not create the module ID as a globally available JavaScript symbol.

A `goog.require` (or `goog.module.get`) for a module ID from `goog.declareModuleId` will always return the module object (as if it was `import *`'d). As a result, the argument to `goog.declareModuleId` should always end with a `lowerCamelCaseName`.

Note: It is an error to call `goog.module.declareLegacyNamespace` in an ES module, it can only be called from `goog.module` files. There is no direct way to associate a legacy namespace with an ES module.

`goog.declareModuleId` should only be used to upgrade Closure files to ES modules in place, where named exports are used.

```js
import * as goog from '../closure/goog.js';

goog.declareModuleId('my.esm');

export class Class {};
```

In a `goog.module` file the `goog.module` statement and, if present, `goog.module.declareLegacyNamespace()` statement may optionally be followed by a call to `goog.setTestOnly()`.

In an ES module the `import` statements may optionally be followed by a call to `goog.setTestOnly()`.

### 3.6 `goog.require` and `goog.requireType` statements[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#file-goog-require)

Imports are done with `goog.require` and `goog.requireType` statements. The names imported by a `goog.require` statement may be used both in code and in type annotations, while those imported by a `goog.requireType` may be used in type annotations only.

The `goog.require` and `goog.requireType` statements form a contiguous block with no empty lines. This block follows the `goog.module` declaration separated [by a single empty line](https://google.github.io/styleguide/jsguide.html#source-file-structure). The entire argument to `goog.require` or `goog.requireType` is a namespace defined by a `goog.module` in a separate file. `goog.require` and `goog.requireType` statements may not appear anywhere else in the file.

Each `goog.require` or `goog.requireType` is assigned to a single constant alias, or else destructured into several constant aliases. These aliases are the only acceptable way to refer to dependencies in type annotations or code. Fully qualified namespaces must not be used anywhere, except as an argument to `goog.require` or `goog.requireType`.

**Exception**: Types, variables, and functions declared in externs files have to use their fully qualified name in type annotations and code.

When `goog.require` is assigned to a single constant alias, it must match the final dot-separated component of the imported module's namespace.

**Exception**: In certain cases, additional components of the namespace can be used to form a longer alias. The resulting alias must retain the original identifier's casing such that it still correctly identifies its type. Longer aliases may be used to disambiguate otherwise identical aliases, or if it significantly improves readability. In addition, a longer alias must be used to prevent masking native types such as `Element`, `Event`, `Error`, `Map`, and `Promise` (for a more complete list, see [Standard Built-in Objects](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects) and [Web APIs](https://developer.mozilla.org/en-US/docs/Web/API) at MDN).

When renaming destructured aliases, a space must follow the colon as required in [4.6.2 Horizontal whitespace](https://google.github.io/styleguide/jsguide.html#formatting-horizontal-whitespace).

A file should not contain both a `goog.require` and a `goog.requireType` statement for the same namespace. If the imported name is used both in code and in type annotations, it should be imported by a single `goog.require` statement.

If a module is imported only for its side effects, the call must be a `goog.require` (not a `goog.requireType`) and assignment may be omitted. A comment is required to explain why this is needed and suppress a compiler warning.

The lines are sorted according to the following rules: All requires with a name on the left hand side come first, sorted alphabetically by those names. Then destructuring requires, again sorted by the names on the left hand side. Finally, any require calls that are standalone (generally these are for modules imported just for their side effects).

Tip: There’s no need to memorize this order and enforce it manually. You can rely on your IDE to report requires that are not sorted correctly.

If a long alias or module name would cause a line to exceed the 80-column limit, it **must not** be wrapped: require lines are an exception to the 80-column limit.

Example:

```js
// Standard alias style.
const asserts = goog.require('goog.asserts');
// Namespace-based alias used to disambiguate.
const testingAsserts = goog.require('goog.testing.asserts');
// Standard destructuring into aliases.
const {MyClass} = goog.require('some.package');
const {MyType} = goog.requireType('other.package');
const {clear, clone} = goog.require('goog.array');
const {Rgb} = goog.require('goog.color');
// Namespace-based destructuring into aliases used to disambiguate.
const {MyClass: NsMyClass} = goog.require('other.ns');
const {SomeType: FooSomeType} = goog.requireType('foo.types');
const {clear: objectClear, clone: objectClone} = goog.require('goog.object');
// Namespace-based destructuring into aliases used to prevent masking native type.
const {Element: RendererElement} = goog.require('web.renderer');
// Out of sequence namespace-based aliases used to improve readability.
// Also, require lines longer than 80 columns must not be wrapped.
const {SomeDataStructure: SomeDataStructureModel} = goog.requireType('identical.package.identifiers.models');
const {SomeDataStructure: SomeDataStructureProto} = goog.require('proto.identical.package.identifiers');
// goog.require without an alias in order to trigger side effects.
/** @suppress {extraRequire} Initializes MyFramework. */
goog.require('my.framework.initialization');
```

```js
// Some legacy code uses a "default export" style to export a single class, enum,
// record type, etc. Do not use this pattern in new JS.
// When using a "default export", prefer destructuring into aliases.
const MyClass = goog.require('some.package.MyClass');
const MyType = goog.requireType('some.package.MyType');
```

Disallowed:

```js
// Extra terms must come from the namespace.
const MyClassForBizzing = goog.require('some.package.MyClass');
// Alias must include the entire final namespace component.
const MyClass = goog.require('some.package.MyClassForBizzing');
// Alias must not mask native type (should be `const JspbMap` here).
const Map = goog.require('jspb.Map');
// Don't break goog.require lines over 80 columns.
const SomeDataStructure =
    goog.require('proto.identical.package.identifiers.SomeDataStructure');
// Alias must be based on the namespace.
const randomName = goog.require('something.else');
// Missing a space after the colon.
const {Foo:FooProto} = goog.require('some.package.proto.Foo');
// goog.requireType without an alias.
goog.requireType('some.package.with.a.Type');


/**
 * @param {!some.unimported.Dependency} param All external types used in JSDoc
 *     annotations must be goog.require'd, unless declared in externs.
 */
function someFunction(param) {
  // goog.require lines must be at the top level before any other code.
  const alias = goog.require('my.long.name.alias');
  // ...
}
```

The actual implementation follows after all dependency information is declared (separated by at least one blank line).

This may consist of any module-local declarations (constants, variables, classes, functions, etc), as well as any exported symbols.
