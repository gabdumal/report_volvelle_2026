#import "../../components.typ": *
#import "../../packages.typ": *


= Introdução <seção:introdução>

O desenvolvimento de #gls(
  "jogo",
  plural: true,
) de mesa envolve ciclos de concepção, prototipação, avaliação e refinamento.
Durante o #gls("playtesting"), as #gls(
  "partida",
  plural: true,
) são observadas para identificar como as regras produzem diferentes interações e resultados.
Uma finalidade dessas avaliações é investigar o balanceamento.
#cite_prose(
  <jaffe:2012:evaluating_competitive_game>,
) caracterizam essa etapa como o ajuste das regras para alcançar profundidade estratégica, justiça e interesse.
Como essas dimensões não são reduzidas a uma única medida, os autores precisam formular questões específicas e repetir #gls(
  "partida",
  plural: true,
  link: false,
) para observar os efeitos de cada alteração, o que torna o processo demorado.

O #gls("playtesting", link: false) com pessoas permite observar comportamentos e reações dos #gls(
  "participante",
  plural: true,
), mas depende da organização de sessões e de procedimentos de coleta e interpretação.
No contexto de #gls("jogo", plural: true, link: false) digitais, #cite_prose(
  <tan:2011:nondisruptive_practical_objective>,
) apontam que os métodos convencionais podem interferir na experiência, demandar trabalho manual e nem sempre representar fielmente o #get_term(
  "feedback",
) dos jogadores.
Como complemento, #cite_prose(<nelson:2011:game_metrics_players>) discute a extração de métricas do próprio #gls(
  "jogo",
  link: false,
), que fornecem informações diferentes daquelas obtidas diretamente com os #gls(
  "participante",
  plural: true,
  link: false,
).

Trabalhos anteriores investigam diferentes formas de automatizar partes desse processo.
Em #gls("jogo", plural: true, link: false) digitais, #cite_prose(
  <zook:2014:automatic_playtesting_active_learning>,
) formulam o ajuste de parâmetros como um problema de aprendizado ativo, buscando selecionar configurações promissoras e reduzir a quantidade de sessões humanas necessárias.
#cite_prose(<holmgard:2019:automated_playtesting_procedural>) utilizam #gls(
  "mcts",
) com heurísticas evoluídas para construir personas procedurais que representam diferentes estilos de #gls(
  "jogo",
  link: false,
).
No domínio dos #gls("jogo", plural: true, link: false) de mesa, #cite_prose(<silva:2017:ai_as_evaluator>) empregam #gls(
  "agente_de_jogo",
  plural: true,
) para simular #gls(
  "partida",
  plural: true,
  link: false,
) de #foreign_text[Ticket to Ride] e analisar configurações de tabuleiro, identificando tendências estratégicas e situações não previstas durante o desenvolvimento.

Um trabalho particularmente próximo é o #foreign_text[Tabletop Games Framework] (TAG), apresentado por #cite_prose(
  <gaina:2020:tag_tabletop_games_framework>,
).
O #get_term("framework") oferece uma estrutura comum para #gls("jogo", plural: true, link: false) de mesa e #gls(
  "agente_de_jogo",
  plural: true,
  link: false,
), uma #get_term(
  "api",
) compartilhada, componentes reutilizáveis e recursos de registro e análise, como espaço de #gls(
  "ação",
  plural: true,
) e fator de ramificação.
Contudo, para incorporar #gls("jogo", plural: true, link: false) que ainda não fazem parte do #get_term(
  "framework",
), é necessário implementar sua lógica em Java, utilizando as estruturas oferecidas pelo TAG.

#cite_prose(
  <goodman:2023:case_study_aiassisted>,
) demonstram uma aplicação dessa abordagem no desenvolvimento de um #gls(
  "jogo",
  link: false,
) de tabuleiro analógico: a cada iteração das regras, executaram mil #gls(
  "partida",
  plural: true,
  link: false,
) com #gls(
  "agente_de_jogo",
  plural: true,
  link: false,
) baseados em busca em árvore e produziram métricas para questões definidas com o autor do #gls("jogo", link: false).
Os resultados foram comparados com sessões de #gls("playtesting", link: false) com pessoas.
O estudo indica que as #gls(
  "simulação",
  plural: true,
) podem acelerar decisões quando corroboram observações humanas, mas não substituem a avaliação de aspectos subjetivos da experiência.

