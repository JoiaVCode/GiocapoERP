# Giocapo ERP — visão geral

## Preferência de entrega de arquivos

Ao entregar arquivos ao Eduardo, apresentar sempre o link direto para baixar o arquivo na conversa (por exemplo, `sandbox:/.../v6.18.8.html`). Priorizar esse link no lugar de um redirecionamento para a página da Biblioteca.

## Regra vigente de memory e acesso ao GitHub — 09/11/2026

Esta regra substitui as orientações anteriores de manter documentação somente nos anexos/contexto e de exigir branch temporária para atualizar Markdown.

### Gatilhos e autorização permanente

- Ao usuário dizer **“versão aprovada”** para a implementação atual, atualizar automaticamente os Markdown afetados em `JoiaVCode/GiocapoERP/memory/`, registrando versão, data, mudanças aprovadas, regras, arquitetura/banco quando afetados, evidências de testes, pendências e commit correspondente quando efetivamente conhecido.
- Pedidos com o sentido de **incluir na memory** também autorizam atualizar os Markdown necessários: “coloca na memory”, “inclua na memory”, “registre a correção no memory” e expressões equivalentes. Não exigir frase exata nesses pedidos.
- Um pedido de registro na memory não transforma implementação provisória em aprovada: manter explícita a distinção entre planejado, em desenvolvimento, testado e aprovado.
- Ler os arquivos atuais do repositório antes de editar. Atualizar somente os documentos pertinentes, preservar decisões históricas relevantes e resolver divergências sem inventar informações.
- Fazer commits diretamente na `main`, sem criar branch ou PR, para atualizar a documentação e publicar no `index.html` a versão explicitamente aprovada. Não pedir confirmação adicional para ações já autorizadas por esses gatilhos.
- Incluir título e descrição nos commits. Ao concluir, informar documentos atualizados, principais registros e link(s) dos commits; confirmar persistência somente após sucesso e verificação.
- A pasta `memory/` no GitHub é a referência persistente dessas instruções e do contexto. Cópias locais, Library ou anexos do projeto podem estar desatualizadas; não afirmar que anexos foram substituídos automaticamente.
- Não registrar senhas, tokens ou dados sensíveis. Não alterar código ou banco apenas para documentar.

### Capacidades técnicas verificadas e limites de autorização

| Operação | Evidência e regra |
|---|---|
| Ler arquivos e diretórios | Funcionou no repositório. |
| Atualizar arquivo existente diretamente na main | Confirmado em `memory/05_ESTADO_ATUAL.md`, commit `4486f1aaf7009a503fefdb43cbf69257311f6546`. |
| Criar arquivo novo diretamente na main | Confirmado nos outros cinco Markdown de memory, sem arquivos-base. |
| Criar branch | A tentativa anterior retornou HTTP 403, `Resource not accessible by integration`. Esse erro não significa ausência geral de escrita em arquivos; não presumir que criar branches funciona. |
| Criar PR, excluir arquivos, administrar repositório ou reescrever histórico | Não validados por esses testes; não presumir capacidade ou autorização. |
| Substituir anexos nas configurações do projeto ChatGPT | Não disponível nas ferramentas usadas; atualização do GitHub não substitui esses anexos. |

A instalação exibida pelo usuário permite leitura/escrita em código e acesso a todos os repositórios, mas a capacidade efetiva depende da operação e da conexão. Não recomendar reconexão ou ampliação de permissões como solução comprovada quando não houver diagnóstico.

A autorização permanente cobre os Markdown necessários em `memory/` e a publicação, no `index.html` da `main`, da versão explicitamente aprovada. Não equivale a autorização irrestrita para alterar/publicar código do ERP, banco, outros repositórios, excluir conteúdo ou reescrever histórico. Essas ações seguem o escopo solicitado pelo usuário e o protocolo de aprovação do projeto. Uma nova instrução explícita do usuário pode alterar esse escopo.

## Versão aprovada — v8.22.7 — 30/12/2026

