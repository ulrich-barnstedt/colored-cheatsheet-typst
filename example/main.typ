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
// shorthand for landscape + 8pt Latin Modern Sans
// produces relatively readable cheatsheets
#show: cs.util.default_pagestyle

// use section colors for highlights
// will break the normal highlight, and while it does work for math, does not scale properly
// see: https://github.com/typst/typst/issues/2200
#show highlight: cs.sections.colored_highlight

// renders a header at the beginning
#cs.util.header("Example Subject", "Ulrich Barnstedt")

// if done before header, will also color that
// use the section color to underline all bold text
#show strong: cs.sections.colored_emphasize

// add a sub-chapter
#include("example_chapter.typ")

// same chapter again to demonstrate auto-coloring
#include("example_chapter.typ")

