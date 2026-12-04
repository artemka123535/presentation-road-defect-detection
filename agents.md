# Presentation Source Format (.pres)

## 1. Purpose

A `.pres` file is a UTF-8 plain-text source for a presentation. It is processed
by Alpha Tessera Base tooling and rendered into a PDF.

A presentation consists of two parts in order:

1. A metadata header.
2. A sequence of frames (slides).

## 2. File header

The header is placed at the very beginning of the file, before the first frame.

Supported header lines:

- `OUTPUT <filename>` — the output PDF file name, for example
  `OUTPUT presentation-unix-webinar.pdf`.
- `TITLE RU [ "value", "value", ... ]` — presentation title. `RU` is the
  language tag. The square brackets contain a list of one or more
  double-quoted strings separated by commas. Each string inside of the square brackets go as a separate paragraph of the title.
- `AUTHORS <text>` — presentation author or authors. This is a free-form
  single line and is optional.
- `INSTITUTE <text>` — presentation institute or organization. This is a
  free-form single line and is optional.
- `DATE <text>` — presentation date. This is a free-form single line and is
  optional.

The header lines follow this order:

```
OUTPUT <filename>
TITLE RU [ "...", "...", "..." ]
AUTHORS <text>
INSTITUTE <text>
DATE <text>
```

`AUTHORS`, `INSTITUTE`, and `DATE` are optional and may be omitted.

Example skeleton:

```
OUTPUT presentation-example.pdf
TITLE RU [ "Short title", "Course name", "Report 1" ]
AUTHORS Linus Torvalds
INSTITUTE Moscow State University
DATE 01 January 2026
```

## 3. Frames

A frame is a single slide. It starts with `FRAME BEGIN` and ends with
`FRAME END`.

```
FRAME BEGIN
...
FRAME END
```

### Frame kinds

`FRAME BEGIN` may be followed by a kind keyword. Supported kinds:

- No keyword — a text frame with markup.
- `LISTING` — a frame whose body is a verbatim code or command listing.
- `PLANTUML` — a frame whose body is PlantUML diagram source.
- `METAPOST` — a frame whose body is MetaPost figure source.
- `GNUPLOT` — a frame whose body is Gnuplot plot source.

Examples:

```
FRAME BEGIN
...
FRAME END
```

```
FRAME BEGIN LISTING
...
FRAME END
```

```
FRAME BEGIN PLANTUML
...
FRAME END
```

## 4. Frame title and subtitle

Any frame may begin with two optional lines, in this order:

- `TITLE <text>` — slide title.
- `SUBTITLE <text>` — slide subtitle.

Both are optional, but when used they must appear at the beginning of the
frame body, before any other content.

```
FRAME BEGIN
TITLE Slide title
SUBTITLE Slide subtitle
...
FRAME END
```

In raw frames such as `LISTING`, `PLANTUML`, `METAPOST`, or `GNUPLOT`,
`TITLE` and `SUBTITLE` are followed by the raw body that is passed to the
corresponding renderer.

```
FRAME BEGIN LISTING
TITLE Example
SUBTITLE Shell commands

command --argument
FRAME END
```

## 5. Text frame body

The body of a text frame contains one or more of the following:

- plain paragraph lines;
- ordered and unordered lists;
- block constructs introduced by the `>` character;
- block-level math.

Blank lines separate paragraphs and other body groups.

## 6. Blocks

A block is a highlighted area introduced by the `>` character at the
beginning of a line. Every line belonging to the block starts with `>`.

```
> Plain block content
> More block content
```

A block can start with a marker. Supported markers:

- `[!]` — important note, warning, or callout.
- `[ex]` — example.
- `[fig]` — figure containing images.
- `[||]` — table whose nested blocks are rendered as table columns.

A marker may be placed on its own line, or immediately followed by a heading
on the same line. The block body continues on the following `>` lines.

Example with a heading after the marker:

```
> [!] Important note
> This is the note body.
```

Example with a marker on its own line:

```
> [ex]
> This is the example body.
```


## 7. Block nesting and table blocks

Block lines have an influence level depending on how many `>` characters they
start with:

- `>` — block-level line.
- `>>` — table-column line.
- `>>>` — content line inside a table column.

A table block starts with `[||]`. Each table column is opened with
`>> [NN%]`, where `NN` is the column width in percent of the available width.
Column content is written on `>>>` lines. A line containing only `>` separates
columns.

