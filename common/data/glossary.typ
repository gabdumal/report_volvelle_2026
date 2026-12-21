// # Glossary. Glossário.

#import "../components.typ": *

#let glossaries_entries = (
  (
    key: "dsl",
    short: "DSL",
    long: "linguagem específica de domínio",
    custom: foreign_text[Domain-Specific Language],
    description: [Em inglês, #foreign_text[Domain-Specific Language].
      Linguagem concebida para expressar conceitos e operações de um domínio de aplicação específico.],
  ),
  (
    key: "mcts",
    short: "MCTS",
    long: "busca em árvore de Monte Carlo",
    custom: foreign_text[Monte Carlo Tree Search],
    description: [Em inglês, #foreign_text[Monte Carlo Tree Search].
      Método de busca que explora uma árvore de estados e utiliza simulações para estimar o valor de jogadas.],
  ),
  (
    key: "playtesting",
    short: foreign_text[playtesting],
    custom: "teste de jogabilidade",
    description: [Em português, teste de jogabilidade.
      Processo de avaliação de um jogo por meio da observação e análise de partidas, com o propósito de examinar suas regras, mecânicas e resultados durante o desenvolvimento.],
  ),
  (
    key: "jogo",
    short: "jogo",
    plural: "jogos",
    custom: foreign_text[game],
    description: [Em inglês, #foreign_text[game].
      Descrição estática que reúne o nome, os jogadores, o modo de controle, os equipamentos e as regras necessários à execução de partidas.],
  ),
  (
    key: "partida",
    short: "partida",
    plural: "partidas",
    custom: foreign_text[trial],
    description: [Em inglês, #foreign_text[trial].
      Registro de uma execução particular de um jogo, do início ao término, que inclui o histórico de estados e jogadas e o resultado determinado.],
  ),
  (
    key: "estado_do_jogo",
    short: "estado do jogo",
    plural: "estados do jogo",
    custom: foreign_text[game state],
    description: [Em inglês, #foreign_text[game state].
      Conjunto das propriedades relevantes do jogo em determinado momento, sem incluir o histórico de jogadas que conduziu a esse estado.],
  ),
  (
    key: "turno",
    short: "turno",
    plural: "turnos",
    custom: foreign_text[turn],
    description: [Em inglês, #foreign_text[turn].
      Conjunto de uma ou mais jogadas realizadas consecutivamente pelo mesmo jogador antes que a vez passe a outro.],
  ),
  (
    key: "jogada",
    short: "jogada",
    plural: "jogadas",
    custom: foreign_text[move],
    description: [Em inglês, #foreign_text[move].
      Escolha realizada por um jogador entre as opções legais do estado atual.
      Reúne uma ou mais ações e pode incluir efeitos consequentes da escolha.],
  ),
  (
    key: "ação",
    short: "ação",
    plural: "ações",
    custom: foreign_text[action],
    description: [Em inglês, #foreign_text[action].
      Operação atômica que modifica uma propriedade do estado do jogo quando aplicada.
    ],
  ),
  (
    key: "informação_perfeita",
    short: "informação perfeita",
    description: [
      Propriedade de jogos em que, ao escolher uma jogada, cada jogador dispõe do estado atual e do histórico das jogadas anteriores.],
  ),
  (
    key: "informação_imperfeita",
    short: "informação imperfeita",
    description: [
      Propriedade de jogos em que parte das informações relevantes para escolher uma jogada não está disponível a todos os jogadores.],
  ),
  (
    key: "ludeme",
    short: foreign_text[ludeme],
    plural: foreign_text[ludemes],
    description: [Construção da linguagem do #get_term(
        "ludii",
      ) utilizada nas descrições dos componentes, funções e regras de um jogo.],
  ),
  (
    key: "protótipo",
    short: "protótipo",
    plural: "protótipos",
    description: [
      Versão de um jogo em desenvolvimento, representada por uma descrição própria de suas regras e mantida em um projeto para avaliação em relação a outras versões.],
  ),
  (
    key: "participante",
    short: "participante",
    plural: "participantes",
    description: [
      Ator considerado em um experimento, independente do papel que ocupa na estrutura do jogo.],
  ),
  (
    key: "agente_de_jogo",
    short: "agente de jogo",
    plural: "agentes de jogo",
    custom: foreign_text[game-playing agent],
    description: [Em inglês, #foreign_text[game-playing agent].
      Programa ou estratégia computacional que seleciona as jogadas de um participante durante uma partida.],
  ),
  (
    key: "papel_do_jogador",
    short: "papel do jogador",
    plural: "papéis dos jogadores",
    custom: foreign_text[player role],
    description: [Em inglês, #foreign_text[player role].
      Posição ou função prevista pelas regras do jogo, que identifica a perspectiva de um jogador durante a partida.],
  ),
  (
    key: "simulação",
    short: "simulação",
    plural: "simulações",
    description: [
      Configuração de um experimento para um protótipo e uma seleção de regras, com participantes, agentes e quantidade de partidas definidos.],
  ),
)
