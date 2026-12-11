# 7  Guia para revisores

Obrigado por aceitar revisar um pacote para a rOpenSci! Estamos ansiosos para que sua perspectiva única e sua experiência contribuam para o pacote que está em análise. Este capítulo consiste em nossas diretrizes para [preparar](#preparereview), [enviar](#submitreview) e [acompanhar](#followupreviewer) a sua revisão.

Você pode entrar em contato com o(a) editor(a) responsável pela submissão para esclarecer qualquer dúvida que tenha sobre o processo ou sobre a sua revisão.

Tente ao máximo concluir sua avaliação em até 3 semanas após o aceite da solicitação de avaliação. Nós vamos lembrar os(as) revisores(as) das datas de vencimento, tanto futuras quanto passadas. Os(as) editores(as) podem designar revisores(as) adicionais ou alternativos se uma revisão estiver muito atrasada.

**A comunidade da rOpenSci é o nosso melhor patrimônio. Nosso objetivo é que as revisões sejam abertas, colaborativas e focadas na melhoria da qualidade do software. Seja respeitoso e gentil! Consulte o nosso guia para revisores e também o \[código de conduta\] (https://ropensci.org/code-of-conduct/) para obter mais informações.**

*Se você usar nossos processos, guias, listas de verificação, etc., ao revisar um software em outra plataforma, por favor, notifique os envolvidos (e.g., editores(as) de periódicos, estudantes ou equipes de revisão interna de código) que esses processos, padrões e materiais são provenientes da rOpenSci, e nos informe em nosso \[fórum público\] (https://ropensci.org/usecases) ou em \[particular por e-mail\] (https://ropensci.org/contact/).*

## 7.1 Se voluntariando como revisor(a)

Obrigado pelo seu desejo de participar como revisor(a) da revisão por pares de software da rOpenSci!

Convidamos qualquer pessoa que esteja lendo isto a preencher nosso [formulário de voluntariado](https://ropensci.org/software-reviewer) a qualquer momento. Se você já aceitou o convite de realizar uma revisão, assim que for designado(a) para uma *issue* de revisão, nosso bot também fornecerá o link e solicitará automaticamente que você preencha o formulário.

Se você encontrar alguma submissão que seja particularmente relevante para seus interesses, envie um e-mail para `info@ropensci.org`, incluindo o nome do pacote, a URL da *issue* que corresponde a este envio e o nome do(a) editor(a) responsável. No entanto, lembre-se de que o(a) editor(a) é responsável por indicar os(as) potenciais revisores(as), sendo possível que outras pessoas já tenham sido convidadas. Pedimos que não se candidate a todas as submissões e também evite se voluntariar diretamente pela interface do GitHub.

Para saber outras maneiras de contribuir, consulte o [Guia de contribuição da rOpenSci](https://contributing.ropensci.org/).

## 7.2 Preparando a sua revisão

As revisões devem ser baseadas na versão mais recente da *branch* `main` no GitHub, a menos que os(as) autores(as) do pacote indiquem o contrário. Todos os envios criam um relatório detalhado, gerado pelo nosso pacote [`pkgcheck`](https://docs.ropensci.org/pkgcheck/), sobre a estrutura e a funcionalidade do pacote enviado. Se o pacote tiver sido alterado substancialmente desde as últimas verificações, você pode solicitar uma nova verificação com o comando `@ropensci-review-bot check package`. Observe que, ao instalar o pacote para revisá-lo, você deve se certificar de que todas as dependências estão disponíveis em sua máquina (por exemplo, você pode executar `pak::pak()` para isso).

### 7.2.1 Diretrizes gerais

Para revisar um pacote, comece copiando nosso [modelo de revisão](reviewtemplate.pt.llms.md) ou o [modelo de revisão para software estatístico](https://stats-devguide.ropensci.org/pkgreview.html#pkgrev-template). Esses modelos devem ser usados como listas de verificação de alto nível para guiar a estrutura da revisão inicial.

#### 7.2.1.1 Lista de verificação

Além de marcar os critérios mínimos na checklist, pedimos que você forneça comentários gerais abordando os seguintes pontos:

- O pacote está de acordo com os requisitos do [Guia de pacotes da rOpenSci](pkg_building.pt.llms.md)?
- Há melhorias que poderiam ser feitas no estilo e nos padrões de código? Por exemplo, as funções precisam ser divididas em funções auxiliares menores e o papel de cada função auxiliar está claro?
- Há duplicação de código no pacote que deveria ser reduzida?
- Existem funções no R básico ou na dependência leve que fornecem a mesma interface que algumas funções auxiliares no pacote?
- Há melhorias na interface do usuário que poderiam ser feitas?
- Existem melhorias de desempenho que podem ser feitas?
- A documentação (instruções de instalação, *vignettes*, exemplos e demonstrações) é clara e suficiente? O princípio de *vários pontos de entrada* está sendo usado? Ou seja, a documentação leva em conta o fato de que qualquer parte da documentação pode ser o primeiro encontro do usuário com o pacote e/ou com as ferramentas e os dados que ele contém?
- As funções e os argumentos foram nomeados para trabalharem juntos e formarem uma API de programação comum e lógica que seja fácil de ler e de autocompletar?
- Seria possível simplificar a estrutura do pacote para facilitar a compreensão e a contribuição de outras pessoas?
- Se você tiver seus próprios dados/problemas relevantes, analise-os com o pacote. Você pode acabar encontrando casos de uso extremos nos quais o autor não pensou.

Alguns elementos de nossa lista de verificação são inspirados no \[guia de revisão de código da Mozilla\] (https://mozillascience.github.io/codeReview/review.html).

#### 7.2.1.2 Ferramentas automáticas

Incentivamos você a usar ferramentas automatizadas para facilitar a revisão. Isso inclui:

- Verificar o relatório inicial do pacote gerado pelo nosso `@ropensci-review-bot`.
- Verificar os registros (logs) nos serviços de integração contínua utilizados pelo pacote (GitHub Actions, Codecov, etc.)
- Executar `devtools::check()` e `devtools::test()` no pacote para localizar quaisquer erros que possam ter passado despercebidos pelo(a) autor(a).
- Verificar se a omissão de testes é justificada (e.g., o uso de `skip_on_cran()` em testes que fazem solicitações reais de API vs. ignorar todos os testes em um sistema operacional).
- Se o pacote não for enviado por meio da *branch* padrão/principal, lembre-se de mudar para a *branch* de revisão que foi submetida antes de iniciar sua revisão. Nesse caso, você também terá que pesquisar o pacote localmente, dado que a pesquisa no GitHub é limitada à *branch* padrão. Além disso, documentações hospedadas em um website tipo `pkgdown` não são necessariamente atualizadas, por isso recomendamos que você inspecione a documentação do pacote localmente, executando `pkgdown::build_site()`.

Os(as) revisores(as) também podem gerar novamente os resultados da verificação de pacotes a partir de `@ropensci-review-bot` a qualquer momento, emitindo um único comentário em uma *issue* de revisão: `@ropensci-review-bot check package`.

#### 7.2.1.3 Tom

Seja respeitoso e gentil com os(as) autores(as) em suas avaliações. Nosso [código de conduta](softwarereview_policies.pt.llms.md#code-of-conduct) é obrigatório para todas as pessoas envolvidas em nosso processo de avaliação. Esperamos que você envie sua avaliação em até 3 (três) semanas, de acordo com o prazo estabelecido pelo(a) editor(a). Para informar sobre possíveis atrasos, entre em contato com o(a) editor(a) diretamente ou mediante ao envio de uma *issue*.

#### 7.2.1.4 Formatação

Você pode estar escrevendo muitos comentários individuais como parte da sua revisão. Para facilitar a comunicação em torno deles, por favor, coloque um prefixo nas suas respostas da seguinte forma: suas iniciais — a menos que você as compartilhe com outra pessoa na discussão — e um número:

    - ml01: seu pacote não possui um teste para bla.
    - ml02: o agrupamento do índice de referência não está claro.
    ....

Dessa forma, a pessoa autora pode responder assim:

    > - ml01: seu pacote não possui um teste para bla.

    Boa observação, adicionei dois testes, veja [commit](link-para-commit).

    > - ml02: o agrupamento do índice de referência não está claro.

    Obrigado(a), as funções agora estão agrupadas em ingestão de dados, verificação de dados e análise de dados. Veja o [novo índice de referência](pkgdown-link).

    ....

### 7.2.2 Interações feitas fora dos canais oficiais

Se você interagiu com os(as) autores(as) do pacote e falou sobre a revisão fora de um tópico de revisão (como em *chats*, mensagens diretas, pessoalmente ou *issues* no repositório do projeto), certifique-se de que sua revisão capture e/ou referencie elementos dessas conversas que sejam relevantes para o processo.

### 7.2.3 Experiências de revisores(as) anteriores

Revisores(as) iniciantes podem achar útil ler sobre algumas revisões anteriores. Em geral, você pode encontrar os [tópicos de envio de pacotes que já foram integrados](https://github.com/ropensci/software-review/issues?q=is%3Aissue+is%3Aclosed+label%3A6%2Fapproved). Aqui, estão alguns exemplos de revisões (observe que suas revisões não precisam ser tão longas quanto esses exemplos):

- [revisão 1](https://github.com/ropensci/software-review/issues/191#issuecomment-367166658) e [revisão 2](https://github.com/ropensci/software-review/issues/191#issuecomment-368254623) de `rtika`

- `NLMR` [revisão 1](https://github.com/ropensci/software-review/issues/188#issuecomment-368042693) e [revisão2](https://github.com/ropensci/software-review/issues/188#issuecomment-369310831)

- `bowerbird` [comentário pré-revisão](https://github.com/ropensci/software-review/issues/139#issuecomment-322713737), [revisão 1](https://github.com/ropensci/software-review/issues/139#issuecomment-342380870), [revisão 2](https://github.com/ropensci/software-review/issues/139#issuecomment-342724843).

- `rusda` [revisão](https://github.com/ropensci/software-review/issues/18#issuecomment-120445737) (de antes de termos um modelo de revisão)

Você pode ler algumas publicações escritas por avaliadores(as) sobre as suas experiências [através deste link](https://ropensci.org/tags/reviewer/). Em especial, [nesta postagem de Mara Averick](https://ropensci.org/blog/2017/08/22/first-package-review/), você pode ler sobre o papel de “usuário ingênuo” que um(a) revisor(a) pode assumir para fornecer um feedback útil, mesmo sem ser especialista no tópico ou na implementação do pacote, ao se perguntar: *“O que eu achava que seria feito? Realmente, faz isso? Quais são os detalhes que me assustam?”*. Em [outra postagem](https://ropensci.org/blog/2017/09/08/first-review-experiences/), Verena Haunschmid compartilha sua experiência de alternar entre usar o pacote e revisar seu código.

O ex-revisor e autor de pacotes [Adam Sparks](https://adamhsparks.netlify.app/) escreveu o seguinte “\[escreva\] uma boa crítica da estrutura do pacote e das práticas recomendadas de codificação. Se você souber como fazer algo melhor, diga-me. É fácil perder oportunidades de documentação como desenvolvedor(a); porém, como revisor(a), você tem uma visão diferente. Você é um usuário que pode dar um *feedback*. O que não está claro no pacote? Como você poderia deixar isso mais claro? Se você estiver usando-o pela primeira vez, é fácil? Você conhece algum outro pacote R que talvez eu devesse usar? Ou há algum que eu esteja usando e que talvez não devesse usar? Se você puder contribuir com o pacote, então contribua.”

### 7.2.4 Pacote de ajuda para revisores

Se estiver trabalhando no RStudio, você pode otimizar o fluxo de trabalho de revisão usando o pacote [`pkgreviewr`](https://github.com/ropensci-org/pkgreviewr), criado pela editora associada Anna Krystalli. Digamos que você tenha aceitado revisar o pacote `refnet`, então você escreveria o seguinte:

    remotes::install_github("ropensci-org/pkgreviewr")
    library(pkgreviewr)
    pkgreview_create(pkg_repo = "embruna/refnet", 
                     review_parent = "~/Documents/workflows/rOpenSci/reviews/")

Como resultado:

- o repositório do GitHub do pacote `refnet` será clonado.
- um projeto de revisão será criado, contendo um bloco de notas para você preencher, já usando o modelo de revisão recomendado.

Observe que, se o pacote não for enviado por meio da *branch* padrão/principal, você precisará mudar para a *branch* enviada antes de iniciar a revisão.

### 7.2.5 Uso de ferramentas de IA generativa

O uso de ferramentas de IA generativa é aceitável tanto para as pessoas autoras quanto para as revisoras; no entanto, essas ferramentas não podem ser utilizadas pelos(as) revisores(as) para fundamentar quaisquer decisões ou recomendações sem a supervisão humana.

Assim como esperamos dos(as) autores(as), exigimos que os(as) revisores(as) divulguem qualquer uso de ferramentas de IA generativa com o máximo de detalhes possível. Exemplos de uso aceitável incluem a geração de uma visão geral das funcionalidades de um pacote ou a análise do histórico do Git para fornecer uma visão geral das decisões de desenvolvimento. Pedimos aos revisores que sejam o mais transparentes possível.

Não deixe que a IA produza uma revisão que você depois apenas corrija. Use a IA, no máximo, como uma ferramenta complementar.

Lembre-se de que solicitamos sua revisão para obter *sua* perspectiva única e para que o pacote se beneficie de *sua* experiência.

### 7.2.6 Comentários sobre o processo

Incentivamos você a fazer perguntas e fornecer feedbacks sobre o processo de revisão em https://github.com/ropensci/software-review-meta/issues

## 7.3 Envio da revisão

- Quando sua revisão estiver concluída, cole-a como um comentário na *issue* onde a revisão do pacote está sendo feita/tratada.
- Comentários adicionais são bem-vindos na mesma issue. Esperamos que as revisões de pacotes funcionem como uma conversa contínua com os(as) autores(as), em vez de uma única rodada de revisões típica de manuscritos acadêmicos.
- Você também pode enviar *issues* ou *Pull Requests* diretamente para o repositório dos pacotes, se preferir, mas, se o fizer, comente sobre eles e coloque um link para eles dentro do tópico onde a revisão do pacote está sendo tratada, para que tenhamos um registro centralizado da sua revisão.
- Inclua uma estimativa de quantas horas você gastou na revisão.

## 7.4 Acompanhamento da revisão

Os(as) autores(as) devem responder dentro de 2 (duas) semanas com as alterações feitas no pacote em resposta à sua avaliação. Nesse estágio, pedimos que você avalie se as alterações são suficientes para resolver as questões levantadas em sua revisão. Incentivamos a discussão contínua entre autores(as) de pacotes e revisores(as), e você também pode pedir aos editores que esclareçam os problemas no tópico de revisão.

Você usará o [modelo de aprovação](approval2template.pt.llms.md).
