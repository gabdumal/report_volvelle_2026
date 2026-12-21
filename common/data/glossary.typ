// # Glossary. Glossário.

#import "../components.typ": *

#let abbreviations_entries = (
  (
    key: "ia",
    short: "IA",
    long: "Inteligência Artificial",
  ),
  (
    key: "ggp",
    short: "GGP",
    long: foreign_text[General Game Playing],
    description: [Abordagem em que um sistema recebe a descrição formal de um jogo e pode jogá-lo sem uma implementação específica para aquele jogo.],
  ),
  (
    key: "gdl",
    short: "GDL",
    long: foreign_text[Game Description Language],
    description: [Linguagem formal utilizada para descrever regras e dinâmica de jogos em sistemas de jogos gerais.],
  ),
  (
    key: "mcts",
    short: "MCTS",
    long: foreign_text[Monte Carlo Tree Search],
    description: [Método de busca que estima decisões por meio da expansão de uma árvore e de simulações a partir dos estados visitados.],
  ),
  (
    key: "uct",
    short: "UCT",
    long: foreign_text[Upper Confidence Bounds applied to Trees],
    description: [Algoritmo que utiliza limites superiores de confiança para orientar a seleção de ramos durante a busca em árvore.],
  ),
)


#let glossary_entries = (
  (
    key: "playtesting",
    short: foreign_text[playtesting],
    custom: "teste de jogabilidade",
    description: [Processo de executar e observar partidas para avaliar regras, interações e características de um jogo durante seu desenvolvimento.],
  ),
  (
    key: "jogo_baseado_em_turnos",
    short: "jogo baseado em turnos",
    plural: "jogos baseados em turnos",
    custom: foreign_text[turn-based game],
    description: [Jogo em que as decisões dos participantes são organizadas em turnos.],
  ),
  (
    key: "agente_de_jogo",
    short: "agente de jogo",
    plural: "agentes de jogo",
    custom: foreign_text[game-playing agent],
    description: [Sistema computacional que seleciona ações em um jogo a partir do estado e das informações disponibilizadas pelo ambiente.],
  ),
  (
    key: "informação_perfeita",
    short: "informação perfeita",
    custom: foreign_text[perfect information],
    description: [Propriedade de um jogo em que, a cada decisão, o jogador conhece o estado completo do jogo e o histórico relevante de ações.],
  ),
  (
    key: "informação_imperfeita",
    short: "informação imperfeita",
    custom: foreign_text[imperfect information],
    description: [Característica de jogos em que algum jogador não observa integralmente o estado ou as informações relevantes no momento de decidir, como ocorre com cartas ocultas.],
  ),
  (
    key: "informação_completa",
    short: "informação completa",
    custom: foreign_text[complete information],
    description: [Propriedade em que os participantes conhecem as características relevantes do jogo, como regras e funções de recompensa.
      Não implica que o estado atual seja integralmente observável.],
  ),
  (
    key: "bandido_multiarmado",
    short: "bandido multiarmado",
    plural: "bandidos multiarmados",
    custom: foreign_text[multi-armed bandit],
    description: [Problema de decisão sequencial em que se selecionam alternativas com recompensas incertas, equilibrando exploração e aproveitamento.],
  ),
  (
    key: "ludeme",
    short: foreign_text[ludeme],
    plural: foreign_text[ludemes],
    description: [Conceito de alto nível e reutilizável utilizado pelo Ludii para representar componentes, regras ou mecânicas de jogos.],
  ),
  (
    key: "rollout",
    short: foreign_text[rollout],
    plural: foreign_text[rollouts],
    description: [Simulação de uma sequência de ações a partir de um estado do jogo, utilizada para estimar o resultado de uma decisão durante a busca.],
  ),
)


#let symbols_entries = ()


#let glossaries_entries = (
  ..abbreviations_entries,
  ..glossary_entries,
  ..symbols_entries,
)
