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
), que fornecem informações diferentes daquelas obtidas diretamente com os participantes.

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
) compartilhada, componentes reutilizáveis e recursos de registro e análise, como espaço de ações e fator de ramificação.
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
O estudo indica que as simulações podem acelerar decisões quando corroboram observações humanas, mas não substituem a avaliação de aspectos subjetivos da experiência.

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

O objetivo geral é desenvolver o Volvelle, uma aplicação #get_term(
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
); (3) permitir a configuração de experimentos para cada protótipo, incluindo #gls(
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
) e armazenar seus resultados e históricos; e (5) disponibilizar dados individuais e agregados que apoiem a inspeção e a comparação dos protótipos.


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
  link: false,
) e suas execuções segue a do projeto #get_term(
  "ludii",
), incluindo #gls("partida"), #gls("estado_do_jogo"), #gls("turno"), #gls("jogada") e #gls(
  "ação",
) #cite(<piette:2025:ludii_game_logic_guide>).
No Volvelle, cada #gls("protótipo") representa uma descrição estruturada dos elementos de um #gls(
  "jogo",
  link: false,
), enquanto as execuções realizadas são registradas como #gls("partida", plural: true, link: false).

O escopo deste trabalho compreende #gls("jogo", plural: true, link: false) de mesa com #gls(
  "informação_perfeita",
) e em que os #gls("participante", plural: true) competem em alternância de #gls("turno", plural: true, link: false).
#gls("jogo", capitalize: true, plural: true, link: false) de #gls("informação_imperfeita"), como aqueles em que os #gls(
  "participante",
  plural: true,
  link: false,
) mantêm cartas privadas, não foram contemplados no desenvolvimento nem nos testes apresentados.

== Linguagem específica de domínio e escolha do #get_term("ludii")

#cite_prose(
  <mernik:2005:when_how_develop>,
) discutem como linguagens especializadas podem oferecer construções mais expressivas e adequadas aos conceitos de um domínio.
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

Para o Volvelle, selecionamos a linguagem do projeto #get_term("ludii") #cite(<piette:2020:ludii_ludemic_general>).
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



= Resultados <seção:resultados>


= Considerações finais <seção:considerações>
