// # Components. Componentes.

#import "../common/components.typ": *
#import "packages.typ": *
#import "data/data.typ": authors, date, subtitle, title
#import "style/style.typ": large_leading, larger_leading, leading, small_leading, theme_color

#let gls = glossarium.gls


// ## Page. Página.

#let cover_slide = [
  #counter(footnote).update(0)

  #set page(
    header: none,
    footer: none,
    foreground: none,
    margin: leading,
  )

  #grid(
    columns: (1fr, auto),
    align: (left, right),
    [
      #grid(
        columns: 1,
        rows: 2,
        row-gutter: leading,
        [
          #text(
            fill: theme_color,
            weight: "bold",
            heading(
              text(
                size: larger_leading,
                title,
              ),
            ),
          )],
        [
          #text(
            size: large_leading,
            subtitle,
          )
        ],
      )

      #date.display("[day]/[month]/[year]")

      #(
        authors
          .map(author => [#(
              (
                author.first_name,
                author.middle_name,
                author.last_name,
              )
                .filter(name => name != none)
                .join(" ")
            )#footnote(text(small_leading, author.curriculum))])
          .join(", ")
      )
    ],
    [
      #image(
        "assets/images/brasao_ufjf.png",
        width: 5cm,
      )
    ],
  )

  #counter(footnote).update(0)
  #pagebreak(weak: true)
]


#let focus_slide = (
  color: theme_color,
  it,
) => [
  #set page(
    header: none,
    footer: none,
    foreground: none,
    margin: leading,
    fill: color,
  )
  #set align(center + horizon)
  #set text(
    fill: white,
    weight: "black",
    size: larger_leading,
  )
  #it
  #pagebreak(weak: true)
]


#let title_slide = title => focus_slide[
  #show heading.where(level: 1): set text(
    weight: "black",
    size: larger_leading,
  )
  #heading(
    level: 1,
    title,
  )
]


// ## Highlight. Destaque.

#let stress = it => {
  text(fill: theme_color, strong(it))
}

#let copy_last_heading(level: 2) = context { hydra(level, display: (ctx, it) => it) }


// ## Equation. Equação.

#let not_numbered_equation = math.equation.with(block: true, numbering: none)
#let box_with_equation(x) = box[#not_numbered_equation[#x]]
#let bfrac(x, y) = math.frac(box_with_equation(x), box_with_equation(y))
