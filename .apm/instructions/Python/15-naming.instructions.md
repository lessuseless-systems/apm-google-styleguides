---
created: 2025-11-29T22:10:15 (UTC -06:00)
tags: []
source: https://google.github.io/styleguide/pyguide.html
applyTo: "**/*.py"
author: 
---

### 3.16 Naming[](https://google.github.io/styleguide/pyguide.html#316-naming)

`module_name`, `package_name`, `ClassName`, `method_name`, `ExceptionName`, `function_name`, `GLOBAL_CONSTANT_NAME`, `global_var_name`, `instance_var_name`, `function_parameter_name`, `local_var_name`, `query_proper_noun_for_thing`, `send_acronym_via_https`.

Names should be descriptive. This includes functions, classes, variables, attributes, files and any other type of named entities.

Avoid abbreviation. In particular, do not use abbreviations that are ambiguous or unfamiliar to readers outside your project, and do not abbreviate by deleting letters within a word.

Always use a `.py` filename extension. Never use dashes.

#### 3.16.1 Names to Avoid[](https://google.github.io/styleguide/pyguide.html#3161-names-to-avoid)

-   single character names, except for specifically allowed cases:
    
    -   counters or iterators (e.g. `i`, `j`, `k`, `v`, et al.)
    -   `e` as an exception identifier in `try/except` statements.
    -   `f` as a file handle in `with` statements
    -   private [type variables](https://google.github.io/styleguide/pyguide.html#typing-type-var) with no constraints (e.g. `_T = TypeVar("_T")`, `_P = ParamSpec("_P")`)
    -   names that match established notation in a reference paper or algorithm (see [Mathematical Notation](https://google.github.io/styleguide/pyguide.html#math-notation))
    
    Please be mindful not to abuse single-character naming. Generally speaking, descriptiveness should be proportional to the name’s scope of visibility. For example, `i` might be a fine name for 5-line code block but within multiple nested scopes, it is likely too vague.
    
-   dashes (`-`) in any package/module name
    
-   `__double_leading_and_trailing_underscore__` names (reserved by Python)
    
-   offensive terms
    
-   names that needlessly include the type of the variable (for example: `id_to_name_dict`)
    

#### 3.16.2 Naming Conventions[](https://google.github.io/styleguide/pyguide.html#3162-naming-conventions)

-   “Internal” means internal to a module, or protected or private within a class.
    
-   Prepending a single underscore (`_`) has some support for protecting module variables and functions (linters will flag protected member access). Note that it is okay for unit tests to access protected constants from the modules under test.
    
-   Prepending a double underscore (`__` aka “dunder”) to an instance variable or method effectively makes the variable or method private to its class (using name mangling); we discourage its use as it impacts readability and testability, and isn’t _really_ private. Prefer a single underscore.
    
-   Place related classes and top-level functions together in a module. Unlike Java, there is no need to limit yourself to one class per module.
    
-   Use CapWords for class names, but lower\_with\_under.py for module names. Although there are some old modules named CapWords.py, this is now discouraged because it’s confusing when the module happens to be named after a class. (“wait – did I write `import StringIO` or `from StringIO import StringIO`?”)
    
-   New _unit test_ files follow PEP 8 compliant lower\_with\_under method names, for example, `test_<method_under_test>_<state>`. For consistency(\*) with legacy modules that follow CapWords function names, underscores may appear in method names starting with `test` to separate logical components of the name. One possible pattern is `test<MethodUnderTest>_<state>`.
    

#### 3.16.3 File Naming[](https://google.github.io/styleguide/pyguide.html#3163-file-naming)

Python filenames must have a `.py` extension and must not contain dashes (`-`). This allows them to be imported and unittested. If you want an executable to be accessible without the extension, use a symbolic link or a simple bash wrapper containing `exec "$0.py" "$@"`.

#### 3.16.4 Guidelines derived from [Guido](https://en.wikipedia.org/wiki/Guido_van_Rossum)’s Recommendations[](https://google.github.io/styleguide/pyguide.html#3164-guidelines-derived-from-guidos-recommendations)

|            Type            |      Public      |           Internal           |
|----------------------------|------------------|------------------------------|
|          Packages          |  `lower_with_under`  |                              |
|          Modules           |  `lower_with_under`  |        `_lower_with_under`        |
|          Classes           |     `CapWords`     |           `_CapWords`           |
|         Exceptions         |     `CapWords`     |                              |
|         Functions          | `lower_with_under()` |       `_lower_with_under()`       |
|   Global/Class Constants   |  `CAPS_WITH_UNDER`   |        `_CAPS_WITH_UNDER`         |
|   Global/Class Variables   |  `lower_with_under`  |        `_lower_with_under`        |
|     Instance Variables     |  `lower_with_under`  |  `_lower_with_under` (protected)  |
|        Method Names        | `lower_with_under()` | `_lower_with_under()` (protected) |
| Function/Method Parameters |  `lower_with_under`  |                              |
|      Local Variables       |  `lower_with_under`  |                              |

#### 3.16.5 Mathematical Notation[](https://google.github.io/styleguide/pyguide.html#3165-mathematical-notation)

For mathematically-heavy code, short variable names that would otherwise violate the style guide are preferred when they match established notation in a reference paper or algorithm.

When using names based on established notation:

1.  Cite the source of all naming conventions, preferably with a hyperlink to academic resource itself, in a comment or docstring. If the source is not accessible, clearly document the naming conventions.
2.  Prefer PEP8-compliant `descriptive_names` for public APIs, which are much more likely to be encountered out of context.
3.  Use a narrowly-scoped `pylint: disable=invalid-name` directive to silence warnings. For just a few variables, use the directive as an endline comment for each one; for more, apply the directive at the beginning of a block.