```
> [||]
>> [49%]
>>> First column text.
>>> Another first-column line.
>
>> [49%]
>>> Second column text.
```

More than two columns may be used by adding more `>> [NN%]` sections:

```
> [||]
>> [30%]
>>> Column one.
>
>> [40%]
>>> Column two.
>
>> [30%]
>>> Column three.
```

Block markers may also be used inside a table column, using the `>>>` prefix:

```
> [||]
>> [49%]
>>> [!] Note inside column
>>> Column text continues.
>
>> [49%]
>>> [ex] Example inside column
>>> More column text.
```

## 8. Lists

Inside the body or inside blocks, lists are written as follows.

Ordered lists start each item with a number, a dot, and a space:

```
1. First item
2. Second item
```

Unordered lists start each item with `* `:

```
* First item
* Second item
```

Inside a block, each list item is written on its own `>` line:

```
> 1. First item
> 2. Second item
```

Inside a table column, each list item is written on a `>>>` line:

```
> [||]
>> [50%]
>>> 1. First item
>>> 2. Second item
>
>> [50%]
>>> * First point
>>> * Second point
```

## 9. Inline markup

The following inline markups are supported in text.

### 9.1 Bold

```
**bold text**
```

### 9.2 Quotes

```
<<quoted text>>
```

The `<<...>>` sequence is used for quotation marks in the rendered output.

### 9.3 Inline code

Inline code is enclosed in three backticks:

```
The command ```ls``` lists files.
```

### 9.4 Non-breaking tie

The tilde character `~` is a non-breaking tie between two words or between a
value and its unit:

```
Lecture~2
2026~year
```

### 9.5 Links

Markdown-style links are supported:

```
[link text](https://example.org)
```

### 9.6 Images

Figures contain markdown-style image references. After the file name, a
double-quoted string may specify comma-separated image options:

```
> [fig]
> ![](diagram.jpg "width=9cm,height=5cm,keepaspectratio")
```

## 10. Math

### Inline math

Inline math is written inside `[$` and `]`:

```
The value [$x] is unknown.
```

### Display math

Display math is written as `$$` ... `$$` and is normally placed on its own
lines:

```
$$
\frac{\sum\limits_{i=1}^n x_i y_i}{\sqrt{\sum\limits_{i=1}^n x_i^2}}
$$
```

Math content uses LaTeX-style notation.

## 11. Raw frame bodies

### LISTING

The body of a `LISTING` frame is treated as a verbatim listing. It may contain
comments, commands, configuration, or source code in any language.

```
FRAME BEGIN LISTING
TITLE Example listing

# comment
command --flag value
FRAME END
```

### PLANTUML

The body of a `PLANTUML` frame is PlantUML source and is passed to PlantUML
unchanged. The lines `@startuml` and `@enduml` expected by PlantUML will be inserted automatically and must not be written explicitly.

```
FRAME BEGIN PLANTUML
TITLE Diagram

start
:Action;
stop
FRAME END
```

### METAPOST

The body of a `METAPOST` frame is MetaPost source and is passed to MetaPost
unchanged.

```
FRAME BEGIN METAPOST
TITLE Figure

drawarrow (0cm,0cm) -- (1cm,1cm);
FRAME END
```

### GNUPLOT

The body of a `GNUPLOT` frame is Gnuplot source and is passed to Gnuplot
unchanged.

```
FRAME BEGIN GNUPLOT
TITLE Plot

plot sin(x)
FRAME END
```

## 12. Summary of structural rules

- The file starts with `OUTPUT`, and `TITLE` lines; `AUTHORS`, `INSTITUTE`,
  and `DATE` are optional.
- A presentation is a sequence of frames.
- Each frame starts with `FRAME BEGIN` and ends with `FRAME END`.
- `FRAME BEGIN` may declare a kind: `LISTING`, `PLANTUML`, `METAPOST`, or
  `GNUPLOT`.
- `TITLE` and `SUBTITLE` are optional per-frame metadata.
- In text frames, ordinary lines form paragraphs and lists.
- Lines starting with `>` form blocks.
- `[!]`, `[ex]`, `[fig]`, and `[||]` are block markers.
- `>> [NN%]` opens a table column; `>>>` denotes column content.
- Raw frame bodies are passed verbatim to their respective renderers.

