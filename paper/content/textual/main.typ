#import "../../components.typ": *
#import "../../packages.typ": *


= Introdução <seção:introdução>

O desenvolvimento de jogos de mesa envolve ciclos de concepção, prototipação, avaliação e refinamento.
Durante o #gls(
  "playtesting",
), as partidas são observadas para identificar como as regras e as interações se manifestam e orientar ajustes no protótipo.

Uma das finalidades dessas avaliações é investigar o balanceamento.
#cite_prose(
  <jaffe:2012:evaluating_competitive_game>,
) caracterizam essa etapa como o ajuste de um jogo funcional para que seja adequadamente complexo, justo entre os jogadores, e interessante na diversidade de ações.
Dessa forma, não existe uma única métrica que capture todos os aspectos.

O #gls(
  "playtesting",
) com pessoas fornece informações sobre as decisões e reações dos participantes, mas sua realização exige sessões e procedimentos de coleta manuais.
#cite_prose(
  <tan:2011:nondisruptive_practical_objective>,
) apontam que as técnicas de registro podem interferir na experiência de jogo, e nem sempre representam fielmente o #get_term(
  "feedback",
) dos jogadores.
Além disso, #cite_prose(
  <nelson:2011:game_metrics_players>,
) descreve estratégias para extrair métricas do próprio jogo, que diferem das medidas empíricas, mas podem complementá-las.

Uma alternativa é automatizar parte do processo com #gls("agente_de_jogo", plural: true).
Nesse sentido,
#cite_prose(
  <holmgard:2019:automated_playtesting_procedural>,
) apresentam personas procedurais que simulam diferentes estilos de jogatina, e permitem avaliar diferentes níveis de um jogo digital.

Em um estudo de caso com um jogo de tabuleiro analógico, #cite_prose(
  <goodman:2023:case_study_aiassisted>,
) utilizaram agentes em sucessivas iterações de desenvolvimento.
Os autores relatam que os resultados automatizados podem acelerar decisões de projeto quando coincidem com as observações humanas, mas ressaltam que a avaliação com pessoas continua importante e que a confiança na representatividade dos agentes permanece uma questão em aberto.

Esses trabalhos demonstram possibilidades de automatizar partidas e produzir evidências para a avaliação de jogos.
Para aplicar essa abordagem de forma sistemática, este trabalho apresenta o Volvelle: uma aplicação #get_term(
  "desktop",
) que permite estruturar projetos de desenvolvimento de jogos.
O usuário define protótipos, configura variantes de regras, e executa simulações de sessões de #gls("playtesting").
Em cada uma, ele define os participantes, agentes e limites.
Ao final, pode consultar os resultados por partida e agregados.

A execução dos jogos utiliza o projeto Ludii, um sistema geral que representa jogos por meio de #gls(
  "ludeme",
  plural: true,
).
Esses são conceitos reutilizáveis de alto nível que permitem descrever regras de forma concisa #cite_prose(
  <piette:2020:ludii_ludemic_general>,
).

A questão de pesquisa que orienta o trabalho é: como apoiar autores na avaliação de jogos de mesa por meio de partidas automatizadas com agentes artificiais?
O objetivo é desenvolver um ambiente computacional para automatizar o #gls(
  "playtesting",
) desses jogos e apoiar a análise dos resultados.
Nesta etapa, o escopo está restrito a jogos de mesa baseados em turnos e de #gls("informação_perfeita").


= Fundamentação teórica <seção:fundamentação>

= Material e métodos <seção:métodos>

= Resultados <seção:resultados>

= Considerações finais <seção:considerações>