Esses trabalhos demonstram que #gls("agente_de_jogo", plural: true, link: false) podem executar #gls(
  "partida",
  plural: true,
  link: false,
) repetidamente e produzir dados úteis à avaliação de #gls("jogo", plural: true, link: false).
Nesse sentido, formulamos a seguinte questão de pesquisa: como apoiar autores na avaliação de diferentes #gls(
  "protótipo",
  plural: true,
) de um mesmo #gls("jogo", link: false) de mesa por meio da configuração, execução e análise de #gls(
  "partida",
  plural: true,
  link: false,
) automatizadas com #gls("agente_de_jogo", plural: true, link: false)?
Adotamos como hipóteses de trabalho que a organização dos #gls(
  "protótipo",
  plural: true,
  link: false,
) em um mesmo projeto e a configuração explícita dos experimentos podem reduzir o esforço manual necessário para repetir avaliações sob condições definidas; e que o registro de resultados individuais e agregados fornece evidências quantitativas que apoiam a comparação entre #gls(
  "protótipo",
  plural: true,
  link: false,
).

O objetivo geral é desenvolver o #get_term("volvelle"), uma aplicação #get_term(
  "desktop",
) para organizar e apoiar a comparação de #gls("protótipo", plural: true, link: false) de #gls(
  "jogo",
  plural: true,
  link: false,
) de mesa por meio do #gls("playtesting", link: false) automatizado.
Para isso, estabelecemos os seguintes objetivos específicos: (1) organizar projetos que agrupem diferentes #gls(
  "protótipo",
  plural: true,
  link: false,
) de um mesmo #gls("jogo", link: false); (2) integrar um mecanismo de descrição e execução de #gls(
  "jogo",
  plural: true,
  link: false,
); (3) permitir a configuração de experimentos para cada #gls("protótipo", link: false), incluindo #gls(
  "participante",
  plural: true,
  link: false,
), #gls("agente_de_jogo", plural: true, link: false) e quantidade de #gls(
  "partida",
  plural: true,
  link: false,
); (4) coordenar a execução das #gls(
  "partida",
  plural: true,
  link: false,
) e armazenar seus resultados e históricos; e (5) disponibilizar dados individuais e agregados que apoiem a inspeção e a comparação dos #gls(
  "protótipo",
  plural: true,
  link: false,
).


= Materiais e método <seção:método>

Este trabalho foi conduzido por meio do desenvolvimento de um artefato computacional.
O método compreendeu a delimitação do domínio de #gls(
  "jogo",
  plural: true,
  link: false,
), a escolha de uma forma de descrição das regras, a modelagem das entidades de projeto e experimento, a implementação da execução automatizada e a definição dos dados registrados para as #gls(
  "partida",
  plural: true,
  link: false,
).

== Representação de #glossarium.gls-plural("jogo") e delimitação do domínio

A terminologia adotada para descrever os #gls(
  "jogo",
  plural: true,
) e suas execuções segue a do projeto #get_term(
  "ludii",
), incluindo #gls("partida"), #gls("estado_do_jogo"), #gls("turno"), #gls("jogada") e #gls(
  "ação",
) #cite(<piette:2025:ludii_game_logic_guide>).
//
No #get_term("volvelle"), cada #gls(
  "protótipo",
) representa uma descrição estruturada dos elementos de um #gls(
  "jogo",
  link: false,
), enquanto as execuções realizadas são registradas como #gls("partida", plural: true, link: false).

O escopo deste trabalho compreende #gls("jogo", plural: true, link: false) de mesa com #gls(
  "informação_perfeita",
) e em que os #gls("participante", plural: true) competem em alternância de #gls(
  "turno",
  plural: true,
  link: false,
).
#gls("jogo", capitalize: true, plural: true, link: false) de #gls("informação_imperfeita"), como aqueles em que os #gls(
  "participante",
  plural: true,
  link: false,
) mantêm cartas privadas, não foram contemplados no desenvolvimento nem nos testes apresentados.

