---
created: 2025-11-29T22:19:14 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/jsguide.html
applyTo: "**/*.js"
author: 
---

# Google JavaScript Style Guide

> ## Excerpt
> Please note: This guide is no longer being updated. Google recommends migrating
to TypeScript, and following the TypeScript guide.

---
### Table of Contents

Please note: This guide is no longer being updated. Google recommends migrating to TypeScript, and following the [TypeScript guide](https://google.github.io/styleguide/tsguide.html).

## 1 Introduction[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#introduction)

This document serves as the **complete** definition of Google’s coding standards for source code in the JavaScript programming language. A JavaScript source file is described as being _in Google Style_ if and only if it adheres to the rules herein.

Like other programming style guides, the issues covered span not only aesthetic issues of formatting, but other types of conventions or coding standards as well. However, this document focuses primarily on the hard-and-fast rules that we follow universally, and avoids giving advice that isn't clearly enforceable (whether by human or tool).

### 1.1 Terminology notes[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#terminology-notes)

In this document, unless otherwise clarified:

1.  The term _comment_ always refers to _implementation_ comments. We do not use the phrase documentation comments, instead using the common term “JSDoc” for both human-readable text and machine-readable annotations within `/** … */`.
    
2.  This Style Guide uses [RFC 2119](http://tools.ietf.org/html/rfc2119) terminology when using the phrases _must_, _must not_, _should_, _should not_, and _may_. The terms _prefer_ and _avoid_ correspond to _should_ and _should not_, respectively. Imperative and declarative statements are prescriptive and correspond to _must_.
    

Other terminology notes will appear occasionally throughout the document.

### 1.2 Guide notes[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#guide-notes)

Example code in this document is **non-normative**. That is, while the examples are in Google Style, they may not illustrate the _only_ stylish way to represent the code. Optional formatting choices made in examples must not be enforced as rules.
