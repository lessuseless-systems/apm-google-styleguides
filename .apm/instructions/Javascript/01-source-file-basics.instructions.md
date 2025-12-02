---
created: 2025-11-29T22:19:14 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/jsguide.html
applyTo: "**/*.js"
author: 
---

## 2 Source file basics[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#source-file-basics)

### 2.1 File name[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#file-name)

File names must be all lowercase and may include underscores (`_`) or dashes (`-`), but no additional punctuation. Follow the convention that your project uses. Filenames’ extension must be `.js`.

### 2.2 File encoding: UTF-8[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#file-encoding)

Source files are encoded in **UTF-8**.

### 2.3 Special characters[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#special-characters)

#### 2.3.1 Whitespace characters[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#whitespace-characters)

Aside from the line terminator sequence, the ASCII horizontal space character (0x20) is the only whitespace character that appears anywhere in a source file. This implies that

1.  All other whitespace characters in string literals are escaped, and
    
2.  Tab characters are **not** used for indentation.
    

#### 2.3.2 Special escape sequences[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#special-escape-sequences)

For any character that has a special escape sequence (`\'`, `\"`, `\\`, `\b`, `\f`, `\n`, `\r`, `\t`, `\v`), that sequence is used rather than the corresponding numeric escape (e.g `\x0a`, `\u000a`, or `\u{a}`). Legacy octal escapes are never used.

#### 2.3.3 Non-ASCII characters[![](Google%20JavaScript%20Style%20Guide/link.png)](https://google.github.io/styleguide/jsguide.html#non-ascii-characters)

For the remaining non-ASCII characters, either the actual Unicode character (e.g. `∞`) or the equivalent hex or Unicode escape (e.g. `\u221e`) is used, depending only on which makes the code **easier to read and understand**.

Tip: In the Unicode escape case, and occasionally even when actual Unicode characters are used, an explanatory comment can be very helpful.

```js
/* Best: perfectly clear even without a comment. */
const units = 'μs';

/* Allowed: but unnecessary as μ is a printable character. */
const units = '\u03bcs'; // 'μs'

/* Good: use escapes for non-printable characters with a comment for clarity. */
return '\ufeff' + content;  // Prepend a byte order mark.
```

Tip: Never make your code less readable simply out of fear that some programs might not handle non-ASCII characters properly. If that happens, those programs are **broken** and they must be **fixed**.
