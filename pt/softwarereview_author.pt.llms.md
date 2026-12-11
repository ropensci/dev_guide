# 6  Guia para Autores

Este guia conciso apresenta o processo de revisão de software por pares, para você como autor de um pacote.

## 6.1 Planejando uma Submissão (ou uma Consulta de Pré-Submissão)

### 6.1.1 Escopo

- Consulte nossas [políticas de uso](softwarereview_policies.pt.llms.md) para ver se o seu pacote atende aos nossos critérios e se encaixa em nossa coleção, não se sobrepondo a outros pacotes já existentes.
  - Caso não tenha certeza se um pacote atende aos nossos critérios, sinta-se à vontade para abrir uma *issue* no GitHub como uma consulta de pré-submissão para perguntar se o pacote é apropriado.
  - [Exemplo de resposta a sobreposição](https://github.com/ropensci/software-review/issues/199#issuecomment-375358362). Também considere adicionar alguns pontos sobre pacotes semelhantes ao seu na sua [documentação do pacote](pkg_building.pt.llms.md#docs-general).
- O software estatístico deve atender aos requisitos adicionais detalhados em nosso [*Guia de software estatístico*](https://stats-devguide.ropensci.org/).
  - O software estatístico também *deve* começar com uma consulta pré-submissão.

### 6.1.2 Ciclo de vida

- Não envie vários pacotes ao mesmo tempo: solicitamos que você espere até que um pacote seja aprovado antes de enviar outro.
- Você pretende manter o seu pacote por pelo menos 2 anos ou ser capaz de identificar uma nova pessoa para mantê-lo?
- Considere o melhor momento de desenvolvimento do seu pacote para enviar sua submissão. Seu pacote deve estar suficientemente maduro para que os revisores possam analisar todos os aspectos essenciais, mas tenha em mente que revisões podem resultar em grandes alterações.
  - Sugerimos enfaticamente que você envie seu pacote para análise *antes de* publicá-lo no CRAN ou antes de enviá-lo para publicação como artigo em um periódico. O *feedback* da revisão pode resultar em grandes aprimoramentos e atualizações do seu pacote, incluindo renomeações e alterações de funções.
  - Não envie seu pacote para revisão enquanto este ou o manuscrito associado também estiver sendo revisado em outro local, pois isso pode resultar em solicitações conflitantes de alterações.
- Considere também o tempo e o esforço necessários para responder às revisões: pense na sua disponibilidade ou na de seus colaboradores nas próximas semanas e meses após o envio da submissão. Observe que os revisores são voluntários e pedimos que você respeite o tempo e o esforço deles, respondendo de maneira oportuna e respeitosa.
- Se você usa [distintivos do repostatus.org](https://www.repostatus.org/) (o que recomendamos), envie uma submissão quando você estiver pronto para receber um distintivo tipo *Active* (ativo) em vez de *WIP* (*Work in progress*, trabalho em andamento) . Da mesma forma, se você usa [distintivos do *lifecycle*](https://lifecycle.r-lib.org) o envio da submissão deverá ocorrer quando o pacote for *Stable* (estável).
- Você não deve fazer nenhuma alteração no seu pacote enquanto ele estiver em análise, para que todas as pessoas revisoras estejam avaliando o mesmo software. Não envie seu pacote até que ele esteja em uma versão estável!
- Seu pacote continuará a evoluir após a revisão. O capítulo sobre *Evolução do pacote* [fornece mais orientações sobre este tópico](maintenance_evolution.pt.llms.md).

### 6.1.3 Uso de ferramentas de IA generativa

- O uso de ferramentas de IA generativa é aceitável em pacotes enviados para a revisão por pares, conforme descrito em [nossa postagem inicial no blog](https://ropensci.org/blog/2026/02/26/ropensci-ai-policy/).
- Conforme estabelecido em [nossas políticas gerais](softwarereview_policies.pt.llms.md#policies-ai), exigimos que todos as pessoas autoras que enviam trabalhos forneçam detalhes sobre qualquer uso de ferramentas de IA generativa na documentação do pacote, geralmente em arquivos README ou em guias de contribuição.
  - Descrições mais detalhadas sobre o uso de ferramentas de IA ou decisões de projeto também podem ser apresentadas em documentos separados; nesse caso, devem ser vinculadas diretamente a partir do arquivo README ou do guia de contribuição.
  - Um exemplo é [o pacote `HydraR`](https://apaf-bioinformatics.github.io/HydraR/#%20robot-use-of-generative-ai), que fornece um link no README principal para os arquivos [agents.md](https://apaf-bioinformatics.github.io/HydraR/agents.html) e [DESIGN.md](https://apaf-bioinformatics.github.io/HydraR/DESIGN.html).
- Uma regra geral é que, quanto maior for o uso de ferramentas de IA generativa em um pacote, mais esperaremos que o uso dessas ferramentas seja documentado dentro do próprio software.
- Sugerimos o uso de ferramentas de IA de forma que as decisões que orientam os processos de desenvolvimento e os resultados sejam registradas dentro do próprio software.
  - Exemplos dessas ferramentas vão desde o [“spec-kit” do GitHub para desenvolvimento orientado por especificações](https://github.com/github/spec-kit) até a [nossa própria ferramenta experimental para documentar decisões de projeto de software](https://github.com/ropensci-review-tools/designlens).
  - Todas elas compartilham o padrão comum de produzir artefatos adicionais que documentam as decisões e os processos de desenvolvimento juntamente com o próprio software.

### 6.1.4 Documentação

- Para qualquer envio ou consulta de pré-submissão, o README do seu pacote deve fornecer informações suficientes sobre o pacote (objetivos, uso, pacotes semelhantes) para que os editores avaliem seu escopo sem precisar instalar o pacote. Melhor ainda, crie um website pkgdown para permitir uma avaliação mais detalhada da funcionalidade online.
  - No estágio de envio da submissão, todas as principais funções devem ser estáveis o suficiente para serem totalmente documentadas e testadas; o README deve apresentar uma base segura para o pacote.
  - Seu arquivo README deve assegurar-se em explicar a funcionalidade e os objetivos do seu pacote, presumindo que os leitores tenham pouco ou nenhum conhecimento do domínio. Todos os termos técnicos, inclusive as referências a outros softwares, devem ser esclarecidos.
- Seu pacote continuará a evoluir após a revisão. O capítulo sobre *Evolução do pacote* [fornece mais orientações sobre este tópico](maintenance_evolution.pt.llms.md).

## 6.2 Preparando para Submissão

### 6.2.1 Solicitação de ajuda

- Fique à vontade para fazer perguntas sobre o processo ou sobre seu pacote em específico no https://github.com/ropensci/software-review-meta/issues.

### 6.2.2 Diretrizes

- Leia e siga [nosso guia de estilo de pacotes](pkg_building.pt.llms.md) e nosso [guia de revisão](softwarereview_reviewer.pt.llms.md#preparereview), para garantir que seu pacote atenda aos nossos critérios de estilo e qualidade.

### 6.2.3 Verificações automáticas

- Todas as submissões são verificadas automaticamente pelo nosso [`pkgcheck`](https://docs.ropensci.org/pkgcheck/) para garantir que os pacotes sigam as nossas diretrizes. Espera-se que todas as pessoas autoras tenham executado a [principal função do `pkgcheck`](https://docs.ropensci.org/pkgcheck/reference/pkgcheck.html) localmente para confirmar que o pacote está pronto para ser submetido. Como alternativa, uma maneira ainda mais fácil de garantir que um pacote está pronto para ser submetido é usando [a função `pkgcheck` do GitHub Action](https://github.com/ropensci-review-tools/pkgcheck-action), conforme descrito em [nossa postagem no blog](https://ropensci.org/blog/2022/02/01/pkgcheck-action/).
- Se o seu pacote exigir dependências incomuns de sistema (consulte [*Guia de pacotes*](pkg_building.pt.llms.md#pkgdependencies)) para que a *GitHub Action* seja aprovada, envie um *pull request* adicionando-as ao [nosso arquivo Dockerfile](https://github.com/ropensci-review-tools/pkgcheck/blob/main/Dockerfile). Consulte [esta vinheta `pkgcheck`](https://docs.ropensci.org/pkgcheck/articles/environment.html) para obter detalhes sobre o nosso ambiente de verificação e como modificá-lo para ajudar o seu pacote a passar nas verificações.
- Se houver algum aspecto do `pkgcheck` no qual seu o pacote não possa ser aprovado, explique os motivos no seu modelo de submissão.

### 6.2.4 Manuscrito de acompanhamento (opcional)

Se você pretende enviar um manuscrito de acompanhamento para seu o pacote, a rOpenSci tem uma parceria de colaboração com os periódicos \[Journal of Open-Source Software\] (https://joss.theoj.org/) e \[Methods in Ecology and Evolution\] (https://besjournals.onlinelibrary.wiley.com/journal/2041210X):

- Para enviar um pacote ao Journal of Open-Source Software (JOSS), não o envie para consideração do JOSS até que o processo de revisão do rOpenSci tenha terminado: se o seu pacote for considerado dentro do escopo pelos editores do JOSS, apenas o artigo curto que o acompanha será revisado (não o software que terá sido revisado extensivamente pelo rOpenSci até aquele momento). Nem todos os pacotes da rOpenSci atenderão aos critérios do JOSS.
- Para uma submissão ao Methods in Ecology and Evolution (MEE), envie-a ao MEE somente depois que as revisoras e revisores da rOpenSci tiverem enviado suas revisões, antes ou depois de o pacote ter sido aceito. A colaboração de revisão com a MEE foi apresentada em uma [postagem de blog](https://ropensci.org/blog/2017/11/29/review-collaboration-mee/). O tipo de artigo relevante para a MEE é [*Applications*](https://besjournals.onlinelibrary.wiley.com/hub/journal/2041210X/features/applicationpapers) para obter mais detalhes.

## 6.3 O Processo de Submissão

- Um software é enviado/submetido para revisão através da [abertura de uma nova *issue*](https://github.com/ropensci/software-review/issues/new/choose) no repositório de revisão do software, sendo preenchido o modelo sugerido.
- O modelo sugerido começa com uma seção que inclui diversas variáveis no estilo HTML (`<!---variável--->`). Elas são usadas pelo nosso `ropensci-review-bot` e devem ser deixadas nos seus respectivos lugares, com valores preenchidos entre os pontos de início e fim indicados, assim:

``` bash
<!---variável--->insira valor aqui<!---variável-fim>
```

- A comunicação entre autores, revisores e editores ocorrerá primeiramente no GitHub para que o tópico de revisão possa servir como um registro completo da revisão. Você pode optar por entrar em contato com o editor por e-mail ou Slack se for necessária uma consulta particular (por exemplo, perguntar como responder a uma pergunta de um revisor). Não entre em contato com os revisores fora do tópico (*thread* do GitHub) sem perguntar a eles de antemão se eles concordam com isso.
- Ao submeter um pacote, certifique-se de que suas notificações do GitHub estão ativadas para que você não perca qualquer comentário relacionado a sua submissão.
- Os pacotes são verificados automaticamente no momento de submissão pelo [nosso `pkgcheck`](https://docs.ropensci.org/pkgcheck), que confirma se um pacote está ou não pronto para ser revisado.
- Os pacotes submetidos podem ser hospedados na ramificação principal/padrão ou em qualquer outra ramificação não padrão. Neste último caso, é recomendável, mas não obrigatório, enviar o pacote por meio de uma ramificação dedicada tipo `ropensci-software-review`.
- Para envios em ramificações (*branches*) que não sejam a padrão, o URL indicado em “Repository” no modelo de envio deve ser o URL completo da ramificação de revisão, como por exemplo: `https://github.com/my/repo/tree/ropensci-software-review`.

## 6.4 O Processo de Revisão

- A pessoa [editora](https://ropensci.org/software-review/#editors) analisará sua a submissão em até 5 dias úteis e responderá ao longo das próximas etapas. Ela poderá atribuir o pacote a revisores(as), solicitar que ele seja atualizado para atender aos critérios mínimos antes da revisão ou rejeitá-lo devido à falta de adequação ou sobreposição.
- Se o seu pacote atender aos critérios mínimos, o(a) editor(a) designará de 1 a 3 revisores(as). As pessoas revisoras serão solicitadas a fornecer revisões como comentários sobre a sua *issue* dentro de 3 semanas.
- Enquanto o seu pacote estiver em análise, por favor, não faça nenhuma alteração, exceto correções de emergência. Afinal, os(as) revisores(as) precisam analisar a versão mais recente (a melhor até o momento) do seu software e essa versão não deve sofrer alterações.
- Exceto no caso de correções urgentes (ex. vulnerabilidades de segurança ou erros que coloquem em risco a permanência do pacote no CRAN), por favor, aguarde até que ambas as revisões estejam concluídas e, em seguida, faça as alterações simultaneamente.
- Pedimos que você responda aos comentários dos revisores em até 2 semanas após o envio da última revisão, mas você pode fazer atualizações no seu pacote ou responder a qualquer momento. A sua resposta deve incluir um link para a versão atualizada da [NEWS.md](maintenance_releases.pt.llms.md#news) do seu pacote. Aqui está um [exemplo de resposta de autor](https://github.com/ropensci/software-review/issues/160#issuecomment-355043656). Quando a sua resposta for enviada, [submeta-a utilizando o bot](bot_cheatsheet.pt.llms.md#submit-response-to-reviewers). Se os revisores [usarem prefixos](softwarereview_reviewer.pt.llms.md#prefixing) antes dos seus comentários, por exemplo, ml01, ml02, use-os também em sua resposta.
- Incentivamos as pessoas autoras e revisoras a utilizarem os comentários da issue para manter o diálogo sempre que necessário. Não é preciso limitar a discussão ao ciclo formal de revisão e respostas. Consulte a seção [guia de revisão](softwarereview_reviewer.pt.llms.md) para obter mais detalhes.
- Frequentemente, mudanças no pacote podem alterar os resultados automatizados [das verificações `pkgcheck`](https://docs.ropensci.org/pkgcheck). Para avaliar isso, autores podem solicitar uma nova verificação do pacote com o comando `@ropensci-review-bot check package`.
- Notifique-nos imediatamente se você não puder mais manter o seu pacote ou responder às revisões. Nestes casos, se espera que você retire a submissão ou que encontre mantenedores alternativos para o pacote. Você também pode discutir questões de manutenção na área de trabalho da rOpenSci no Slack.
- Assim que seu pacote for aprovado, forneceremos mais instruções sobre a transferência do seu repositório para o repositório da rOpenSci.

Nosso [código de conduta](softwarereview_policies.pt.llms.md#code-of-conduct) é obrigatório para todos os envolvidos em nosso processo de revisão.
