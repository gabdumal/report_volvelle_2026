// # Terms. Termos.

#import "../packages.typ": quati-abnt.common.components.foreign_text, quati-abnt.common.components.get_term_in_list


// ## Definition. Definição.
#let terms_entries = (
  (
    key: "api",
    short: [API],
  ),
  (
    key: "software",
    short: foreign_text[software],
    short_capitalized: foreign_text[Software],
    plural: foreign_text[softwares],
    plural_capitalized: foreign_text[Softwares],
  ),
  (
    key: "dataset",
    short: foreign_text[dataset],
    short_capitalized: foreign_text[Dataset],
    plural: foreign_text[datasets],
    plural_capitalized: foreign_text[Datasets],
  ),
  (
    key: "benchmark",
    short: foreign_text[benchmark],
    short_capitalized: foreign_text[Benchmark],
    plural: foreign_text[benchmarks],
    plural_capitalized: foreign_text[Benchmarks],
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
