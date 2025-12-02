---
created: 2025-11-29T22:19:14 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/jsguide.html
applyTo: "**/*.js"
author: 
---

## 8 Policies[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#policies)

### 8.1 Issues unspecified by Google Style: Be Consistent![![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#policies-be-consistent)

For any style question that isn't settled definitively by this specification, prefer to do what the other code in the same file is already doing. If that doesn't resolve the question, consider emulating the other files in the same package.

### 8.2 Compiler warnings[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#policies-compiler-warnings)

#### 8.2.1 Use a standard warning set[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#policies-use-a-standard-warning-set)

As far as possible projects should use `--warning_level=VERBOSE`.

#### 8.2.2 How to handle a warning[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#policies-how-to-handle-a-warning)

Before doing anything, make sure you understand exactly what the warning is telling you. If you're not positive why a warning is appearing, ask for help .

Once you understand the warning, attempt the following solutions in order:

1.  **First, fix it or work around it.** Make a strong attempt to actually address the warning, or find another way to accomplish the task that avoids the situation entirely.
2.  **Otherwise, determine if it's a false alarm.** If you are convinced that the warning is invalid and that the code is actually safe and correct, add a comment to convince the reader of this fact and apply the `@suppress` annotation.
3.  **Otherwise, leave a TODO comment.** This is a **last resort**. If you do this, **do not suppress the warning.** The warning should be visible until it can be taken care of properly.

#### 8.2.3 Suppress a warning at the narrowest reasonable scope[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#policies-suppress-a-warning-at-the-narrowest-reasonable-scope)

Warnings are suppressed at the narrowest reasonable scope, usually that of a single local variable or very small method. Often a variable or method is extracted for that reason alone.

Example

```js
/** @suppress {uselessCode} Unrecognized 'use asm' declaration */
function fn() {
  'use asm';
  return 0;
}
```

### 8.3 Deprecation[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#policies-deprecation)

Mark deprecated methods, classes or interfaces with `@deprecated` annotations. A deprecation comment must include simple, clear directions for people to fix their call sites.

### 8.4 Code not in Google Style[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#policies-code-not-in-google-style)

You will occasionally encounter files in your codebase that are not in proper Google Style. These may have come from an acquisition, or may have been written before Google Style took a position on some issue, or may be in non-Google Style for any other reason.

#### 8.4.1 Reformatting existing code[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#policies-reformatting-existing-code)

When updating the style of existing code, follow these guidelines.

1.  It is not required to change all existing code to meet current style guidelines. Reformatting existing code is a trade-off between code churn and consistency. Style rules evolve over time and these kinds of tweaks to maintain compliance would create unnecessary churn. However, if significant changes are being made to a file it is expected that the file will be in Google Style.
2.  Be careful not to allow opportunistic style fixes to muddle the focus of a CL. If you find yourself making a lot of style changes that aren’t critical to the central focus of a CL, promote those changes to a separate CL.

#### 8.4.2 Newly added code: use Google Style[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#policies-newly-added-code-use-google-style)

Brand new files use Google Style, regardless of the style choices of other files in the same package.

When adding new code to a file that is not in Google Style, reformatting the existing code first is recommended, subject to the advice in [8.4.1 Reformatting existing code](https://google.github.io/styleguide/jsguide.html#policies-reformatting-existing-code).

If this reformatting is not done, then new code should be as consistent as possible with existing code in the same file, but must not violate the style guide.

### 8.5 Local style rules[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#policies-local-style-rules)

Teams and projects may adopt additional style rules beyond those in this document, but must accept that cleanup changes may not abide by these additional rules, and must not block such cleanup changes due to violating any additional rules. Beware of excessive rules which serve no purpose. The style guide does not seek to define style in every possible scenario and neither should you.

### 8.6 Generated code: mostly exempt[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#policies-generated-code-mostly-exempt)

Source code generated by the build process is not required to be in Google Style. However, any generated identifiers that will be referenced from hand-written source code must follow the naming requirements. As a special exception, such identifiers are allowed to contain underscores, which may help to avoid conflicts with hand-written identifiers.
