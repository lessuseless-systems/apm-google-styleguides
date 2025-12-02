---
created: 2025-11-29T22:10:15 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/pyguide.html
applyTo: "**/*.py"
author: 
---

### 2.2 Imports[](https://google.github.io/styleguide/pyguide.html#22-imports)

Use `import` statements for packages and modules only, not for individual types, classes, or functions.

#### 2.2.1 Definition[](https://google.github.io/styleguide/pyguide.html#221-definition)

Reusability mechanism for sharing code from one module to another.

#### 2.2.2 Pros[](https://google.github.io/styleguide/pyguide.html#222-pros)

The namespace management convention is simple. The source of each identifier is indicated in a consistent way; `x.Obj` says that object `Obj` is defined in module `x`.

#### 2.2.3 Cons[](https://google.github.io/styleguide/pyguide.html#223-cons)

Module names can still collide. Some module names are inconveniently long.

#### 2.2.4 Decision[](https://google.github.io/styleguide/pyguide.html#224-decision)

-   Use `import x` for importing packages and modules.
-   Use `from x import y` where `x` is the package prefix and `y` is the module name with no prefix.
-   Use `from x import y as z` in any of the following circumstances:
    -   Two modules named `y` are to be imported.
    -   `y` conflicts with a top-level name defined in the current module.
    -   `y` conflicts with a common parameter name that is part of the public API (e.g., `features`).
    -   `y` is an inconveniently long name.
    -   `y` is too generic in the context of your code (e.g., `from storage.file_system import options as fs_options`).
-   Use `import y as z` only when `z` is a standard abbreviation (e.g., `import numpy as np`).

For example the module `sound.effects.echo` may be imported as follows:

```php
from sound.effects import echo
...
echo.EchoFilter(input, output, delay=0.7, atten=4)
```

Do not use relative names in imports. Even if the module is in the same package, use the full package name. This helps prevent unintentionally importing a package twice.

##### 2.2.4.1 Exemptions[](https://google.github.io/styleguide/pyguide.html#2241-exemptions)

Exemptions from this rule:

-   Symbols from the following modules are used to support static analysis and type checking:
    -   [`typing` module](https://google.github.io/styleguide/pyguide.html#typing-imports)
    -   [`collections.abc` module](https://google.github.io/styleguide/pyguide.html#typing-imports)
    -   [`typing_extensions` module](https://github.com/python/typing_extensions/blob/main/README.md)
-   Redirects from the [six.moves module](https://six.readthedocs.io/#module-six.moves).

### 2.3 Packages[](https://google.github.io/styleguide/pyguide.html#23-packages)

Import each module using the full pathname location of the module.

#### 2.3.1 Pros[](https://google.github.io/styleguide/pyguide.html#231-pros)

Avoids conflicts in module names or incorrect imports due to the module search path not being what the author expected. Makes it easier to find modules.

#### 2.3.2 Cons[](https://google.github.io/styleguide/pyguide.html#232-cons)

Makes it harder to deploy code because you have to replicate the package hierarchy. Not really a problem with modern deployment mechanisms.

#### 2.3.3 Decision[](https://google.github.io/styleguide/pyguide.html#233-decision)

All new code should import each module by its full package name.

Imports should be as follows:

```python
Yes:
  # Reference absl.flags in code with the complete name (verbose).
  import absl.flags
  from doctor.who import jodie

  _FOO = absl.flags.DEFINE_string(...)
```

```python
Yes:
  # Reference flags in code with just the module name (common).
  from absl import flags
  from doctor.who import jodie

  _FOO = flags.DEFINE_string(...)
```

_(assume this file lives in `doctor/who/` where `jodie.py` also exists)_

```makefile
No:
  # Unclear what module the author wanted and what will be imported.  The actual
  # import behavior depends on external factors controlling sys.path.
  # Which possible jodie module did the author intend to import?
  import jodie
```

The directory the main binary is located in should not be assumed to be in `sys.path` despite that happening in some environments. This being the case, code should assume that `import jodie` refers to a third-party or top-level package named `jodie`, not a local `jodie.py`.

### 3.13 Imports formatting[](https://google.github.io/styleguide/pyguide.html#313-imports-formatting)

Imports should be on separate lines; there are [exceptions for `typing` and `collections.abc` imports](https://google.github.io/styleguide/pyguide.html#typing-imports).

E.g.:

```python
Yes: from collections.abc import Mapping, Sequence
     import os
     import sys
     from typing import Any, NewType
```

Imports are always put at the top of the file, just after any module comments and docstrings and before module globals and constants. Imports should be grouped from most generic to least generic:

1.  Python future import statements. For example:
    
    ```javascript
    from __future__ import annotations
    ```
    
    See [above](https://google.github.io/styleguide/pyguide.html#from-future-imports) for more information about those.
    
2.  Python standard library imports. For example:
    
3.  [third-party](https://pypi.org/) module or package imports. For example:
    
4.  Code repository sub-package imports. For example:
    
    ```javascript
    from otherproject.ai import mind
    ```
    
5.  **Deprecated:** application-specific imports that are part of the same top-level sub-package as this file. For example:
    
    ```javascript
    from myproject.backend.hgwells import time_machine
    ```
    
    You may find older Google Python Style code doing this, but it is no longer required. **New code is encouraged not to bother with this.** Simply treat application-specific sub-package imports the same as other sub-package imports.
    

Within each grouping, imports should be sorted lexicographically, ignoring case, according to each module’s full package path (the `path` in `from path import ...`). Code may optionally place a blank line between import sections.

```python
import collections
import queue
import sys

from absl import app
from absl import flags
import bs4
import cryptography
import tensorflow as tf

from book.genres import scifi
from myproject.backend import huxley
from myproject.backend.hgwells import time_machine
from myproject.backend.state_machine import main_loop
from otherproject.ai import body
from otherproject.ai import mind
from otherproject.ai import soul

# Older style code may have these imports down here instead:
#from myproject.backend.hgwells import time_machine
#from myproject.backend.state_machine import main_loop
```
