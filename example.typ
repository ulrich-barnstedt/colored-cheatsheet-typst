#import "cheatsheet.typ" as cs

#show: cs.layout.cols_with_separator.with(4)
#show: cs.layout.compact_content
#show: cs.sections.auto_color_headers

#set page(flipped: true)
#set text(
  font: "Latin Modern Sans",
  size: 8pt
)

#cs.u.header("AnaFI 26-27 CS", "Ulrich Barnstedt")

// if done before header, will also color that
#show strong: cs.sections.colored_emphasize

// helper for imports
#cs.u.chapter("example_chapter")

