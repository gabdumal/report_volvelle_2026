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
      foreign_text[Volvelle]
    },
    subtitle: {
      foreign_text[A Platform for supporting Automated Playtesting]
    },
  )
}


// ## Abstract. Resumo.

// ### Abstract in main language. Resumo em língua principal.
#let abstract_in_main_language = {
  (
    keywords_title: "Palavras-chave",
    keywords: (
      [#glossarium.gls-short("playtesting") automatizado],
      [#glossarium.gls-plural("jogo") de mesa],
      [#glossarium.gls-plural("protótipo") de #glossarium.gls-plural("jogo")],
      glossarium.gls-plural("agente_de_jogo"),
    ),
    title: "Resumo",
    body: [
      Este trabalho apresenta o desenvolvimento do #get_term("volvelle"), uma aplicação #get_term(
        "desktop",
      ) para organizar e orquestrar experimentos de #gls("playtesting") automatizado de #gls(
        "jogo",
        plural: true,
      ) de mesa.
      A aplicação agrupa, em projetos, diferentes #gls("protótipo", plural: true) de um mesmo #gls(
        "jogo",
        link: false,
      ) e permite configurar #gls("simulação", plural: true), associar #gls("agente_de_jogo", plural: true) a #gls(
        "participante",
        plural: true,
      ), acompanhar a execução das #gls("partida", plural: true), e consultar seus resultados individuais e agregados.
      A implementação utiliza a #gls("dsl") do #get_term("ludii") para descrever e executar os #gls(
        "jogo",
        plural: true,
        link: false,
      ), e foi testada com #gls("jogo", plural: true, link: false) de #gls("informação_perfeita") e #gls(
        "turno",
        plural: true,
      ) alternados.
      Para demonstrar o fluxo de trabalho, foram executadas #gls("simulação", plural: true, link: false) de 500 #gls(
        "partida",
        plural: true,
        link: false,
      ) em cada um de dois projetos, referentes aos #gls("jogo", plural: true, link: false) #get_term(
        "hex",
      ) e #get_term("connect_four"), com as estratégias padrão recomendadas pelo #get_term("ludii") para cada #gls(
        "jogo",
        link: false,
      ).
      No #get_term("hex"), os #gls(
        "participante",
        plural: true,
        link: false,
      ) obtiveram 239 e 261 vitórias, respectivamente, com #get_term(
        "ranking",
        plural: true,
      ) médios de 1,52 e 1,48; por #gls("papel_do_jogador"), o primeiro papel obteve 56% das vitórias.
      No #get_term("connect_four"), o #gls("participante", link: false) que iniciou as #gls(
        "partida",
        plural: true,
        link: false,
      ) venceu 69,8% delas, enquanto o outro venceu 24,8%; 5,4% terminaram sem vencedor.
      Esse resultado é compatível com a vantagem matematicamente demonstrada para o primeiro jogador no jogo padrão.
      Os testes demonstraram os recursos de organização, execução e análise da aplicação, mas não incluíram a comparação direta entre protótipos de um mesmo projeto nem mensuraram a redução do esforço manual.
    ],
  )
}

// ### Abstract in foreign language. Resumo em língua estrangeira.
#let first_abstract_in_foreign_language = {
  (
    keywords_title: "Keywords",
    keywords: (
      "automated playtesting",
      "tabletop games",
      "game prototypes",
      "game-playing agents",
      "experiment orchestration",
    ),
    title: "Abstract",
    body: [
      #text(
        lang: "en",
        region: "us",
      )[
        This paper presents the development of Volvelle, a desktop application for organizing and orchestrating automated playtesting experiments for tabletop games.
        The application groups different prototypes of the same game into projects and allows users to configure simulations, assign game-playing agents to participants, monitor trial execution, and inspect individual and aggregated results.
        The implementation uses Ludii's domain-specific language to describe and execute games, and was tested with perfect-information, alternating-turn tabletop games.
        To demonstrate the workflow, we ran 500 trials in each of two projects, corresponding to Hex and Connect Four, using the default strategies recommended by Ludii for each game.
        In Hex, the participants recorded 239 and 261 wins, respectively, with mean rankings of 1.52 and 1.48; by player role, however, the first role accounted for 56% of wins.
        In Connect Four, the participant who started the trials won 69.8% of them, consistent with the mathematically established first-player advantage in the standard game.
        The tests demonstrated the application's project organization, simulation orchestration, and result analysis capabilities, but did not include direct comparisons between prototypes within the same project or measure reductions in manual effort.
      ]
    ],
  )
}

// ## List of abstracts. Lista de resumos.
// Include in this list all abstracts in the order they should appear.
// Inclua nessa lista todos os resumos da ordem em que eles devem aparecer.
#let abstracts = (
  abstract_in_main_language,
  first_abstract_in_foreign_language,
)


// ## Display. Exibição.

#include_opening(
  authors: authors,
  subtitle: subtitle,
  title_in_foreign_language: title_in_foreign_language,
  title: title,
)

#include_abstracts(abstracts: abstracts)
