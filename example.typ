#import "@preview/datify:1.3.0"
#import "layout.typ"
#import "sections.typ"

#show: layout.cols_with_separator.with(4)
#show: layout.compact_content
#show: sections.auto_color_headers
// #show strong: sections.colored_emphasize

#set page(flipped: true)
#set text(
  font: "Latin Modern Sans",
  size: 8pt
)

#let chapter(name) = {
    import (name + ".typ") as content
    return content
}

// -----------------------------------------


*AnaFI 26-27 CS* #sym.dash Ulrich Barnstedt 
#h(1fr)
#text(
    fill: gray,
    datify.custom-date-format(datetime.today(), pattern: "short", lang: "de")
)


#chapter("1_mengen")

#chapter("2_reelle_zahlen_und_vektoren")

#chapter("3_folgen")