== Linguagem específica de domínio e escolha do #get_term("ludii")

#cite_prose(
  <mernik:2005:when_how_develop>,
) discutem como uma #gls("dsl") pode oferecer construções mais expressivas e adequadas aos conceitos de um domínio.
//
No caso dos #gls(
  "jogo",
  plural: true,
  link: false,
) de mesa, estamos interessados em permitir aos autores descreverem seus #gls(
  "protótipo",
  plural: true,
  link: false,
) em alto nível de abstração, sem requerer conhecimento de linguagens de programação.
//
Em outra abordagem, o projeto TAG #cite(
  <gaina:2020:tag_tabletop_games_framework>,
) fornece classes e interfaces reutilizáveis, mas requer a implementação da lógica de cada #gls(
  "jogo",
  link: false,
) em Java.

Para o #get_term("volvelle"), selecionamos a linguagem do projeto #get_term("ludii") #cite(
  <piette:2020:ludii_ludemic_general>,
).
Seu sistema utiliza uma abordagem baseada em #gls(
  "ludeme",
  plural: true,
), o que permite estruturar conceitos do domínio hierarquicamente.
Dessa forma, o autor descreve seus #gls(
  "protótipo",
  plural: true,
  link: false,
) em arquivos do tipo `.lud`.
Então, eles são submetidos ao mesmo mecanismo de execução da biblioteca, o que facilita manter a comparabilidade, e evita reimplementar toda a lógica a cada comparação.

Um projeto reúne #gls("protótipo", plural: true, link: false) de um mesmo #gls("jogo", link: false) em desenvolvimento.
Cada um armazena metadados próprios e sua descrição #get_term("ludii").
Essa organização permite manter versões distintas do projeto sob um mesmo contexto de desenvolvimento.
Um #gls(
  "protótipo",
  plural: true,
  link: false,
) também pode declarar opções de regras alternativas --- como tabuleiros maiores para jogar com mais #gls(
  "participante",
  plural: true,
  link: false,
) ---, as quais são salvas como variantes.

== Configuração e execução de #glossarium.gls-plural("simulação")

O usuário seleciona uma variante na qual deseja realizar o #gls("playtesting").
Então, configura essa #gls(
  "simulação",
) com a quantidade de #gls(
  "partida",
  plural: true,
  link: false,
) solicitadas e com os #gls(
  "agente_de_jogo",
  plural: true,
) que atuarão como cada #gls("participante", link: false), além de outros limites opcionais.

O #get_term("volvelle") distingue os conceitos de #gls("participante") e de #gls("papel_do_jogador").
Isso é necessário porque alguns #gls(
  "jogo",
  plural: true,
  link: false,
) implementam regras que alteram o #gls(
  "participante",
  link: false,
) que controla determinado papel --- como o #get_term(
  "hex",
), em que o segundo jogador pode aceitar a abertura da #gls(
  "partida",
  link: false,
), ou trocar o controle das peças com o oponente.

A aplicação foi implementada como um sistema #get_term("desktop") com Tauri, React e TypeScript.
A camada em Rust concentra as regras de domínio, a persistência em SQLite, o agendamento das #gls(
  "simulação",
  plural: true,
  link: false,
) e a supervisão do processo de execução.
Um processo auxiliar em Kotlin/JVM integra o #get_term("ludii") e executa uma #gls(
  "partida",
  link: false,
) individual por solicitação.

As #gls(
  "simulação",
  plural: true,
  link: false,
) são organizadas em uma fila global, sendo uma processada por vez.
Dentro da #gls("simulação", link: false) ativa, #gls(
  "partida",
  plural: true,
  link: false,
) independentes podem ser executadas concorrentemente conforme o limite configurado para a máquina.
O usuário pode pausar e cancelar a execução, o que ocorre de forma cooperativa com o #get_term(
  "ludii",
), de forma a preservar os registros já executados.

== Dados registrados e comparação entre #glossarium.gls-plural("protótipo")

