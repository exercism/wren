# Test generator

`bin/generate-tests` writes a practice exercise's test file from the exercise's canonical data in [problem-specifications][problem-specifications] and a [Jinja2][jinja] template, `.meta/template.j2`.

For each exercise it:

1. reads `exercises/<slug>/canonical-data.json` from problem-specifications
2. keeps the cases that `.meta/tests.toml` includes (cases marked `include = false`, or missing from `tests.toml`, are left out)
3. appends any track-specific cases from `.meta/additional-test-cases.json`
4. renders `.meta/template.j2`, tidies the whitespace, and writes the test file named in `.meta/config.json`

## Running it

```shell
pip install -r generator/requirements.txt
bin/generate-tests              # every exercise with a template
bin/generate-tests leap sieve   # just these
bin/generate-tests --check      # exit non-zero, with a diff, if a test file is out of date
```

The generator works offline.
problem-specifications is looked for at `--spec-path`, then `$PROBLEM_SPECIFICATIONS`, then configlet's cache (`bin/configlet info -o -v d` shows where that is).
`bin/create-exercise` and any `bin/configlet sync` run fill and update the cache, so the usual flow to refresh an exercise is:

```shell
bin/configlet sync --tests --update --exercise leap
bin/generate-tests leap
scripts/ci leap
```

## Writing a template

Templates are meant to be read and copied.
A typical one:

```jinja
{% import "macros.j2" as m with context %}
{{ m.begin() }}
{% for case in cases %}
{{ m.expect(case, "Hamming.distance(" ~ case.input.strand1 | wren ~ ", " ~ case.input.strand2 | wren ~ ")") }}
{% endfor %}
{{ m.end() }}
```

A test that needs more than one line uses `m.test`, with its body indented by four spaces:

```jinja
{% call m.test(case) %}
    var matrix = Matrix.new({{ case.input.matrix | wren_rows }})
    Expect.value(matrix.saddlePoints()).toEqual({{ case.expected | wren }})
{% endcall %}
```

Blocks are trimmed (`trim_blocks`, `lstrip_blocks`), trailing whitespace is removed, runs of blank lines are collapsed to one, and blank lines just inside brackets are dropped, so spacing in a template needn't be exact.
Every test is written as `skip.test`, and the generator makes the first one `do.test`.
An undefined variable is an error rather than empty text.

### Variables

| Name             | Value                                                              |
| ---------------- | ------------------------------------------------------------------ |
| `cases`          | the included cases, in order: canonical first, then additional     |
| `class_name`     | the slug in PascalCase, e.g. `NthPrime`                            |
| `slug`           | the exercise slug                                                  |
| `properties`     | the sorted, distinct `property` values of `cases`                  |
| `canonical`      | the whole canonical-data.json object (or `{}` if there is none)    |
| `has_additional` | whether any case came from `additional-test-cases.json`            |

Each case has the canonical fields (`description`, `property`, `input`, `expected`, `uuid`, `scenarios`, …) and:

| Field              | Value                                                                  |
| ------------------ | ---------------------------------------------------------------------- |
| `full_description` | the descriptions of enclosing groups and the case, joined with `" -> "` |
| `groups`           | the descriptions of enclosing groups                                   |
| `index`            | 1-based position in `cases`                                            |
| `is_error`         | whether `expected` is `{"error": ...}` (also the test `case is error`) |
| `error`            | the error message, or `None`                                           |
| `additional`       | whether the case came from `additional-test-cases.json`                |

### Filters

| Filter         | Renders                                                                                       |
| -------------- | --------------------------------------------------------------------------------------------- |
| `wren`         | any JSON value as a one-line Wren literal: `null`, `true`, numbers, strings, lists and maps   |
| `wren_str`     | a string literal, escaping `\`, `"`, `%`, and control characters                              |
| `wren_num`     | a number; integers too large for a double to hold exactly are an error                        |
| `wren_rows`    | a list with one element per line and trailing commas; `wren_rows(6)` for a statement at 6     |
| `camel`        | `some-name` or `some_name` → `someName`                                                       |
| `pascal`       | `some-name` → `SomeName`                                                                      |

### Macros

`macros.j2` (in this directory) holds the shared macros.

| Macro                                          | Emits                                                                         |
| ---------------------------------------------- | ----------------------------------------------------------------------------- |
| `m.begin()`                                    | the imports and `Testie.test(...) { \|do, skip\|`                             |
| `m.begin(imports="A, B", title="…")`           | the same, importing other names from the solution, or with another title      |
| `m.end()`                                      | the closing `}`                                                               |
| `{% call m.test(case) %}…{% endcall %}`        | a test named after `case.description` (or `name=`), around the body           |
| `m.expect(case, actual)`                       | a test that `actual` equals `case.expected \| wren`, or aborts with its error |
| `m.expect(case, actual, expected)`             | the same, with an expected value rendered by the template                     |
| `m.aborts(case, statement)`                    | the lines expecting `statement` to abort with the case's error, in `m.test`   |

## Track-specific cases

Cases that aren't in the canonical data go in `.meta/additional-test-cases.json`, in the canonical format: a list of cases (or an object with a `cases` list), each with `description`, `property`, `input` and `expected`, and optionally nested in groups.
A `uuid` is not needed.
They are rendered by the same template, after the canonical cases; `case.additional` tells them apart if needed.

[problem-specifications]: https://github.com/exercism/problem-specifications
[jinja]: https://jinja.palletsprojects.com/en/stable/templates/
