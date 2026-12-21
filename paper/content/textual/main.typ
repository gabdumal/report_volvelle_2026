#import "../../components.typ": *
#import "../../packages.typ": *


= Introdução <seção:introdução>

O desenvolvimento de jogos de mesa envolve ciclos de concepção, prototipação, avaliação e refinamento.
Durante o #gls(
  "playtesting",
), as partidas são observadas para identificar como as regras se manifestam e orientar ajustes no protótipo.
Uma finalidade dessas avaliações é investigar o balanceamento, que #cite_prose(
  <jaffe:2012:evaluating_competitive_game>,
) caracterizam como o ajuste de um jogo para que apresente profundidade estratégica, justiça e interesse.
Como essas dimensões não se reduzem a uma única métrica, é necessário formular questões específicas e repetir partidas para observar os efeitos das alterações, tornando o processo demorado.

O #gls(
  "playtesting",
) com pessoas permite observar decisões e reações dos participantes, mas depende de sessões e de procedimentos de coleta e interpretação.
Em jogos digitais, #cite_prose(
  <tan:2011:nondisruptive_practical_objective>,
) discutem como técnicas de registro podem interferir na experiência e nem sempre representar fielmente o #get_term(
  "feedback",
) dos jogadores.
Como complemento, #cite_prose(
  <nelson:2011:game_metrics_players>,
) descreve métricas extraídas do próprio jogo, que oferecem informações diferentes daquelas obtidas diretamente com os participantes.

Trabalhos anteriores abordam diferentes partes desse processo.
Em jogos digitais, #cite_prose(
  <zook:2014:automatic_playtesting_active_learning>,
) formulam a seleção de parâmetros como um problema de aprendizado ativo, buscando reduzir a quantidade de sessões humanas necessárias para atingir objetivos de projeto.
Já #cite_prose(
  <holmgard:2019:automated_playtesting_procedural>,
) empregam personas procedurais baseadas em busca em árvore para representar diferentes estilos de jogo.
No domínio dos jogos de mesa, #cite_prose(
  <silva:2017:ai_as_evaluator>,
) utilizam agentes para simular partidas de #foreign_text[Ticket to Ride] e analisar variantes de tabuleiro, identificando tendências estratégicas e situações não previstas nas regras.

Um trabalho próximo é o #foreign_text[Tabletop Games Framework] (TAG), apresentado por #cite_prose(
  <gaina:2020:tag_tabletop_games_framework>,
).
Ele reúne jogos de mesa, #gls("agente_de_jogo", plural: true) e ferramentas de desenvolvimento sob uma #get_term(
  "api",
) comum.
Também oferece componentes reutilizáveis, recursos de prototipação e métricas como: o espaço de ações, o fator de ramificação, e a duração das partidas.
Contudo, incluir um novo jogo exige implementar sua lógica em Java usando as estruturas do framework.

#cite_prose(
  <goodman:2023:case_study_aiassisted>,
) demonstram o uso do TAG no desenvolvimento de um jogo de tabuleiro analógico.
A cada iteração das regras, os autores executaram mil partidas com agentes baseados em busca em árvore e geraram métricas para questões definidas com o autor do jogo, comparando os resultados com sessões de #gls(
  "playtesting",
) com pessoas.
O estudo mostra que as simulações podem revelar tendências e situações que merecem atenção e acelerar decisões quando corroboram observações humanas.
Contudo, os agentes não avaliam aspectos subjetivos, como clareza e experiência de jogo, e não substituem a participação humana.

Esses trabalhos demonstram que a execução de partidas com agentes e a análise automatizada dos resultados já são possíveis, inclusive em jogos de mesa.
O problema que abordamos é, portanto, oferecer uma aplicação dedicada à organização de protótipos utilizando uma linguagem geral de descrição de jogos.
Sobre esses, viabilizamos a configuração de experimentos e a consulta dos dados produzidos.

A questão de pesquisa é: como apoiar autores na configuração, execução e análise de experimentos de #gls(
  "playtesting",
) automatizado de jogos de mesa baseados em turnos e de informação perfeita?
Partimos das hipóteses de que: sistematizar a configuração e a execução das partidas pode reduzir a coordenação manual necessária para organizar e repetir experimentos sob condições explicitamente definidas; e que disponibilizar resultados individuais e agregados oferece evidências quantitativas úteis para comparar protótipos de um jogo.

O objetivo geral é desenvolver o Volvelle: uma aplicação #get_term(
  "desktop",
) para apoiar autores na configuração, execução e análise de experimentos de #gls(
  "playtesting",
) automatizado, fornecendo dados para a análise do balanceamento de protótipos.
Os objetivos específicos são: (i) organizar projetos, protótipos e variantes de regras; (ii) integrar um mecanismo de representação e execução de jogos; (iii) permitir configurar experimentos com diferentes participantes, agentes e quantidades de partidas; (iv) coordenar a execução e armazenar os resultados e históricos das partidas; e (v) disponibilizar resultados individuais e agregados para inspeção e comparação.
Nesta etapa, o escopo está restrito a jogos de mesa baseados em turnos e de #gls("informação_perfeita").
Não se pretende desenvolver novos algoritmos de IA, ajustar regras automaticamente ou validar a equivalência entre os resultados automatizados e o #gls(
  "playtesting",
) humano.

= Fundamentação teórica <seção:fundamentação>


= Material e métodos <seção:métodos>

Para representar e executar os protótipos, foi adotado o Ludii, sistema geral de jogos que descreve regras e mecânicas por meio de #gls(
  "ludeme",
  plural: true,
), conceitos reutilizáveis de alto nível #cite_prose(<piette:2020:ludii_ludemic_general>).
Nesta implementação, as definições dos jogos são carregadas em arquivos `.lud`, e o Ludii fornece o mecanismo de interpretação e execução das partidas.
Essa escolha constitui um componente da implementação do Volvelle, não o objeto central da contribuição: a aplicação é responsável por organizar protótipos e variantes, configurar e coordenar as simulações e armazenar os resultados.


= Resultados <seção:resultados>


= Considerações finais <seção:considerações>
