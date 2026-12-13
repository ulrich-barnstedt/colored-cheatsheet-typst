
// pre-defined well-distinct colors
#let palette = (
    (hue: 255deg, fg_l: 46%, fg_c: 0.16, bg_c: 0.035),
    (hue: 26deg,  fg_l: 48%, fg_c: 0.16, bg_c: 0.035),
    (hue: 165deg, fg_l: 44%, fg_c: 0.12, bg_c: 0.035),
    (hue: 298deg, fg_l: 46%, fg_c: 0.16, bg_c: 0.035),
    (hue: 56deg,  fg_l: 48%, fg_c: 0.14, bg_c: 0.038),
    (hue: 215deg, fg_l: 45%, fg_c: 0.12, bg_c: 0.035),
    (hue: 346deg, fg_l: 46%, fg_c: 0.15, bg_c: 0.035),
    (hue: 142deg, fg_l: 43%, fg_c: 0.13, bg_c: 0.035),
)
#let get_theme(index) = {
    let c = palette.at(
        calc.rem(
            index - 1, palette.len()
        )
    )

    return (
        bg: oklch(95%, c.bg_c, c.hue),
        fg: oklch(c.fg_l, c.fg_c, c.hue)
    )
}

#let header_counter = counter("distinct_headers")

#let auto_color_headers(l1_size: 10pt, l2_size: 9pt, body) = {
    show heading.where(level: 1): it => {
        header_counter.step()

        context {
            let idx = header_counter.get().first()
            let theme = get_theme(idx)

            block(
                width: 100%,
                inset: (left: 4pt, y: 2pt),
                above: 11pt,
                below: 8pt,
                sticky: true,
                fill: theme.bg,
                stroke: (
                    bottom: 1pt + theme.fg
                ),
                {
                    text(
                        weight: "bold", 
                        size: l1_size,
                        top-edge: "ascender",
                        bottom-edge: "descender",
                        fill: theme.fg,
                        it.body
                    )
                    place(
                      bottom + left,
                      dx: -4pt,
                      dy: 3pt,
                      line(length: 40%, stroke: 2.5pt + theme.fg),
                    )
                }
            )
        }
    }

    show heading.where(level: 2): it => {
        context {
            let idx = calc.max(1, header_counter.get().first())
            let theme = get_theme(idx)

            block(
                width: 100%,
                inset: (bottom: 2pt),
                above: 8pt,
                below: 8pt,
                sticky: true,
                stroke: (bottom: 1pt + theme.fg),
                {
                    text(
                        weight: "bold", 
                        size: l2_size,
                        top-edge: "ascender",
                        bottom-edge: "descender",
                        fill: theme.fg,
                        it.body
                    )
                    place(
                      bottom + left,
                      dy: 3pt,
                      line(length: 25%, stroke: 2.5pt + theme.fg),
                    )
                }
            )
        }
    }

    body
}

#let colored_emphasize(body) = context {
    let theme = get_theme(
        header_counter.get().first()
    )
    
    underline(
        stroke: theme.fg,
        body
    )
}

#let colored_highlight(it) = context {
    let theme = get_theme(
        header_counter.get().first()
    )

    box(
        fill: theme.bg,
        inset: 0.2em,
        it.body
    )
}

