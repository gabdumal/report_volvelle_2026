// # Article metadata. Metadados para artigo.
// This file contains metadata for an article.
// For the optional fields, you can leave them empty or comment the square brackets.

#import "../components.typ": *
#import "../packages.typ": *


// Main title — required.
// Título principal — obrigatório.

#let main_title = {
  get_term("volvelle")
}

// Subtitle — optional.
// Subtítulo — opcional.
#let subtitle = {
  [plataforma de apoio ao #foreign_text[playtesting] automatizado]
}


// Authors — required.
// Autores — obrigatório.
#let authors = (
  (
    first_name: [Gabriel],
    middle_name: [Dutra Almeida],
    last_name: [Malosto],
    gender: "m",
    curriculum: [
      Universidade Federal de Juiz de Fora, Mestrando em Ciência da Computação, PPGCC.
      E-mail: #link("mailto:professional@gabdumal.com").
    ],
  ),
)
