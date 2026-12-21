#import "../packages.typ": *
#import "../components.typ": *
#import "../template.typ": *

#title_slide("Fundamentação teórica") <capítulo:fundamentação_teórica>

== Jogos como sistemas formais

Um jogo pode ser descrito por seus elementos fundamentais:
- Estados possíveis e estado inicial.
- Ações disponíveis em cada estado.
- Regras de transição entre estados.
- Condições de término e resultados.

#cite_prose(
  <osborne:2004:introduction_game_theory>,
) apresenta a forma extensiva, na qual as decisões podem ser representadas por uma árvore cujos ramos correspondem às ações possíveis #footnote[
  #cite(<osborne:2004:introduction_game_theory>, form: "full")
].

#pagebreak()

== Jogos baseados em turnos

Em jogos sequenciais, as decisões ocorrem em uma ordem definida.

- Em #gls("jogo_baseado_em_turnos", plural: true), os participantes agem em momentos distintos.
- Em jogos simultâneos, as decisões são tomadas sem observação das escolhas simultâneas dos demais.

A organização em turnos não determina, por si só, o nível de informação disponível aos jogadores.

#pagebreak()

== Estruturas de informação

#align(
  center + horizon,

  table(
    columns: (auto, 1fr),
    align: (start, start),

    [*Propriedade*], [*Característica*],
    [#gls("informação_perfeita", capitalize: true)],
    [O jogador observa o estado relevante e o histórico de ações ao decidir.],

    [#gls("informação_imperfeita", capitalize: true)], [Parte das informações relevantes permanece oculta ao jogador.],
    [#gls("informação_completa", capitalize: true)],
    [Os participantes conhecem a estrutura do jogo, incluindo regras e recompensas.],
  ),
)

#colbreak()

#copy_last_heading()

Informação perfeita e informação completa não são conceitos equivalentes #cite(<osborne:2004:introduction_game_theory>).

Em jogos de cartas com mãos privadas, por exemplo, as regras podem ser conhecidas por todos, embora as cartas dos adversários não sejam observáveis.

#pagebreak()

== General Game Playing

#cite_prose(<genesereth:2005:general_game_playing>) descrevem o paradigma de #gls(
  "ggp",
), no qual sistemas recebem descrições formais e jogam diferentes jogos sem algoritmos específicos para cada jogo #footnote[
  #cite(<genesereth:2005:general_game_playing>, form: "full")
].

- Uma #gls("gdl") pode descrever regras e dinâmica do jogo.
- O sistema interpreta a descrição durante a execução.
- Os agentes selecionam ações permitidas pelo jogo.

#pagebreak()

== #get_term("ludii") e ludemes

O #get_term("ludii") é um sistema geral de jogos que representa regras por meio de #gls(
  "ludeme",
  plural: true,
): conceitos reutilizáveis de alto nível.

- Descrições concisas e compreensíveis.
- Composição de componentes, regras e mecânicas.
- Suporte à execução e à análise de diferentes jogos.

Essa representação fundamenta a abordagem de Volvelle para organizar protótipos e configurações de jogos #cite(
  <piette:2020:ludii_ludemic_general>,
).

#pagebreak()

== Agentes de jogo

Um #gls(
  "agente_de_jogo",
) seleciona uma ação a partir do estado observado e das ações legais disponibilizadas pelo ambiente.

- *Aleatório:* seleciona uma ação legal sem avaliação estratégica.
- *Baseado em busca:* estima consequências de ações por meio de exploração do espaço de estados.

O agente aleatório pode funcionar como referência para comparações com agentes mais elaborados.

#pagebreak()

== Busca em árvore de Monte Carlo

O método #gls("mcts") constrói incrementalmente uma árvore de busca e estima o valor de decisões por meio de simulações.

#grid(
  columns: (1fr, 1fr),
  gutter: leading,

  [*Seleção:*
    Escolha de um nó já explorado.],
  [*Expansão:*
    Inclusão de um novo estado na árvore.],

  [*Simulação:*
    Execução de #gls("rollout", plural: true) a partir do novo estado.],
  [*Retropropagação:*
    Atualização das estatísticas dos nós visitados.],
)
//
// As quatro etapas são repetidas até que o orçamento de busca seja atingido #cite(<browne:2012:mcts_survey>) #footnote[
//   #cite(<browne:2012:mcts_survey>, form: "full")
// ].

#pagebreak()

== Critério de seleção em árvore

O algoritmo #gls("uct") aplica critérios de #gls("bandido_multiarmado") à seleção de ramos da árvore #cite(
  <kocsis:2006:bandit_based_monte_carlo_planning>,
) #footnote[
  #cite(<kocsis:2006:bandit_based_monte_carlo_planning>, form: "full")
].

#[
  #set text(22pt)
  #not_numbered_equation(
    $ "UCT"_i = overline(X)_i + c sqrt(frac(ln N, n_i)) $,
  )
  - $overline(X)_i$: recompensa média do ramo.
  - $N$ e $n_i$: visitas ao nó-pai e ao ramo, respectivamente.
  - $c$: parâmetro que controla a exploração em relação ao aproveitamento.
]

#pagebreak()

== #gls("playtesting", capitalize: true) automatizado

Agentes artificiais permitem executar partidas repetidas sob configurações controladas.

- Comparar agentes e posições dos jogadores.
- Variar configurações de um mesmo jogo.
- Registrar resultados e trajetórias de jogo.

#cite_prose(<goodman:2023:case_study_aiassisted>) mostram que agentes artificiais podem complementar o #gls(
  "playtesting",
) com pessoas, mas não substituem a avaliação subjetiva da experiência dos jogadores.

#pagebreak()

== Métricas e análise de partidas

As métricas podem descrever diferentes dimensões das partidas:
- *Resultados:* vitórias, empates e colocações.
- *Progressão:* duração, turnos e quantidade de jogadas.
- *Agentes:* tempo de decisão e frequência de ações.

#cite_prose(
  <nelson:2011:game_metrics_players>,
) distingue métricas extraídas do próprio artefato daquelas coletadas empiricamente durante partidas.
A análise de dados de jogos organiza a coleta e interpretação dessas evidências #cite(
  <drachen:2013:game_analytics_basics>,
) #footnote[
  #cite(<drachen:2013:game_analytics_basics>, form: "full")
].

#colbreak()

#copy_last_heading()

O histórico de jogadas também permite investigar padrões de comportamento:

- Frequência de ações por jogador.
- Coocorrência de ações em uma mesma partida.
- Transições e sequências recorrentes.

Essas análises dependem de registros que preservem a ação, o jogador e o contexto em que ela ocorreu.