Para cada #gls("partida", link: false), o sistema armazena:
//
a quantidade de vitórias e a posição no #get_term("ranking") de cada #gls(
  "papel_do_jogador",
  link: false,
) e #gls("participante", link: false);
//
os mapeamentos entre essas entidades; e
//
o tempo total gasto por cada #gls(
  "participante",
  link: false,
) para selecionar suas #gls("jogada", plural: true, link: false).
//
O histórico das #gls(
  "jogada",
  plural: true,
  link: false,
) também é preservado em formato serializado, sendo derivadas as quantidades de #gls(
  "turno",
  plural: true,
  link: false,
) e de #gls(
  "ação",
  plural: true,
  link: false,
).

No nível agregado da #gls(
  "simulação",
  link: false,
), esses registros permitem analisar a quantidade de vitórias e de primeiros lugares por #gls(
  "participante",
  link: false,
) e por #gls(
  "papel_do_jogador",
  link: false,
), além de seus #get_term("ranking", plural: true) médios e a duração média de uma #gls(
  "partida",
  link: false,
) em segundos e em #gls(
  "turno",
  plural: true,
  link: false,
).


= Resultados <seção:resultados>

Os resultados parciais obtidos neste trabalho abrangem a criação da plataforma #get_term(
  "volvelle",
), que dispõe de interface responsiva para diferentes tamanhos de tela, desde dispositivos móveis até televisores, além de contar com princípios de acessibilidade que permitem seu uso com ferramentas assistivas, como leitores de tela.
Ademais, por meio dela, foram realizados experimentos preliminares, que visam a coletar dados dos #gls(
  "jogo",
  plural: true,
  link: false,
) #get_term(
  "hex",
) e #get_term("connect_four") e analisá-los conforme suas características conhecidas na literatura.

== Interface de organização dos projetos e #glossarium.gls-plural("protótipo")

A interface inicial apresenta os projetos cadastrados e permite acessar os #gls(
  "protótipo",
  plural: true,
  link: false,
) associados a cada um.
Ao selecionar um projeto, o usuário consulta seus dados e a lista de #gls(
  "protótipo",
  plural: true,
  link: false,
), podendo abrir suas descrições e configurações.
A @figura:interface_projetos apresenta essas duas telas para o projeto #get_term("hex").

#describe_figure(
  // placement: auto,
  sticky: true,
)[
  #subpar.super(
    label: <figura:interface_projetos>,
    caption: [Interfaces de listagem de projetos e de gerenciamento de #glossarium.gls-plural("protótipo")],
    block()[
      #grid(
        columns: (1fr, 1fr),
        grid.cell()[
          #figure(
            caption: [Listagem de projetos cadastrados],
            image("../../assets/images/results_interface_projects.webp", width: 100%),
          ) <figura:listagem_projetos>
        ],
        grid.cell()[
          #figure(
            caption: [Detalhes do projeto #get_term("hex")],
            image("../../assets/images/results_interface_project_hex.webp", width: 100%),
          ) <figura:detalhes_projeto_hex>
        ],
      )
    ],
  )
]

Ao abrir um #gls("protótipo", link: false), a aplicação apresenta sua descrição do #get_term(
  "ludii",
) e permite consultar as variantes disponíveis.
A tela de descrição expõe o conteúdo do arquivo `.lud`, enquanto a tela de variantes apresenta as opções de regras suportadas e os valores possíveis para cada uma.
No exemplo do #get_term(
  "hex",
), essas opções incluem o tamanho do tabuleiro, a regra de troca e a condição de término, como mostram as @figura:interface_descricao_prototipo e @figura:interface_prototipo_variantes.

#describe_figure(
  // placement: auto,
  sticky: true,
)[
  #figure(
    caption: [Descrição do #gls("protótipo", link: false) #get_term("hex") e configuração das variantes disponíveis],
    image("../../assets/images/results_interface_prototype.webp", width: 100%),
  ) <figura:interface_descricao_prototipo>
]

#describe_figure(
  // placement: auto,
  sticky: true,
)[
  #figure(
    caption: [Tela de gerenciamento das variantes e opções de regras do #gls("protótipo", link: false) #get_term(
        "hex",
      )],
    image("../../assets/images/results_interface_variants.webp", width: 100%),
  ) <figura:interface_prototipo_variantes>
]

