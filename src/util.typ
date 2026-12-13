#import "@preview/datify:1.3.0"

#let header(subject, author, date_lang: "de") = [
    *#subject* #sym.dash #author
    #h(1fr)
    #text(
        fill: gray,
        datify.custom-date-format(datetime.today(), pattern: "short", lang: date_lang)
    )
]

#let default_pagestyle(body) = {
    set page(flipped: true)
    set text(
      font: "Latin Modern Sans",
      size: 8pt
    )

    body
}

