# Giocapo ERP — módulos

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

## Otimizações da interface — v8.22.7 — 30/12/2026

- renderAll atualiza uma vez cada gerenciador, a página de produtos e os indicadores. renderProductManager não redesenha a página Produtos. save deixou de renderizar os indicadores por conta própria. A carga local e o ajuste de saldo os atualizam explicitamente.
- renderEquipmentTable aplica disponibilidade e categoria antes de montar o texto pesquisável e dispensa essa montagem na consulta vazia. O filtro com termos mantém a normalização e a correspondência de todos os termos.
- trackTableLabels observa cada tabela existente no carregamento. Atualiza as linhas afetadas e reavalia a tabela se o cabeçalho mudar. Evita regravar rótulos iguais.
- previewLanLabel abre após a preparação, sem o mínimo de 400 ms. O limite de 20 segundos, o cancelamento e a validação de acesso continuam ativos.

## Computadores pareados — v8.22.6 — 28/12/2026

Na configuração de impressão LAN, o administrador expande Computadores pareados para consultar estações, inclusive offline, e suas filas adicionais. Excluir pede confirmação e revoga o acesso da estação inteira. O navegador limpa as seleções afetadas de etiquetas e A4. O administrador pode autorizar novamente o computador pelo fluxo de pareamento.

## Postagem e impressão LAN — v8.22.5 — 23/12/2026

- No módulo `shipping`, `lookup`, `bookList` e `savePerson` cuidam da busca, inclusão e comparação de cadastros. `applyPrefs`, `prefer` e `connect` sincronizam preferências. `history` e `showJobs` paginam e filtram o histórico próprio.
- `attachCep` consulta o ViaCEP 300 ms depois de completar oito dígitos, inclusive na edição de cadastros. `stopCep` cancela buscas ao mudar o CEP, trocar a pessoa ou sair da edição. `cepPending` evita confirmar o envio durante a consulta. A CSP limita a conexão adicional a `https://viacep.com.br/ws/`. A consulta envia apenas o CEP como dado do formulário, sem credenciais nem referência da página.
- `postalRead`, `postalData` e `postalGraphics` conferem texto e códigos do PDF. `formatPostalSheet` usa PDF.js e pdf-lib incorporados. `sheet` reúne as etiquetas na ordem de seleção e verifica os rastreamentos. Manter a validação da DACE antes de liberar o compacto.
- `openPdfBytes` atende à impressão local. `previewLanLabel`, `lanReadPdf`, `loadLanDevices`, `lanSubmit`, `lanReopen` e `refreshLanStatus` fazem a prévia, a escolha de impressora e o acompanhamento na LAN. A imagem da prévia do PDF serve só para conferência. O agente Windows recebe o PDF integral.

## Medição no cabeçalho — v7.21.8 — 18/12/2026

O primeiro clique do duplo clique fixa o ponto final e o segundo encerra a prévia. O clique seguinte limpa a marcação e outro inicia uma nova. Esc limpa a qualquer momento. Ao atingir dez pontos pelo fluxo de cliques simples, o 11º inicia a próxima medição.

## Medição no cabeçalho — v7.21.7 — 17/12/2026

No mapa do cabeçalho, dez cliques definem dez pontos e até nove segmentos medidos em pixels CSS. O 11º clique inicia uma nova medição. A prévia segue o ponteiro até o décimo ponto. Shift ajusta o ângulo, Esc limpa a medição e o toque móvel continua desativado.

## Dados e impressão de etiquetas — v7.21.6 — 17/12/2026