== Configuração e acompanhamento das #glossarium.gls-plural("simulação")

A partir de uma variante, o usuário cria uma #gls("simulação", link: false), informa a quantidade de #gls(
  "partida",
  plural: true,
  link: false,
) e associa #gls("agente_de_jogo", plural: true, link: false) aos #gls("participante", plural: true, link: false).
A tela da variante reúne as #gls("simulação", plural: true, link: false) criadas, seus estados e a quantidade de #gls(
  "partida",
  plural: true,
  link: false,
) solicitadas, como mostra a @figura:lista_simulacoes.

#describe_figure(
  // placement: auto,
  sticky: true,
)[
  #figure(
    caption: [#glossarium.gls-plural("simulação") associadas à variante selecionada],
    image("../../assets/images/results_interface_variant_simulations.webp", width: 100%),
  ) <figura:lista_simulacoes>
]

Ao abrir uma #gls(
  "simulação",
  link: false,
), a aplicação apresenta sua configuração, o progresso e a distribuição das #gls(
  "partida",
  plural: true,
  link: false,
) entre os estados de execução.
A @figura:progresso_simulacao apresenta o acompanhamento de uma execução concluída, com a quantidade de #gls(
  "partida",
  plural: true,
  link: false,
) resolvidas, os estados de execução, a configuração selecionada e as estratégias associadas aos #gls(
  "participante",
  plural: true,
  link: false,
).

#describe_figure(
  // placement: auto,
  sticky: true,
)[
  #figure(
    caption: [Progresso e configuração da #gls("simulação", link: false) #foreign_text["Fourth"]],
    image("../../assets/images/results_interface_simulation_progress.webp", width: 100%),
  ) <figura:progresso_simulacao>
]

A #gls("simulação", link: false) foi configurada para executar 500 #gls(
  "partida",
  plural: true,
  link: false,
) do #get_term(
  "hex",
), com tabuleiro 11×11, regra de troca ativada e término padrão.
//
A tela registra as 500 #gls(
  "partida",
  plural: true,
  link: false,
) como concluídas e exibe as estratégias atribuídas aos #gls(
  "participante",
  plural: true,
  link: false,
) sob o rótulo #foreign_text["Ludii AI"].
//
Esse rótulo não designa um algoritmo único:
o #get_term(
  "ludii",
) seleciona automaticamente a estratégia que apresentou melhor desempenho para cada #gls(
  "jogo",
  link: false,
) em seus experimentos, considerando um limite de um segundo por #gls("jogada", link: false) #cite(
  <soemers:2022:ludii_user_guide>,
).
//
Na versão 1.3.14 utilizada, os metadados do #get_term(
  "hex",
) selecionam MC-GRAVE, enquanto os do #get_term("connect_four") selecionam UCT.
//
Assim, os resultados apresentados foram produzidos por estratégias diferentes, escolhidas pelo próprio #get_term(
  "ludii",
) para cada #gls("jogo", link: false).

== Inspeção de #glossarium.gls-plural("partida") individuais

Além dos resultados agregados, o #get_term(
  "volvelle",
) permite abrir uma #gls("partida", link: false) específica e consultar seu resultado, a associação entre #gls(
  "participante",
  plural: true,
  link: false,
) e #gls("papel_do_jogador", plural: true, link: false) no início e no término, e o histórico das #gls(
  "jogada",
  plural: true,
  link: false,
).
A @figura:inspecao_partida_hex apresenta o quinto resultado da #gls(
  "simulação",
  link: false,
) nomeada #foreign_text["Fourth"] do #gls("jogo", link: false) #get_term(
  "hex",
).

