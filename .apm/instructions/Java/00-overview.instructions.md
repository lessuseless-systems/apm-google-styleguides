---
created: 2025-11-29T22:14:23 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/javaguide.html
applyTo: "**/*.java"
author: 
---

# Google Java Style Guide

> ## Excerpt
> This document serves as the complete definition of Google's coding standards for
source code in the Java™ Programming Language. A Java source file is described as being in
Google Style if and only if it adheres to the rules herein.

---
## 1 Introduction[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s1-introduction)

This document serves as the **complete** definition of Google's coding standards for source code in the Java™ Programming Language. A Java source file is described as being _in Google Style_ if and only if it adheres to the rules herein.

Like other programming style guides, the issues covered span not only aesthetic issues of formatting, but other types of conventions or coding standards as well. However, this document focuses primarily on the **hard-and-fast rules** that we follow universally, and avoids giving _advice_ that isn't clearly enforceable (whether by human or tool).

### 1.1 Terminology notes[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s1.1-terminology)

In this document, unless otherwise clarified:

1.  The term _class_ is used inclusively to mean a normal class, record class, enum class, interface or annotation type (`@interface`).
2.  The term _member_ (of a class) is used inclusively to mean a nested class, field, method, _or constructor_; that is, all top-level contents of a class except initializers.
3.  The term _comment_ always refers to _implementation_ comments. We do not use the phrase "documentation comments", and instead use the common term "Javadoc."

Other "terminology notes" will appear occasionally throughout the document.

### 1.2 Guide notes[![](Google%20Java%20Style%20Guide/link.png)](https://google.github.io/styleguide/javaguide.html#s1.2-guide-notes)

Example code in this document is **non-normative**. That is, while the examples are in Google Style, they may not illustrate the _only_ stylish way to represent the code. Optional formatting choices made in examples should not be enforced as rules.
