
// --------- column layout with separators ---------

#let cols_with_separator(
    cols,
    page_margin: (x: 7mm, y: 6mm),
    col_gutter: 3.5mm,
    separator_stroke: 0.5pt + gray,
    body,
) = {
    let sep = align(
        center, 
        line(angle: 90deg, length: 102%, stroke: separator_stroke)
    )
    let bg_lines = pad(
        ..page_margin,
        grid(
            columns: (1fr,) + (col_gutter, 1fr) * (cols - 1),
            rows: 100%,
            ..(([],) + (sep, []) * (cols - 1)),
        )
    )

    set columns(gutter: col_gutter)
    set page(
        columns: cols,
        margin: page_margin,
        background: bg_lines,
    )

    body
}


// --------- spacing --------- 

#let compact_content(body) = {
    set par(spacing: 0.9em)
    set list(indent: 1em)
    set enum(indent: 1em)

    show math.equation.where(block: true): set block(
        above: 0.8em, 
        below: 0.8em
    )

    body
}