#describe_figure(
  // placement: auto,
  sticky: true,
)[
  #subpar.super(
    label: <figura:inspecao_partida_hex>,
    caption: [Detalhes de uma #gls("partida", link: false) de #get_term("hex") e registro da troca de #gls(
        "papel_do_jogador",
        plural: true,
        link: false,
      )],
    block()[
      #grid(
        columns: (1fr,),
        grid.cell()[
          #figure(
            caption: [Associação dos #gls("participante", plural: true, link: false) aos #gls(
                "papel_do_jogador",
                plural: true,
                link: false,
              ) no início e no término da #gls("partida", link: false)],
            image("../../assets/images/results_interface_trial_mapping.webp", width: 100%),
          ) <figura:mapeamento_participantes_papeis>
        ],
        grid.cell()[
          #figure(
            caption: [Histórico das primeiras #gls("jogada", plural: true, link: false), incluindo a #gls(
                "ação",
                link: false,
              ) #foreign_text[Swap]],
            image("../../assets/images/results_interface_trial_swap.webp", width: 100%),
          ) <figura:historico_troca_papeis>
        ],
      )
    ],
  )
]

Nessa #gls("partida", link: false), o #gls("participante", link: false) 1 iniciou associado ao #gls(
  "papel_do_jogador",
  link: false,
) #foreign_text["Player 1"] e terminou associado ao #foreign_text["Player 2"]; o #gls(
  "participante",
  link: false,
) 2 iniciou como #foreign_text["Player 2"] e terminou como #foreign_text["Player 1"].
//
O histórico registra que, após a primeira #gls("jogada", link: false), o #gls(
  "participante",
  link: false,
) 2 executou a #gls("ação", link: false) #foreign_text[Swap], que inverteu a associação entre #gls(
  "participante",
  plural: true,
  link: false,
) e #gls("papel_do_jogador", plural: true, link: false).
//
O exemplo mostra por que o sistema armazena essas duas perspectivas separadamente: o resultado de um #gls(
  "participante",
  link: false,
) não pode ser interpretado apenas pelo #gls("papel_do_jogador", link: false) que ocupou no início da #gls(
  "partida",
  link: false,
).

== Resultados agregados do #get_term("hex")

A #gls("simulação", link: false) #foreign_text["Fourth"] do #get_term(
  "hex",
) foi concluída com 500 #gls("partida", plural: true, link: false), sem falhas.
A @figura:resultados_hex apresenta os resultados agregados por #gls("participante", link: false) e por #gls(
  "papel_do_jogador",
  link: false,
).
Na perspectiva dos #gls("participante", plural: true, link: false), foram registradas 239 vitórias para o #gls(
  "participante",
  link: false,
) 1 (47,8%) e 261 para o #gls("participante", link: false) 2 (52,2%); os #get_term(
  "ranking",
  plural: true,
) médios foram, respectivamente, 1,52 e 1,48.
Na perspectiva dos #gls(
  "papel_do_jogador",
  plural: true,
  link: false,
), #foreign_text["Player 1"] obteve 280 vitórias (56%) e #foreign_text["Player 2"] obteve 220 (44%), com #get_term(
  "ranking",
  plural: true,
) médios de 1,44 e 1,56.

#describe_figure(
  // placement: auto,
  sticky: true,
)[
  #figure(
    caption: [Resultados agregados da #gls("simulação", link: false) #foreign_text["Fourth"] do #get_term(
        "hex",
      ), por #gls("participante", link: false) e por #gls("papel_do_jogador", link: false)],
    image("../../assets/images/results_hex_summary.webp", width: 100%),
  ) <figura:resultados_hex>
]

A diferença entre as duas perspectivas é relevante.
Embora os resultados por #gls(
  "papel_do_jogador",
  link: false,
) indiquem vantagem para #foreign_text["Player 1"], a distribuição por #gls(
  "participante",
  link: false,
) é mais próxima, com diferença de apenas 0,04 entre os #get_term(
  "ranking",
  plural: true,
) médios.
Esse resultado é compatível com a função da regra de troca, que permite ao segundo #gls(
  "participante",
  link: false,
) assumir o #gls("papel_do_jogador", link: false) associado à abertura.
De fato, essa regra tem o objetivo exato de tornar o #gls("jogo", link: false) mais justo entre os #gls(
  "participante",
  plural: true,
  link: false,
).
Entretanto, uma única #gls("simulação", link: false) com a regra ativada não demonstra que o #gls(
  "jogo",
  link: false,
) seja perfeitamente justo nem permite atribuir causalmente o equilíbrio observado à troca.

