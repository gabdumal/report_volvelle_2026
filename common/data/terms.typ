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
    key: "feedback",
    short: foreign_text[feedback],
    short_capitalized: foreign_text[Feedback],
    plural: foreign_text[feedbacks],
    plural_capitalized: foreign_text[Feedbacks],
  ),
  (
    key: "desktop",
    short: foreign_text[desktop],
    short_capitalized: foreign_text[Desktop],
    plural: foreign_text[desktops],
    plural_capitalized: foreign_text[Desktops],
  ),
  (
    key: "framework",
    short: foreign_text[framework],
    short_capitalized: foreign_text[Framework],
    plural: foreign_text[frameworks],
    plural_capitalized: foreign_text[Frameworks],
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
