// # Terms. Termos.

#import "../packages.typ": quati-abnt.common.components.foreign_text, quati-abnt.common.components.get_term_in_list


// ## Definition. Definição.
#let terms_entries = (
  (
    key: "api",
    short: [API],
  ),
  (
    key: "ludii",
    short: [Ludii],
  ),
  (
    key: "volvelle",
    short: [Volvelle],
  ),
  (
    key: "ranking",
    short: foreign_text[ranking],
    plural: foreign_text[rankings],
  ),
  (
    key: "feedback",
    short: foreign_text[feedback],
  ),
  (
    key: "desktop",
    short: foreign_text[desktop],
  ),
  (
    key: "framework",
    short: foreign_text[framework],
  ),
  (
    key: "hex",
    short: foreign_text[Hex],
  ),
  (
    key: "connect_four",
    short: foreign_text[Connect Four],
  ),
)


// ## Access. Acesso.
#let get_term = (
  capitalize: false,
  field: "short",
  plural: false,
  term_key,
) => {
  get_term_in_list(
    capitalize: capitalize,
    field: field,
    plural: plural,
    terms_entries: terms_entries,
    term_key,
  )
}
