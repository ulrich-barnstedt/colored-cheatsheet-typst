#import "@local/colored-cheatsheet:1.0.0" as cs

/* 4 column layout
takes the following parameters (with defaults):
    cols,
    page_margin: (x: 7mm, y: 6mm),
    col_gutter: 3.5mm,
    separator_stroke: 0.5pt + gray
*/
#show: cs.layout.cols_with_separator.with(4)
// smaller spacing for lists, paragraphs and equaations
#show: cs.layout.compact_content
// automatically color sections headers
#show: cs.sections.auto_color_headers

// example document layout
#set page(flipped: true)
#set text(
  font: "Latin Modern Sans",
  size: 8pt
)

// renders a header at the beginning
#cs.util.header("Example Subject", "Ulrich Barnstedt")

// if done before header, will also color that
#show strong: cs.sections.colored_emphasize

// add a sub-chapter
#include("example_chapter.typ")

// same chapter again to demonstrate auto-coloring
#include("example_chapter.typ")