Publicação [8a1f20a](https://github.com/JoiaVCode/GiocapoERP/commit/8a1f20a0ef24917b558cc61057c5a0b480bad681). O ERP mantém o HTML único, as bibliotecas de PDF e QR, o Supabase e o agente LAN existentes. A otimização reduziu o HTML de 40.428 para 38.207 linhas e de 4.083.088 para 4.041.417 bytes. O CSS foi compactado e os hashes CSP foram atualizados. A marca de login e bloqueio agora compartilha um PNG incorporado. O mapa e a marca vetorial do cabeçalho usam traçados compactados.

## Versão aprovada — v8.22.5 — 23/12/2026

A aba Postagem integra o SGPWeb ao ERP entre Kits Ativos e Calculadora de Diárias. O operador cadastra os preenchimentos, confirma a pré-postagem e seleciona os objetos para imprimir depois. Há busca de CEP para os dois endereços e três modelos de etiqueta. A impressão segue a preferência da conta no desktop e usa LAN no celular.

A publicação reúne os trabalhos da v8.21.8 à v8.22.5 a partir da v7.21.8. A tentativa de impressão da v8.22.1 foi revertida. Valem a API v1 do SGPWeb e a composição local do PDF. Consulte 01_MODULOS, 02_BANCO_DE_DADOS, 03_REGRAS_DE_NEGOCIO e 05_ESTADO_ATUAL para operação, arquitetura, testes e pendências.

## Versão aprovada — v7.21.8 — 18/12/2026

No desktop, o duplo clique encerra a medição no mapa do cabeçalho e mantém o último ponto e as distâncias visíveis.

## Histórico preservado — v7.21.7 — 17/12/2026

O cabeçalho da página principal aceita até dez marcações no desktop. O primeiro clique define a origem e os nove seguintes criam segmentos com medidas em pixels.

## Versão aprovada — v6.20.8 — 16/12/2026

O HTML usa o nome cadastrado como fonte da legenda de identificação do produto, inclusive para os códigos 1709 e 7796. Publicação em [78e6654](https://github.com/JoiaVCode/GiocapoERP/commit/78e6654deabab0d5e567e1ce8db10865eec5aa27).

## Histórico preservado — v6.20.6 — 16/12/2026

O tema claro ou escuro é uma preferência da conta e acompanha o usuário entre dispositivos. O navegador aplica a escolha imediatamente e mantém a última escolha como cache. A marca e os textos do cabeçalho ficam brancos, com tamanhos ligeiramente maiores.

## Histórico preservado — v6.20.5 — 16/12/2026

A prévia LAN envia 1 a 100 cópias em um pedido pela API do Giocapo LAN 6.23.0. O agente reproduz o conjunto completo de páginas. O navegador exibe o prazo informado pelo Supabase ao atingir o limite por conta e sincroniza esse bloqueio entre abas. HTML na main em [1814dc6](https://github.com/JoiaVCode/GiocapoERP/commit/1814dc66219af46646fa2eb6220d3016a2226674).

## Histórico preservado — v6.20.1 — 16/12/2026

A escala inicial da prévia LAN depende do dispositivo: desktop 824 × 240 px; mobile 103 × 30 mm. Usa a classificação existente de impressão mobile (viewport até 700 px ou identificação de dispositivo móvel). A cada abertura, a escala inicial é recalculada; alternância manual, bitmap original e demais características da integração v6.20.0 permanecem. HTML na main: [53b5b02](https://github.com/JoiaVCode/GiocapoERP/commit/53b5b0213635bbb9241db02c9803a9e6159e64ff).

## Histórico preservado — v6.20.0 — 16/12/2026

O ERP integra o aplicativo Windows Giocapo LAN v6.22.0 por meio da API `giocapo_lan_*`. O HTML publicado em [9bf8827](https://github.com/JoiaVCode/GiocapoERP/commit/9bf88275e2a6f96c0f72536f272f57cc96843420) consolida a prévia obrigatória de impressão LAN, múltiplos computadores, gerenciamento e acompanhamento dos pedidos. A impressão local por PDF permanece independente. A camada de prévia é renderizada em alta resolução e inicia em milímetros (103 × 30 mm); o bitmap enviado continua 824 × 240 pixels. Não houve alteração no banco nem no aplicativo Windows nesta publicação do site.

## Versão aprovada — v6.19.20

Aprovada em 15/12/2026. O ERP usa uma interface mais limpa, com tema claro por padrão e tema escuro em grafite. A escolha fica no menu de usuário e é lembrada por conta no navegador. O cabeçalho e o skeleton mantêm as curvas de nível sem linhas ou pontos fixos. A medição por mouse permanece disponível no desktop.

## Histórico preservado — v6.19.19

Aprovada em 15/12/2026. O cabeçalho e o skeleton usam curvas de nível vetoriais. No desktop, o mapa permite medir até dois segmentos em pixels CSS. No celular, o mapa é decorativo e aparece com opacidade de 35%.

## Histórico preservado — v6.19.18

Aprovada em 11/12/2026. O ERP ganhou vidro fosco nos fundos e painéis, com desfoque real no desktop compatível e acabamento estático no celular. O cabeçalho topográfico traz a marca CPE em SVG embutido e o título com sombra.

## Histórico preservado — v6.19.17

Aprovada em 11/12/2026. O login ganhou fundo escuro, ilustração topográfica estática, painel de acesso claro e botão amarelo. No celular, a marca aparece acima do formulário. O vidro fosco é simulado no fundo branco do cartão com reflexos e grão estático.

## Histórico preservado — v6.19.16

Aprovada em 11/12/2026. O ERP mantém o skeleton de Equipamentos enquanto verifica a sessão e durante falhas temporárias. A tela de acesso orienta o contato com um administrador quando o cadastro está reprovado ou a conta está desativada.

## Versão aprovada — v6.19.13

Aprovação em 04/12/2026.

O ERP usa um botão por ação de impressão. No computador, o destino é escolhido no menu do perfil em **Configuração de impressão**. No celular, as mesmas ações enviam as etiquetas via LAN ao PC que hospeda o GiocapoZebra.

O navegador gera o mesmo PDF nos dois modos. Na LAN, o navegador rasteriza o PDF e envia as páginas pela fila do Supabase. O GiocapoZebra v6.19.11 recebe as páginas e as envia à Zebra conectada ao PC âncora.

O Supabase sincroniza as preferências pessoais pelo ID da conta. A nova configuração de impressão é a primeira a usar essa estrutura, que também serve para futuras configurações como o tema da interface.

## Histórico preservado — piloto v6.19.9

**Aprovação anterior em 04/12/2026.** [Commit de publicação do piloto](https://github.com/JoiaVCode/GiocapoERP/commit/d22490f39b1201de42858fbb018a266d59d930ca).

O Giocapo ganhou a opção **Imprimir na Zebra** para etiquetas de seriados. O navegador registra a solicitação no Supabase. O aplicativo Windows GiocapoZebra recebe o trabalho e o envia em ZPL para a Zebra ZD230 conectada por USB.

## Histórico preservado — v6.18.9

**Versão aprovada em 02/12/2026.** Publicação no [commit `1defe95`](https://github.com/JoiaVCode/GiocapoERP/commit/1defe95d10ecf8ab988e3f50608e0f79b32f417e).

A abertura do ERP exibe um skeleton com efeito de onda que acompanha a disposição da página de Equipamentos enquanto a sessão é verificada.

## Histórico preservado — v6.18.8

**Versão aprovada em 02/12/2026.** Publicação no commit `18113a4`.

O HTML versionado `v6.18.8.html` foi entregue para validação. O hash do script principal foi recalculado para a política de segurança de conteúdo (CSP).

Na data da aprovação, o `index.html` da `main` ainda estava na v6.18.7 (commit `9fce08f`). A v6.18.8 foi publicada no `index.html` da `main` no mesmo commit que atualiza este registro.

## Histórico preservado — aprovação anterior da v6.18.7

**Versão aprovada naquele momento: v6.18.7 — aprovação explícita em 27/11/2026.**

Implementação registrada na `main` no commit [`9fce08f`](https://github.com/JoiaVCode/GiocapoERP/commit/9fce08f92431a98678bf71dbc84070f15804b5f9).

## Arquitetura aprovada na v6.18.7

O ERP mantém o HTML único. A CSP é aplicada pelo navegador via `<meta http-equiv="Content-Security-Policy">` em `index.html` e `404.html`. Scripts e estilos internos autorizados usam hashes. O script do Supabase tem versão fixa e SRI. A política mantém HTTPS e WebSocket do Supabase e permite `blob:` no iframe de impressão. A diretiva `frame-ancestors` depende de cabeçalho HTTP e não foi aplicada nesta entrega.

## Histórico preservado — aprovação anterior da v6.18.5

**Versão aprovada naquele momento: v6.18.5 — aprovação explícita em 10/11/2026.**

Base: `v6.18.4` aprovada; entrega aprovada é a revisão de `v6.18.5.html` com carregamento discreto e mensagens específicas. O usuário informou funcionamento geral e aprovou a revisão. Isso não comprova individualmente todos os testes físicos ou de dispositivos.

A migração `giocapo_v6_18_5_require_active_approved_access` foi aplicada em 09/11/2026; o ajuste visual de 10/11 não exigiu nova alteração no banco. Commit de publicação do HTML v6.18.5 não conferido nesta aprovação; não presumir publicação por este registro.

## Arquitetura e segurança vigentes

Mantidos HTML único, Supabase Auth e estado operacional JSONB versão 3 com revisão otimista. O acesso operacional agora exige simultaneamente conta ativa e aprovada no HTML e nas verificações pertinentes do servidor. O perfil próprio continua consultável para informar status e permitir aprovação/reativação.

O navegador acompanha o próprio perfil por Realtime e consultas periódicas. Ao bloquear, remove dados operacionais da memória, cache e interface, interrompe sincronização/presença/histórico e descarta respostas antigas por geração de acesso. A recuperação usa dados novos do servidor.

Verificação de sessão usa o carregamento discreto da v6.18.4. Telas maiores são destinadas a criação pendente, rejeição e conta desativada/removida; erros de conexão usam apresentação compacta. A arquitetura de isolamento de leitura por módulo continua planejada, não implementada nesta etapa.

## Histórico preservado — estado anterior à aprovação da v6.18.5

As seções seguintes descrevem versões e decisões anteriores. Referências a versões futuras nestas seções descrevem o planejamento daquela época.

**Versão atual aprovada: v6.18.4 — aprovação explícita em 09/11/2026.**

Aprovação registrada após o usuário confirmar, pelo Console do site com conta limitada, a rejeição das oito tentativas independentes: `location`, `series`, `type`, `hce`, `balance`, `code`, `codeId` e `productId`. O servidor respondeu “Alteração incompatível com a ação autorizada: products.edit”.

Base de desenvolvimento: arquivo único `v6.18.4.html` entregue nesta conversa. Commit correspondente à v6.18.4 não consultado nem confirmado; não presumir publicação no GitHub. A aprovação original foi documentada no contexto; a autorização vigente acima determina manutenção automática dos Markdown pertinentes na pasta `memory/`.

## Arquitetura vigente

Mantidos HTML único, Supabase Auth, estado JSONB versão 3 e revisão otimista. A v6.18.4 restringe a função SQL de comparação de alterações: `products.edit` só admite o equipamento original ou a normalização exata decorrente da mudança de categoria. A simples edição de nome/nome de exibição não modifica equipamentos. A prevenção de XSS da v6.18.3 permanece implementada.

Próxima fase planejada: v6.18.5, padronizar acesso operacional para usuário ativo e aprovado, preservando fluxos pendentes e de aprovação. CSP/SRI, senhas e isolamento de leitura por módulo continuam pendentes.

## Histórico preservado — estado aprovado anterior, v6.18.3

O conteúdo seguinte descreve o estado anterior; as seções acima definem o estado vigente da v6.18.4.

**Versão atual aprovada: v6.18.3 — aprovação explícita em 09/11/2026.**

Commit confirmado no `main`: `96da47f756cfe52abe5b15a19d61808d342651a3` (`v6.18.3`, de 06/11/2026). O blob do HTML entregue coincide com o `index.html` desse commit: `a3c2943bd89498acd6534aa69719f56a01ae71f4`.

## Objetivos, tecnologias e arquitetura atuais

Mantidos o HTML único com CSS/JavaScript embutidos, Supabase Auth, PostgreSQL e o estado operacional JSONB versão 3 com revisão otimista e RPC de escrita.

A v6.18.3 acrescenta prevenção de XSS: 39 handlers que interpolavam dados foram substituídos por delegação de eventos em `click`, `change` e `mousedown`. `safeEventAttrs` serializa argumentos JSON com escape HTML; `dispatchSafeEvent` usa uma lista fixa de ações, sem eval. IDs são validados no navegador e no banco. A renderização revisada escapa atributos de IDs/opções e mantém os escapes de texto existentes.

Continuam pendentes CSP/SRI, correção da autorização de `products.edit`, padronização ativo/aprovado, limpeza de cache no logout e isolamento de leitura por módulo. A aprovação não representa implementação dessas etapas.

## Histórico preservado — fotografia de 06/11/2026 anterior à implementação

As informações abaixo descrevem a v6.18.2 e o planejamento daquele momento. Afirmações como “atual”, “não aplicado” ou “próxima etapa” nesse registro são históricas; o estado vigente é o registrado acima.


**Contexto consolidado em:** 06/11/2026  
**Versão atual aprovada:** v6.18.2  
**Repositório:** JoiaVCode/GiocapoERP, branch `main`  
**Estado desta documentação:** retrato do sistema e planejamento; não representa implementação das correções de segurança.

## Objetivo

O Giocapo é um ERP web para organizar o cadastro e o controle de equipamentos topográficos, produtos, códigos, kits e rotinas relacionadas. Também oferece gestão de usuários, permissões, histórico, importação/exportação e impressão de etiquetas.

## Tecnologias verificadas

| Camada | Estado observado |
|---|---|
| Interface e aplicação | Aplicação estática em um único arquivo HTML, com CSS e JavaScript embutidos. |
| Hospedagem do código | Repositório GitHub `JoiaVCode/GiocapoERP`; a aplicação é entregue como site estático. O mecanismo e os cabeçalhos HTTP efetivamente servidos não foram revalidados nesta consolidação. |
| Autenticação e sessão | Supabase Auth. |
| Banco | Supabase/PostgreSQL 17.6, projeto `GiocapoERP`, região `sa-east-1`. |
| Cliente Supabase | `supabase-js` UMD 2.117.2 carregado de CDN jsDelivr no HTML. |
| Estado operacional | Um documento JSONB compartilhado na tabela `public.app_state`, versão de dados 3. |
| Presença | Supabase Realtime Presence é usado para refletir usuários on-line. |
| Impressão | Geração de PDFs no navegador para etiquetas e outros impressos do ERP. |

Não foram incluídas URLs, chaves ou outros valores de configuração que não sejam necessários à documentação.

## Arquitetura atual

O front-end monolítico mantém os módulos e as regras de interface em um só HTML. Os dados operacionais são mantidos em um objeto de estado que contém `products`, `codes`, `equipments`, `kits`, `nextKitNumber` e `dataVersion`.

O navegador lê o estado de `public.app_state`. Para gravar, chama `public.save_giocapo_state`, informando a ação, a revisão esperada e o novo estado. A função valida autenticação, permissão, estrutura e diferenças permitidas; a atualização usa revisão para evitar sobrescrever mudanças concorrentes. A tabela também registra auditoria das mudanças de estado por trigger.

Dados de usuário, permissões, pedidos de alteração de nome e histórico administrativo ficam em tabelas próprias. Algumas regras de autorização são aplicadas no servidor por funções no schema `app_private` e por RLS; outras decisões de interface são refletidas no HTML.

## Limites arquiteturais conhecidos

- O documento operacional agrega vários módulos em um único JSONB. A política atual de leitura permite que qualquer usuário ativo autenticado leia o estado completo; ela não filtra os arrays por permissão de módulo.
- O HTML é monolítico e ainda usa eventos inline e renderização dinâmica por HTML. Isso torna uma CSP estrita incompatível com o estado atual sem refatoração e testes.
- A chave `controle_kits_v2` guarda uma cópia local do estado. A auditoria da v6.18.2 relatou que o logout encerra a sessão sem limpar essa cópia.
- Uma permissão de interface não deve ser tratada como isolamento de dados. O servidor precisa aplicar a autorização nas leituras e gravações.

## Fontes e grau de confiança

**Verificado diretamente nesta consolidação:** arquivo v6.18.2 anexado, commit atual do `main` consultado anteriormente e estrutura/políticas/funções do Supabase consultadas em modo somente leitura em 06/11/2026.

**Recuperado da transcrição de segurança:** riscos observados em testes isolados, recomendações, métricas de busca de código e roteiro de correções. Esses números são evidência da auditoria registrada, não uma nova medição de cada trecho nesta edição.

**Não verificado aqui:** resposta HTTP efetiva da hospedagem, configuração dos cabeçalhos do site, estado de todos os navegadores/dispositivos, restauração de backup e homologação de impressão física.

