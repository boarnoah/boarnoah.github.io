+++
title = 'Typography and code'
date = 2023-04-01T09:00:00-07:00
draft = false
tags = ['blue', 'code']
+++

A paragraph with **bold**, *italic*, `inline code`, a [link](https://example.org) and a footnote.[^1] Press <kbd>Ctrl</kbd>+<kbd>C</kbd> to copy.

## Lists

- First item
- Second item
  - Nested item
- Third item

1. One
2. Two
3. Three

> A blockquote, for quotes that deserve to be set apart from the text around them.

## Code

```go {hl_lines=[4]}
package main

func main() {
	println("hello, world") // highlighted line
}
```

```
plain block with no language and a very long line that should scroll horizontally rather than wrap or break the layout of the page on narrow screens
```

## Table

| Name | Kind | A long column heading for width |
|------|------|---------------------------------|
| foo  | bar  | baz baz baz baz baz baz baz baz |
| qux  | quux | corge grault garply waldo fred  |

---

### Third-level heading

Closing paragraph.

[^1]: The footnote text.
