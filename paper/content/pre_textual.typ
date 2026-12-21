// # Pre-textual elements. Elementos pré-textuais.
// NBR 6022:2018 5.1

#import "../data/data.typ": authors, subtitle, title
#import "../components.typ": *
#import "../packages.typ": (
  glossarium, quati-abnt.article.components.include_abstracts, quati-abnt.article.components.include_opening,
  quati-abnt.common.components.print_title,
)


// ## Title in foreign language. Título em língua estrangeira.
#let title_in_foreign_language = {
  print_title(
    title: {
      // foreign_text[Writing guide]
    },
    subtitle: {
      // foreign_text[scientific paper]
    },
  )
}


// ## Abstract. Resumo.

// ### Abstract in main language. Resumo em língua principal.
#let abstract_in_main_language = {
  (
    keywords_title: "Palavras-chave",
    keywords: (
      glossarium.gls-short("playtesting"),
      [#glossarium.gls-short("jogo")s de mesa],
      glossarium.gls-short("agente_de_jogo"),
    ),
    title: "Resumo",
    body: [
      #lorem(50)
    ],
  )
}

// ### Abstract in foreign language. Resumo em língua estrangeira.
#let first_abstract_in_foreign_language = {
  (
    keywords_title: "Keywords",
    keywords: (
      "template",
      "paper",
      "ABNT",
      "Typst",
    ),
    title: "Abstract",
    body: [
      #text(
        lang: "en",
        region: "us",
      )[
      ]
    ],
  )
}

// ## List of abstracts. Lista de resumos.
// Include in this list all abstracts in the order they should appear.
// Inclua nessa lista todos os resumos da ordem em que eles devem aparecer.
#let abstracts = (
  abstract_in_main_language,
  // first_abstract_in_foreign_language,
)


// ## Display. Exibição.

#include_opening(
  authors: authors,
  subtitle: subtitle,
  // title_in_foreign_language: title_in_foreign_language,
  title: title,
)

#include_abstracts(abstracts: abstracts)
