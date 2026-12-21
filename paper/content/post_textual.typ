// # Post-textual elements. Elementos pós-textuais.
// NBR 6022:2018 5.3

#import "../components.typ": *
#import "../../common/data/glossary.typ": glossaries_entries
#import "../packages.typ": (
  quati-abnt.article.components.include_acknowledgements, quati-abnt.common.components.include_annex,
  quati-abnt.common.components.include_appendix, quati-abnt.common.components.include_glossary,
)


// ====================
// ## Glossary. Glossário.
// NBR 6022:2018 5.3.2

#include_glossary(
  disable_back_references: true,
  glossaries_entries,
)

// ====================

// ====================
// ## Appendixes. Apêndices.

#counter(heading).update(0)

// #include_appendix(
//   title: [Quod idem licet transferre in voluptatem, ut],
//   label: <anexo:quod>,
// )[
//   #lorem(50)
// ]

// ====================

// ====================
// ## Annexes. Anexos.

#counter(heading).update(0)

// #include_annex(
//   title: [Quod idem licet transferre in voluptatem, ut],
//   label: <anexo:quod>,
// )[
//   #lorem(50)
// ]

// ====================

// ====================
// ## AI usage. Uso de IA.

#heading(numbering: none)[Declaração de uso de Inteligência Artificial]

Durante o desenvolvimento do código, foi utilizado o ChatGPT (OpenAI, modelo GPT-6) como ferramenta de apoio à discussão de arquitetura e de implementação.
O código foi independentemente verificado e testado.
Na elaboração deste relatório, a ferramenta foi utilizada como apoio à busca preliminar de trabalhos relacionados, à delimitação da pesquisa e à elaboração e revisão de trechos textuais.
As sugestões foram avaliadas pelo autor, que é responsável pelas decisões de projeto, e pela verificação de informações e referências.

// ====================


// ====================
// ## Acknowledgments. Agradecimentos.
// NBR 6022:2018 5.3.5

#include_acknowledgements[
  Agradecemos à Fundação de Amparo à pesquisa do Estado de Minas Gerais (FAPEMIG) por prover bolsas de pesquisa que possibilitaram a realização deste trabalho.
]

// ====================