== Resultados agregados do #get_term("connect_four")

No #get_term("connect_four"), foram executadas 500 #gls(
  "partida",
  plural: true,
  link: false,
) com o tabuleiro padrão de sete colunas por seis linhas.
A @figura:resultados_connect_four apresenta 349 vitórias do #gls("participante", link: false) 1 (69,8%), 124 do #gls(
  "participante",
  link: false,
) 2 (24,8%) e 27 #gls("partida", plural: true, link: false) sem vencedor único (5,4%).
Os #get_term("ranking", plural: true) médios foram 1,27 e 1,73, respectivamente.
Como não há troca de #gls("papel_do_jogador", plural: true, link: false) nessa configuração, os resultados por #gls(
  "participante",
  link: false,
) coincidem com aqueles por #gls("papel_do_jogador", link: false).

#describe_figure(
  // placement: auto,
  sticky: true,
)[
  #figure(
    caption: [Resultados agregados da #gls("simulação", link: false) de #get_term("connect_four"), por #gls(
        "participante",
        link: false,
      ) e por #gls("papel_do_jogador", link: false)],
    image("../../assets/images/results_connect_four_summary.webp", width: 100%),
  ) <figura:resultados_connect_four>
]

A predominância de vitórias do primeiro #gls(
  "participante",
  link: false,
) é compatível com a vantagem conhecida de quem inicia no #get_term(
  "connect_four",
) padrão.
#cite_prose(
  <allis:1988:knowledge_based_connect_four>,
) demonstrou que, no tabuleiro 7×6, quem inicia pode forçar a vitória sob #gls("jogo", link: false) perfeito.
As #gls("partida", plural: true, link: false) executadas no #get_term(
  "volvelle",
), entretanto, não constituem essa demonstração: elas registram o desempenho dos #gls(
  "agente_de_jogo",
  plural: true,
  link: false,
) selecionados pelo #get_term(
  "ludii",
), que utiliza UCT para esse #gls("jogo", link: false).
Portanto, os resultados empíricos ilustram uma distribuição favorável à primeira posição, enquanto a garantia teórica decorre da análise matemática do trabalho.

= Considerações finais <seção:considerações>

Este trabalho deu os primeiros passos na investigação de como apoiar autores na avaliação de diferentes #gls(
  "protótipo",
  plural: true,
) de um mesmo #gls("jogo", link: false) de mesa por meio da configuração, execução e análise de #gls(
  "partida",
  plural: true,
  link: false,
) automatizadas com #gls("agente_de_jogo", plural: true, link: false).
Para responder a essa questão, desenvolvemos o #get_term("volvelle"), uma aplicação #get_term(
  "desktop",
) que organiza projetos e seus #gls("protótipo", plural: true, link: false), permite configurar e acompanhar #gls(
  "simulação",
  plural: true,
  link: false,
), coordena a execução das #gls(
  "partida",
  plural: true,
  link: false,
) e disponibiliza seus resultados individuais e agregados.

Os experimentos demonstraram o fluxo de trabalho oferecido pela aplicação, desde a organização de projetos e #gls(
  "protótipo",
  plural: true,
  link: false,
) até a inspeção de #gls("partida", plural: true, link: false) e a consulta dos resultados das #gls(
  "simulação",
  plural: true,
  link: false,
).
No #get_term("hex"), o registro da ação de troca e das associações entre #gls(
  "participante",
  plural: true,
  link: false,
) e #gls(
  "papel_do_jogador",
  plural: true,
  link: false,
) mostrou a utilidade de manter essas perspectivas separadas: os resultados foram próximos quando agregados por #gls(
  "participante",
  plural: true,
  link: false,
), mas apresentaram diferença maior por papel.
No #get_term("connect_four"), a distribuição de vitórias favoreceu quem iniciou as #gls(
  "partida",
  plural: true,
  link: false,
), em concordância com a vantagem do primeiro jogador conhecida para o jogo padrão.
Essas observações ilustram como os dados produzidos podem apoiar a análise, sem constituírem, isoladamente, uma demonstração de justiça ou de vantagem estratégica.