- Dados reúne os contadores compartilhados de novos pedidos e devoluções por dia. Cada categoria tem sua própria sequência de desfazer. O calendário começa em dezembro de 2026 e abre três gráficos por subcategoria. As quantidades aparecem nos chips e nas barras. O hover mostra a contribuição.
- O calendário informa data e nome dos feriados de São Paulo (capital) no tooltip de 70% de opacidade. Feriados consultáveis com registros também mostram os totais. Na edição e em feriados futuros, o tooltip mostra data e nome. O clique futuro continua bloqueado.
- O modo de edição usa os mesmos controles do calendário. O X ocupa o lugar do lápis e o botão de salvar fica à direita. Mais e menos editam o rascunho, que grava em lote. X ou Esc pede confirmação se houver alterações. Recarregar descarta o rascunho.
- Em Equipamentos, Impressão personalizada substitui Imprimir consumo. A primeira quebra de linha separa o texto das duas etiquetas. Sem quebra de linha, o texto se repete. A prévia acompanha a digitação e ajusta a fonte. As janelas Local e O.S. também mostram prévia imediata com as medidas de seus PDFs.

Publicação em [5ca662b](https://github.com/JoiaVCode/GiocapoERP/commit/5ca662bbdf9bce97b6a2e05f2a4dbcdf10caf487). Ver `05_ESTADO_ATUAL.md` para evidências e pendências.

## Nome do produto nas etiquetas — v6.20.8 — 16/12/2026

A geração de identificação Local EAN e seriada resolve a legenda pelo nome cadastrado do produto vinculado ao equipamento. As descrições fixas dos exemplos Sankhya para 1709 e 7796 foram removidas. A prévia LAN e o PDF local usam a mesma geração de etiqueta.

## Tema por conta e cabeçalho — v6.20.6 — 16/12/2026

O seletor de tema no menu da conta atualiza a interface imediatamente. O tema salvo é carregado na entrada e nas verificações de acesso, inclusive ao voltar ao ERP. A primeira leitura pode importar a preferência local se a conta ainda não tiver tema. Se houver falha ao salvar, aparece “não foi possível sincronizar o tema no banco de dados”. A escolha fica no navegador e é reenviada na próxima atualização de preferências que alcançar o banco.

## Seletor de cópias e limite da prévia LAN — v6.20.5 — 16/12/2026

O seletor de aproximadamente 43 × 30 px tem campo editável, setas empilhadas, foco amarelo e valor inicial 1. Aceita inteiros de 1 a 100. A escala inicial continua px no desktop e mm no mobile. A prévia mantém quantidade e destino quando a API recusa o pedido por limite. O aviso e o botão exibem o tempo restante. Agente desatualizado recebe orientação para atualizar ou escolher uma cópia.

## Prévia LAN — v6.20.1 — 16/12/2026

Abertura da prévia em 824 × 240 px no desktop e 103 × 30 mm no mobile, via `setLanScale(!mobileLabelPrinting())`. Mantém o indicador da unidade ativa e o controle manual. A mudança só afeta a visualização; geração, envio e impressão mantêm formatos e dimensões. As outras funções da integração v6.20.0 descritas abaixo continuam vigentes.

## Prévia e integração Giocapo LAN — v6.20.0 — 16/12/2026

- Todos os fluxos LAN geram uma prévia paginada antes de enviar; cancelar não cria pedido. Prévia de alta resolução com redimensionamento e alternância mm/px; abre em 103 × 30 mm, e o botão mostra a unidade ativa. A imagem visual e o bitmap de impressão são separados: o envio preserva o raster original de 824 × 240.
- Seleção por UUID entre dispositivos online; lista com estado de conexão, atualização periódica, escolha lembrada por projeto e conta neste navegador, nenhum redirecionamento automático quando o destino escolhido fica indisponível.
- Gerenciamento em Minha Conta > Configuração de impressão, inclusive no mobile quando autorizado. Permissões `lan.devices.view` e `lan.devices.manage`; pareamento restrito a administrador ativo/aprovado. Impressão mantém permissões próprias de equipamentos/kits.
- Consulta de disponibilidade antes do envio e acompanhamento individual de pedidos (fila, processamento, enviado ao spooler, falha, incerto, expirado); nova tentativa sem reenvio automático, confirmação explícita ao repetir e identidade da solicitação preservada quando cabível. Limite cliente de 12 novos pedidos por minuto.
- Desktop mantém escolha Local/LAN; mobile permanece LAN. PDF e etiquetas anteriores preservados.

## Temas e navegação — v6.19.20, 15/12/2026

- No menu do usuário, o seletor Claro/Escuro aparece abaixo de Configuração de impressão. No celular, aparece depois de Minha conta. O estado é anunciado como interruptor e pode ser alterado pelo teclado.
- O navegador guarda a preferência em `giocapo_theme:<uid>` e usa `giocapo_theme` na entrada e no skeleton até identificar a conta. Uma conta sem preferência inicia no modo claro. Não há sincronização entre dispositivos.
- A marca, o título e o subtítulo usam branco com sombra. No tema escuro, o cabeçalho combina #fac123 e grafite, a lateral tem amarelo mais suave, o indicador de sincronização tem fundo escuro e os diálogos sobre fundo escurecido têm contorno luminoso discreto.
- O SVG de Equipamentos usa a cor do contexto na navegação e no histórico. Cabeçalho e skeleton mostram apenas o relevo como arte de fundo. As medições manuais mantêm o comportamento descrito na v6.19.19.

## Mapa do cabeçalho — v6.19.19, 15/12/2026

- O SVG mantém as curvas de nível nítidas em diferentes resoluções. A mira nativa aparece sobre o mapa em computadores com mouse e volta imediatamente ao cursor comum ao sair.
- Até três cliques definem dois segmentos. A distância em pixels CSS acompanha a prévia e fica junto ao segmento confirmado. Shift trava a direção em passos de 45°. Esc limpa a medição. Um quarto clique inicia outra.
- No celular, o mapa usa opacidade de 35% e a medição por toque fica desativada.

## Interface do ERP — v6.19.18, 11/12/2026

- Fundos e painéis recebem vidro fosco. Em celulares, a aparência vem de gradientes estáticos, inclusive na barra lateral.
- As curvas de nível aparecem no cabeçalho e no skeleton. A poligonal se realça com ponteiro, foco do perfil ou toque.
- A marca do cabeçalho é um SVG embutido traçado a partir do PNG original. A sombra ampla do título usa desfoque de 6 px no desktop e 3 px no celular, com 44% de opacidade.

## Interface de acesso — v6.19.17, 11/12/2026

- Duas colunas em telas largas e marca acima do formulário em telas estreitas.
- Vidro fosco simulado por gradientes e uma textura PNG estática de aproximadamente 3 KB. O efeito se limita ao fundo branco de “Acesse sua conta”. Os controles ficam em primeiro plano.
- A autenticação continua por e-mail e senha. Cadastro, recuperação de senha, exibição de senha e calculadora de diárias preservam seus fluxos.

## Verificação de sessão — v6.19.16, 11/12/2026

- A abertura do ERP e a revalidação de acesso usam o skeleton de Equipamentos enquanto aguardam uma confirmação.
- Reprovação e desativação confirmadas exibem mensagens distintas, com orientação para contatar um administrador e opção de voltar ao login.
- Quando a verificação confirma a ausência de sessão, o ERP abre o login. O fluxo de recuperação de senha continua acessível.

## Identificação de equipamentos — v6.19.15, 07/12/2026

O PDF de 103 × 30 mm usa o padrão dos exemplos Sankhya para impressão local e LAN. Nos seriados, inclusive na identificação individual de kit, o QR contém a série e a legenda reúne série, código e descrição. O EAN-13 apresenta dígitos agrupados, código e descrição. Acessórios e N/S preservam Local à esquerda e recebem o novo EAN à direita. A página adicional de Local e as etiquetas avulsas de Local mantêm o desenho anterior.

## Navegação mobile — v6.19.14

Aprovação em 07/12/2026. No celular, a área de início do gesto que puxa a barra lateral passou de 48 a 60 px CSS a partir da borda esquerda (+25% só para a direita). O limite esquerdo, a largura visível e o gesto de fechar permanecem iguais.

## Impressão e preferências — v6.19.13

Aprovação em 04/12/2026.

- **Perfil.** Abaixo de **Minha conta**, **Configuração de impressão** permite escolher entre impressão local e LAN no computador. A escolha é exclusiva e sincroniza pela conta.
- **Equipamentos.** O botão único imprime seriados, equipamentos sem série e acessórios. O menu **Impressão** continua oferecendo as etiquetas avulsas de Local, O.S. e Consumo.
- **Kits ativos.** O botão de identificação abre as opções de kit completo, identificação individual e etiqueta de local do equipamento.
- **Celular.** Equipamentos, etiquetas avulsas e kits exibem as ações para quem tem as permissões correspondentes. A impressão usa LAN, e o seletor de destino fica oculto.
- **PC âncora.** GiocapoZebra v6.19.11 recebe a versão rasterizada do mesmo PDF usado pelo navegador na impressão local. O painel acompanha os trabalhos da Zebra em todas as páginas.

## Histórico preservado — piloto v6.19.9

**Aprovação anterior em 04/12/2026.** [Commit de publicação do piloto](https://github.com/JoiaVCode/GiocapoERP/commit/d22490f39b1201de42858fbb018a266d59d930ca).

Nas ações de Equipamentos, usuários com permissões de visualização e impressão podem solicitar a identificação remota de um seriado. O painel mostra fila, envio ao Windows, falha, expiração ou envio sem confirmação. A impressão pelo navegador segue disponível para conferir o modelo de referência.

## Histórico preservado — v6.18.9

**Versão aprovada em 02/12/2026.** Publicação no [commit `1defe95`](https://github.com/JoiaVCode/GiocapoERP/commit/1defe95d10ecf8ab988e3f50608e0f79b32f417e).

O carregamento reproduz o cabeçalho cinza, a lateral amarela, os indicadores, os filtros e a tabela de Equipamentos. Os espaços reservados se adaptam à largura da tela e respeitam a preferência por movimento reduzido.

## Histórico preservado — v6.18.8

**Versão aprovada em 02/12/2026.** Publicação no commit `18113a4`.

Na lista de Equipamentos, a ação **IMPRIMIR** dos seriados permite incluir a segunda página, com a etiqueta de local, usando Shift. A primeira página contém a identificação com série e EAN.

Na data da aprovação, o `index.html` da `main` ainda estava na v6.18.7 (commit `9fce08f`). A v6.18.8 foi publicada no `index.html` da `main` no mesmo commit que atualiza este registro.

## Histórico preservado — aprovação anterior da v6.18.7

**Versão aprovada naquele momento: v6.18.7 — aprovação explícita em 27/11/2026.**

Implementação registrada na `main` no commit [`9fce08f`](https://github.com/JoiaVCode/GiocapoERP/commit/9fce08f92431a98678bf71dbc84070f15804b5f9).

## Módulos afetados na v6.18.7

A preparação da v6.18.6 migrou eventos e estilos inline para listeners e regras CSS compatíveis com a CSP. A revisão de recuperação de senha registra o evento desde a inicialização e exibe mensagem quando o link é recusado, inclusive com sessão salva. A página `404.html` mantém o encaminhamento das rotas do Histórico. A base inclui a correção de retomada da sessão da `v6.18.5_fix_patch`.

## Histórico preservado — aprovação anterior da v6.18.5

**Versão aprovada naquele momento: v6.18.5 — aprovação explícita em 10/11/2026.**

Base: `v6.18.4` aprovada; entrega aprovada é a revisão de `v6.18.5.html` com carregamento discreto e mensagens específicas. O usuário informou funcionamento geral e aprovou a revisão. Isso não comprova individualmente todos os testes físicos ou de dispositivos.

A migração `giocapo_v6_18_5_require_active_approved_access` foi aplicada em 09/11/2026; o ajuste visual de 10/11 não exigiu nova alteração no banco. Commit de publicação do HTML v6.18.5 não conferido nesta aprovação; não presumir publicação por este registro.

## Recursos aprovados na v6.18.5

- Autenticação/acesso: corrigida tela branca; mensagens próprias para criação pendente, rejeição, desativação e conta não encontrada.
- Sessão: logo e moldura amarela nas telas de status, ações Verificar novamente e Voltar ao login; verificação normal usa loader discreto.
- Operação: permissões exigem ativo + aprovado; bloqueio fecha modais, limpa tabelas, campos, estado, permissões e caches operacionais.
- Sincronização/presença/histórico: interrompidos no bloqueio; respostas de operações antigas são descartadas. Aprovação/reativação recarrega dados do servidor.
- Recuperação de senha: mantém tela separada visível. Calculadora pública permanece no fluxo sem login.
- PDFs ainda controlados pela página são removidos/fechados e URLs revogadas no bloqueio, sem possibilidade de recolher cópias já salvas.

Próxima etapa planejada: v6.18.6, integridade dos scripts/SRI, avaliação de proteção de senhas e preparação da CSP. Não confundir com ativação de CSP efetiva, prevista para fase posterior e dependente de homologação.

## Histórico preservado — estado anterior à aprovação da v6.18.5

As seções seguintes descrevem versões e decisões anteriores. Referências a versões futuras nestas seções descrevem o planejamento daquela época.

**Versão atual aprovada: v6.18.4 — aprovação explícita em 09/11/2026.**

Aprovação registrada após o usuário confirmar, pelo Console do site com conta limitada, a rejeição das oito tentativas independentes: `location`, `series`, `type`, `hce`, `balance`, `code`, `codeId` e `productId`. O servidor respondeu “Alteração incompatível com a ação autorizada: products.edit”.

Base de desenvolvimento: arquivo único `v6.18.4.html` entregue nesta conversa. Commit correspondente à v6.18.4 não consultado nem confirmado; não presumir publicação no GitHub. A aprovação original foi documentada no contexto; a autorização vigente acima determina manutenção automática dos Markdown pertinentes na pasta `memory/`.

## Módulos e alterações aprovadas na v6.18.4

Produtos: renomeação mantém equipamentos intactos; mudança de categoria aplica normalização específica. Equipamentos: bloqueadas mudanças independentes por `products.edit`, inclusive nos campos confirmados pelo teste manual. Edição pelo fluxo `equipment.edit` foi preservada nos testes automatizados.

Não foram implementadas novas permissões, telas ou alterações de autenticação. Próxima entrega planejada: v6.18.5, ativo/aprovado.

## Histórico preservado — estado aprovado anterior, v6.18.3

O conteúdo seguinte descreve o estado anterior; as seções acima definem o estado vigente da v6.18.4.

**Versão atual aprovada: v6.18.3 — aprovação explícita em 09/11/2026.**

Commit confirmado no `main`: `96da47f756cfe52abe5b15a19d61808d342651a3` (`v6.18.3`, de 06/11/2026). O blob do HTML entregue coincide com o `index.html` desse commit: `a3c2943bd89498acd6534aa69719f56a01ae71f4`.

## Funcionalidades aprovadas na v6.18.3

- Eventos seguros em produtos, equipamentos, códigos, agrupamentos, kits, impressão, usuários e aprovações; 39 handlers dinâmicos convertidos.
- Escape de atributos usados por campos de usuários, produtos e equipamentos.
- Validação de IDs e referências recebidos por importação, cache e sincronização.
- `prepareState` restaura o estado anterior quando migração, normalização ou validação falha; importação recusada informa o motivo.
- Formatos legados continuam podendo gerar IDs ausentes de equipamentos/kits; IDs explicitamente incompatíveis são rejeitados.

Próxima etapa planejada: v6.18.4, corrigir `products.edit` preservando as normalizações legítimas de categoria. Demais módulos permanecem conforme a base histórica abaixo.

## Histórico preservado — fotografia de 06/11/2026 anterior à implementação

As informações abaixo descrevem a v6.18.2 e o planejamento daquele momento. Afirmações como “atual”, “não aplicado” ou “próxima etapa” nesse registro são históricas; o estado vigente é o registrado acima.


**Base documentada:** v6.18.2 aprovada pelo usuário, conferida com o HTML anexado.  
**Distinção:** “implementado” descreve o que existe na base; “planejado” não significa que já foi codificado ou publicado.

## Módulos implementados

| Módulo | Funcionalidades observadas na base |
|---|---|
| Equipamentos | Listagem e consulta, cadastro, edição, duplicação e exclusão; agrupamento de códigos e estoque; associação com produto e código; dados de série, tipo, HCE e local; ajuste de saldo; impressão de etiquetas. As ações dependem de permissões como `equipment.view`, `equipment.create`, `equipment.edit`, `equipment.delete` e `equipment.print`. |
| Produtos | Cadastro, edição e exclusão; nome e nome de exibição; seleção de categorias/variáveis. A edição normaliza alguns campos dos equipamentos associados quando categorias como Acessório, Receptor e Coletora mudam. |
| Montar Kit | Seleção de equipamentos e montagem de kits; validações de compatibilidade, inclusive para equipamentos laser/HCE. |
| Kits Ativos | Consulta, impressão, edição e desmonte de kits; kits mantêm IDs dos equipamentos e número sequencial. |
| Calculadora de Diárias | Ferramenta de cálculo de diárias disponível na navegação. A transcrição não documenta regras financeiras detalhadas; confirmar fórmulas e arredondamentos no código antes de alterá-los. |
| Usuários | Consulta e gestão de perfis, atividade/presença, permissões personalizadas e fluxo de aprovação, conforme as permissões atribuídas. |
| Permissões | Matriz por papel e permissões personalizadas por usuário, com persistência automática segundo o histórico técnico. Há os papéis `admin`, `operator` e `viewer`. |
| Histórico | Consulta de eventos administrativos de criação, edição, exclusão e duplicação de produtos/equipamentos, com comparativos antes/depois. A leitura depende de `history.view`; a exportação de dados é controlada por `history.export` na interface. |
| Dados | Importação e exportação de backup JSON e operações de limpeza, sujeitas a permissões. A validação do estado também ocorre no Supabase. |
| Conta | Perfil/conta, alteração de senha, recuperação e saída da sessão. O HTML contém fluxos de autenticação e telas de conta. |

### Recursos transversais

- Login com Supabase Auth, recuperação de senha e gestão de sessão.
- Sincronização do estado operacional e controle otimista por número de revisão.
- Presença de usuários on-line.
- Interface de usuário guest para acesso à calculadora, conforme identificado no HTML.
- Impressão de etiquetas de equipamento, kit, local, O.S. e consumo; alguns fluxos distinguem clique simples e Ctrl/Cmd+clique.
- Histórico administrativo persistido pelo Supabase.

## Segurança planejada, ainda não implementada

O primeiro incremento planejado é a **v6.18.3**, com escopo exclusivo de prevenção de XSS:

1. Restringir IDs de produtos, códigos, equipamentos e kits no banco e nas entradas do navegador/importação.
2. Remover a interpolação de valores de dados em atributos de evento JavaScript inline; usar associação segura de eventos.
3. Revisar os pontos de `innerHTML` e inserir dados não confiáveis no contexto correto.
4. Rejeitar IDs incompatíveis com mensagem compreensível, sem renomear silenciosamente e quebrar relações.

Esta etapa não ativa CSP e não altera autenticação, permissões, regra de `products.edit` ou arquitetura de leitura por módulos.

O roteiro registrado depois propõe, ainda sem implementação: corrigir `products.edit`; padronizar usuário ativo/aprovado; adicionar SRI e avaliar a proteção contra senhas vazadas; refatorar eventos e implantar CSP gradualmente; por fim, estudar isolamento da leitura por módulo. A divisão de versões v6.18.4 a v6.18.7 é somente uma proposta de organização.

## Itens que exigem confirmação no código antes de uma mudança

- Fórmula e regras de arredondamento da Calculadora de Diárias.
- Casos exatos da normalização de equipamentos acionada ao editar categorias de produto.
- Regras completas de compatibilidade de kits além da validação descrita na auditoria.
- Comportamento de cada opção de backup e compatibilidade de arquivos antigos.
- Testes físicos de impressão Zebra e comportamento em dispositivos móveis.

