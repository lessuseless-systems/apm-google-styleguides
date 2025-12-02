---
created: 2025-11-29T22:19:14 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/jsguide.html
applyTo: "**/*.js"
author: 
---

### 5.4 Classes[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-classes)

#### 5.4.1 Constructors[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-classes-constructors)

Constructors are optional. Subclass constructors must call `super()` before setting any fields or otherwise accessing `this`. Interfaces should declare non-method properties in the constructor.

#### 5.4.2 Fields[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-classes-fields)

Define all of a concrete object’s fields (i.e. all properties other than methods) in the constructor. Annotate fields that are never reassigned with `@const` (these need not be deeply immutable). Annotate non-public fields with the proper visibility annotation (`@private`, `@protected`, `@package`). `@private` fields' names may optionally end with an underscore. Fields must not be defined within a nested scope in the constructor nor on a concrete class's `prototype`.

Example:

```js
class Foo {
  constructor() {
    /** @private @const {!Bar} */
    this.bar_ = computeBar();

    /** @protected @const {!Baz} */
    this.baz = computeBaz();
  }
}
```

#### 5.4.3 Computed properties[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-classes-computed-properties)

Computed properties may only be used in classes when the property is a symbol. Dict-style properties (that is, quoted or computed non-symbol keys, as defined in [5.3.3 Do not mix quoted and unquoted keys](https://google.github.io/styleguide/jsguide.html#features-objects-mixing-keys)) are not allowed. A `[Symbol.iterator]` method should be defined for any classes that are logically iterable. Beyond this, `Symbol` should be used sparingly.

Tip: be careful of using any other built-in symbols (e.g., `Symbol.isConcatSpreadable`) as they are not polyfilled by the compiler and will therefore not work in older browsers.

#### 5.4.4 Static methods[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-classes-static-methods)

Where it does not interfere with readability, prefer module-local functions over private static methods.

Code should not rely on dynamic dispatch of static methods, because it interferes with Closure Compiler optimizations. Static methods should only be called on the base class itself. Static methods should not be called on variables containing a dynamic instance that may be either the constructor or a subclass constructor (and must be defined with `@nocollapse` if this is done), and must not be called directly on a subclass that doesn’t define the method itself. Do not access `this` in static methods.

Disallowed:

```js
// Context for the examples below; by itself this code is allowed.
class Base {
  /** @nocollapse */ static foo() {}
}
class Sub extends Base {}

// discouraged: don't call static methods dynamically
function callFoo(cls) { cls.foo(); }

// Disallowed: don't call static methods on subclasses that don't define it themselves
Sub.foo();

// Disallowed: don't access this in static methods.
class Clazz {
  static foo() {
    return this.staticField;
  }
}
Class.staticField = 1;
```

#### 5.4.5 Old-style class declarations[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-classes-old-style)

While ES6 classes are preferred, there are cases where ES6 classes may not be feasible. For example:

1.  If there exist or will exist subclasses, including frameworks that create subclasses, that cannot be immediately changed to use ES6 class syntax. If such a class were to use ES6 syntax, all downstream subclasses not using ES6 class syntax would need to be modified.
    
2.  Frameworks that require a known `this` value before calling the superclass constructor, since constructors with ES6 super classes do not have access to the instance `this` value until the call to `super` returns.
    

In all other ways the style guide still applies to this code: `let`, `const`, default parameters, rest, and arrow functions should all be used when appropriate.

`goog.defineClass` allows for a class-like definition similar to ES6 class syntax:

```js
let C = goog.defineClass(S, {
  /**
   * @param {string} value
   */
  constructor(value) {
    S.call(this, 2);
    /** @const */
    this.prop = value;
  },

  /**
   * @param {string} param
   * @return {number}
   */
  method(param) {
    return 0;
  },
});
```

Alternatively, use `goog.inherits`:

```js
/**
  * @constructor @extends {S}
  * @param {string} value
  */
function C(value) {
  S.call(this, 2);
  /** @const */
  this.prop = value;
}
goog.inherits(C, S);

/**
 * @param {string} param
 * @return {number}
 */
C.prototype.method = function(param) {
  return 0;
};
```

Defining constructor prototype hierarchies correctly is harder than it first appears! For that reason, it is best to use `goog.inherits` from [the Closure Library](http://code.google.com/closure/library/) .

#### 5.4.6 Do not manipulate `prototype`s directly[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-classes-prototypes)

The `class` keyword allows clearer and more readable class definitions than defining `prototype` properties. Ordinary implementation code has no business manipulating these objects, though they are still useful for defining classes as defined in [5.4.5 Old-style class declarations](https://google.github.io/styleguide/jsguide.html#features-classes-old-style). Mixins and modifying the prototypes of builtin objects are explicitly forbidden.

**Exception**: Framework code (such as Polymer, or Angular) may need to use `prototype`s, and should not resort to even-worse workarounds to avoid doing so.

#### 5.4.7 Getters and Setters[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-classes-getters-and-setters)

Do not use [JavaScript getter and setter properties](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Functions/get). They are potentially surprising and difficult to reason about, and have limited support in the compiler. Provide ordinary methods instead.

**Exception**: there are situations where defining a getter or setter is unavoidable (e.g. data binding frameworks such as Angular and Polymer, or for compatibility with external APIs that cannot be adjusted). In these cases only, getters and setters may be used _with caution_, provided they are defined with the `get` and `set` shorthand method keywords or `Object.defineProperties` (not `Object.defineProperty`, which interferes with property renaming). Getters **must not** change observable state.

Disallowed:

```js
class Foo {
  get next() { return this.nextId++; }
}
```

#### 5.4.8 Overriding toString[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-classes-tostring)

The `toString` method may be overridden, but must always succeed and never have visible side effects.

Tip: Beware, in particular, of calling other methods from toString, since exceptional conditions could lead to infinite loops.

#### 5.4.9 Interfaces[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-classes-interfaces)

Interfaces may be declared with `@interface` or `@record`. Interfaces declared with `@record` can be explicitly (i.e. via `@implements`) or implicitly implemented by a class or object literal.

All methods on an interface must be non-static and method bodies must be empty blocks. Fields must be declared as uninitialized members in the class constructor.

Example:

```js
/**
 * Something that can frobnicate.
 * @record
 */
class Frobnicator {
  constructor() {
    /** @type {number} The number of attempts before giving up. */
    this.attempts;
  }

  /**
   * Performs the frobnication according to the given strategy.
   * @param {!FrobnicationStrategy} strategy
   */
  frobnicate(strategy) {}
}
```

#### 5.4.10 Abstract Classes[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#features-classes-abstract-classes)

Use abstract classes when appropriate. Abstract classes and methods must be annotated with `@abstract`. Do not use `goog.abstractMethod`. See [abstract classes and methods](https://github.com/google/closure-compiler/wiki/@abstract-classes-and-methods).

#### 5.4.11 Do not create static container classes[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#static-containers)

Do not use container classes with only static methods or properties for the sake of namespacing.

```js
// container.js
// Bad: Container is an exported class that has only static methods and fields.
class Container {
  /** @return {number} */
  static bar() {
    return 1;
  }
}

/** @const {number} */
Container.FOO = 1;

exports = {Container};
```

Instead, export individual constants and functions:

```js
/** @return {number} */
exports.bar = () => {
  return 1;
}

/** @const {number} */
exports.FOO = 1;
```

#### 5.4.12 Do not define nested types[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#nested-types)

Do not define a nested type (e.g. class, typedef, enum, interface) on another module-local name.

Disallowed:

```js
// foo.js
goog.module('my.namespace');

class Foo {...}

Foo.Bar = class {...};

/** @enum {number} */
Foo.Baz = {...};

/** @typedef {{value: number}} */
Foo.Qux;

/** @interface */
Foo.Quuz = class {...}

exports.Foo = Foo;
```

Instead, define nested types as top-level module-local names and export them separately:

```js
// foo.js
goog.module('my.namespace');

class Foo {...}

class FooBar {...}

/** @enum {string} */
let FooBaz = {...};

/** @typedef {{value: number}} */
let FooQux;

/** @interface */
class FooQuuz {...};

export = {
  Foo,
  FooBar,
  FooBaz,
  FooQux,
  FooQuuz,
};
```