As hipóteses foram atendidas em graus diferentes.
A primeira previa que a organização dos #gls(
  "protótipo",
  plural: true,
  link: false,
) em projetos e a configuração explícita dos experimentos reduziriam o esforço manual necessário para repetir avaliações.
A implementação oferece recursos para centralizar essa organização e orquestrar execuções repetidas, mas não foi realizada uma comparação com um processo manual nem foi medido o esforço necessário em cada abordagem.
Por isso, a hipótese é apoiada pelas funcionalidades implementadas, mas não foi empiricamente confirmada.

A segunda hipótese previa que os registros individuais e agregados forneceriam evidências quantitativas para apoiar a comparação entre #gls(
  "protótipo",
  plural: true,
  link: false,
).
Os experimentos demonstraram a produção e a consulta desses dados e sua utilidade para interpretar diferentes perspectivas de uma #gls(
  "partida",
  link: false,
).
Entretanto, como cada projeto testado continha apenas um #gls(
  "protótipo",
  link: false,
), não foi realizada uma comparação direta entre #gls(
  "protótipo",
  plural: true,
  link: false,
) do mesmo #gls("jogo", link: false).
Assim, essa hipótese também foi apoiada parcialmente, mas sua aplicação ao objetivo central ainda precisa ser avaliada em experimentos com múltiplos #gls(
  "protótipo",
  plural: true,
  link: false,
) por projeto.
Em conjunto, o objetivo de desenvolver uma aplicação para organizar, executar e consultar experimentos foi atingido; contudo, a avaliação empírica de sua capacidade de comparar #gls(
  "protótipo",
  plural: true,
  link: false,
) permanece incompleta.

Os resultados devem ser interpretados considerando as limitações dos experimentos.
Foram avaliados apenas #gls(
  "jogo",
  plural: true,
  link: false,
) de informação perfeita e com alternância de turnos, em dois projetos e com uma única configuração de #gls(
  "protótipo",
  link: false,
) em cada um.
Cada #gls("simulação", link: false) solicitou 500 #gls(
  "partida",
  plural: true,
  link: false,
), mas não foram realizadas repetições independentes das mesmas condições nem uma análise estatística de incerteza.
Além disso, o rótulo #foreign_text["Ludii AI"] selecionou estratégias diferentes para os jogos --- MC-GRAVE para #get_term(
  "hex",
) e UCT para #get_term(
  "connect_four",
) ---, de modo que os resultados não devem ser interpretados como uma comparação de desempenho entre algoritmos.
As execuções também não controlaram explicitamente a semente aleatória, o que limita a reprodução exata dos resultados.
Por fim, as simulações não avaliam aspectos subjetivos da experiência de jogo, e não foi conduzido um estudo com autores de jogos para medir usabilidade ou redução do esforço manual.

Como trabalhos futuros, é necessário executar experimentos com dois ou mais #gls(
  "protótipo",
  plural: true,
  link: false,
) de um mesmo projeto, mantendo condições comparáveis para analisar diretamente as diferenças entre eles.
No caso do #get_term(
  "hex",
), também será importante comparar simulações equivalentes com a regra de troca ativada e desativada, para investigar sua contribuição para a distribuição dos resultados entre os #gls(
  "participante",
  plural: true,
  link: false,
).
Além disso, será importante repetir as #gls(
  "simulação",
  plural: true,
  link: false,
) sob condições controladas, registrar e permitir configurar sementes aleatórias, explicitar os limites computacionais das estratégias e incorporar análises estatísticas aos resultados agregados.
Contudo, essa proposta se torna difícil de aplicar, dado que exigiria modificar o código-fonte do #get_term(
  "ludii",
), o que viola a sua licença.
Outra frente consiste em ampliar o domínio de jogos suportados, incluindo jogos com informação imperfeita e modelos de movimentação simultânea, que não fazem parte da implementação avaliada.
Por fim, estudos com autores de jogos podem investigar a usabilidade da aplicação, a contribuição dos dados para decisões de projeto e a forma como o #gls(
  "playtesting",
  link: false,
) automatizado pode complementar sessões com pessoas.
