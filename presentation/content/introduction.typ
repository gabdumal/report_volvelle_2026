#import "../packages.typ": *
#import "../components.typ": *
#import "../template.typ": *

#title_slide("Introdução") <capítulo:introdução>

== Playtesting de jogos de mesa

O desenvolvimento de #gls(
  "jogo_de_mesa",
  plural: true,
) é um processo iterativo de concepção, prototipação, avaliação e refinamento.

O #stress(gls(
  "playtesting",
  link: false,
)) permite observar como regras e interações se manifestam durante as partidas #cite(
  <backe:2025:playtesting_best_practices>,
) #footnote[
  #cite(<backe:2025:playtesting_best_practices>, form: "full")
].

#pagebreak()

== Da partida à evidência

A avaliação não se limita ao resultado das partidas.

- Em jogos digitais, métodos convencionais podem ser intrusivos e demandar trabalho manual #cite(
    <tan:2011:automated_playtesting>,
  ) #footnote[
    #cite(<tan:2011:automated_playtesting>, form: "full")
  ].
- Métricas podem complementar os resultados com informações extraídas do próprio jogo #cite(
    <nelson:2011:game_metrics_without_players>,
  ) #footnote[
    #cite(<nelson:2011:game_metrics_without_players>, form: "full")
  ].

#pagebreak()

== Playtesting automatizado

Um #gls("agente_de_jogo") baseado em #gls("ia") pode automatizar partidas sob condições definidas.

- Variar agentes e configurações.
- Repetir partidas em escala.
- Registrar resultados e históricos para análise.

#pagebreak()

== Delimitação

O escopo atual compreende #gls("jogo_de_mesa", plural: true) organizados em turnos e com #gls("informacao_perfeita").

A representação dos jogos utiliza o sistema geral Ludii, baseado em #gls("ludeme", plural: true) #cite(
  <piette:2020:ludii_general_game_system>,
) #footnote[
  #cite(<piette:2020:ludii_general_game_system>, form: "full")
].

#colbreak()

#copy_last_heading()

Jogos de #gls("informacao_imperfeita"), como jogos de cartas com mãos ocultas, estão fora desta etapa.

- Sua representação envolve estruturas como mãos, baralhos, embaralhamento e distribuição de cartas #cite(
    <verlaine:2025:introducing_card_games_ludii>,
  ) #footnote[
    #cite(<verlaine:2025:introducing_card_games_ludii>, form: "full")
  ].

#pagebreak()

#focus_slide(color: theme_color.negate())[
  #set text(30pt)
  == Questão de pesquisa
  Como apoiar autores na avaliação de jogos de mesa baseados em turnos e de informação perfeita por meio de partidas automatizadas com agentes artificiais e da análise dos dados produzidos?
]

#pagebreak()

== Objetivos

=== Objetivo geral

Desenvolver um ambiente computacional para automatizar o playtesting de jogos de mesa baseados em turnos e de informação perfeita, apoiando a análise dos resultados obtidos.

#colbreak()

#copy_last_heading()

=== Objetivos específicos

- Integrar um sistema geral de representação de jogos.
- Configurar variantes e agentes artificiais.
- Executar partidas sob condições controladas.
- Registrar resultados e históricos de jogadas.
- Disponibilizar métricas e visualizações para análise.

#pagebreak()
