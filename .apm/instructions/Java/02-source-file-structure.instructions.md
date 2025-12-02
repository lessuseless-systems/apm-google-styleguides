---
created: 2025-11-29T22:14:23 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/javaguide.html
applyTo: "**/*.java"
author: 
---

## 3 Source file structure[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s3-source-file-structure)

An ordinary source file consists of these sections, **in order**:

1.  License or copyright information, if present
2.  Package declaration
3.  Imports
4.  Exactly one top-level class declaration

**Exactly one blank line** separates each section that is present.

A `package-info.java` file is the same, but without the class declaration.

A `module-info.java` file does not contain a package declaration and replaces the class declaration with a module declaration, but otherwise follows the same structure.

### 3.1 License or copyright information, if present[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s3.1-copyright-statement)

If license or copyright information belongs in a file, it belongs here.

### 3.2 Package declaration[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s3.2-package-declaration)

The package declaration is **not line-wrapped**. The column limit (Section 4.4, [Column limit: 100](https://google.github.io/styleguide/javaguide.html#s4.4-column-limit)) does not apply to package declarations.

### 3.3 Imports[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s3.3-import-statements)

#### 3.3.1 No wildcard imports[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s3.3.1-wildcard-imports)

**Wildcard ("on-demand") imports**, static or otherwise, **are not used**.

#### 3.3.2 No line-wrapping[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s3.3.2-import-line-wrapping)

Imports are **not line-wrapped**. The column limit (Section 4.4, [Column limit: 100](https://google.github.io/styleguide/javaguide.html#s4.4-column-limit)) does not apply to imports.

#### 3.3.3 Ordering and spacing[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s3.3.3-import-ordering-and-spacing)

Imports are ordered as follows:

1.  All static imports in a single group.
2.  All non-static imports in a single group.

If there are both static and non-static imports, a single blank line separates the two groups. There are no other blank lines between imports.

Within each group the imported names appear in ASCII sort order. (**Note:** this is not the same as the import _lines_ being in ASCII sort order, since '.' sorts before ';'.)

#### 3.3.4 No static import for classes[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s3.3.4-import-class-not-static)

Static import is not used for static nested classes. They are imported with normal imports.

### 3.4 Class declaration[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s3.4-class-declaration)

#### 3.4.1 Exactly one top-level class declaration[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s3.4.1-one-top-level-class)

Each top-level class resides in a source file of its own.

#### 3.4.2 Ordering of class contents[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s3.4.2-ordering-class-contents)

The order you choose for the members and initializers of your class can have a great effect on learnability. However, there's no single correct recipe for how to do it; different classes may order their contents in different ways.

What is important is that each class uses **_some_ logical order**, which its maintainer could explain if asked. For example, new methods are not just habitually added to the end of the class, as that would yield "chronological by date added" ordering, which is not a logical ordering.

##### 3.4.2.1 Overloads: never split

Methods of a class that share the same name appear in a single contiguous group with no other members in between. The same applies to multiple constructors. This rule applies even when modifiers such as `static` or `private` differ between the methods or constructors.

### 3.5 Module declaration[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s3.5-module-declaration)

#### 3.5.1 Ordering and spacing of module directives[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s3.5.1-ordering-module-directives)

Module directives are ordered as follows:

1.  All `requires` directives in a single block.
2.  All `exports` directives in a single block.
3.  All `opens` directives in a single block.
4.  All `uses` directives in a single block.
5.  All `provides` directives in a single block.

A single blank line separates each block that is present.
