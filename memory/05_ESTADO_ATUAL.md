# Giocapo ERP — estado atual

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

## Versão vigente — v8.22.7 — 30/12/2026

Aprovada e publicada na main em [8a1f20a](https://github.com/JoiaVCode/GiocapoERP/commit/8a1f20a0ef24917b558cc61057c5a0b480bad681). Blob 2a1f8b763404809d41e2c0a2afbbfb72ecd09582. A única diferença para o HTML validado foi o comentário de aprovação.

Chrome com rede bloqueada e dados simulados confirmou sintaxe, CSP, 13 combinações de pesquisa, sete ordenações, edição de produto, kits, saldo, medição e conteúdo das prévias LAN simples, dupla e A4, incluindo cancelamento e revogação simulada. As 2.221 entradas de estilo comparadas coincidiram. Com movimento reduzido, 33 de 35 capturas ficaram idênticas. Login escuro a 1360 px e cadastro a 390 px variaram até 1/255 por canal em 42 pixels cada. Com 250 equipamentos, a busca vazia passou de 251 normalizações a uma. Na edição de produto, a página passou de três renderizações para uma.

A validação automatizada não cobriu autenticação real, sincronização entre dispositivos, agente Windows, impressão física nem aplicativo Android. Roteiro local de 27 verificações em Giocapo-v8.22.7/Roteiro-v8.22.7.html.

## Histórico de publicação — v8.22.6 — 28/12/2026

Aprovada e publicada na main em [d88bece](https://github.com/JoiaVCode/GiocapoERP/commit/d88becee8487268fe9afd7e7b2307cc03a8958b5). O HTML servido pela raiz de erp.giocapo.com.br e por /index.html coincide byte a byte com o arquivo aprovado após atualizar o comentário de versão. Blob d8e3db52d6ee4a5d78ee9966ef413c68e54c051f.

Administradores podem excluir pareamentos em Computadores pareados. A migração 20261224152830 já estava aplicada. Sintaxe, CSP e fluxo com serviços simulados em 360 e 1360 px validados em 28/12. Teste com agente Windows real e incorporação ao cofre local pendentes.

## Histórico de teste — v8.22.6 — 24/12/2026

HTML pendente de aprovação sobre v8.22.5. Configuração LAN → Computadores pareados lista estações, inclusive offline, e filas vinculadas para administradores. Excluir exige confirmação e revoga o computador inteiro. Filas com trabalhos ativos bloqueiam a operação. A seleção local de etiquetas e A4 é limpa para as filas removidas.

Migração 20261224152830 aplicada. Ver 02_BANCO_DE_DADOS. Testes com rollback em estação temporária e três autorizações originais preservadas. Chromium com serviços simulados em 360 e 1360 px cobriu cancelamento, bloqueio, exclusão e ocultação para leitor. Sintaxe e CSP conferidas. Pendente teste com agente Windows real.

## Histórico de publicação — v8.22.5 — 23/12/2026

Aprovada explicitamente e publicada em `index.html` na main. Base publicada anterior v7.21.8. O único ajuste entre a entrega aprovada e o HTML publicado foi o comentário de aprovação. Os registros de teste abaixo são históricos e refletem o estado de cada etapa.

- Postagem SGPWeb com pré-postagem manual, preenchimentos por conta, ViaCEP, declaração de conteúdo, histórico paginado, três modelos e impressão local ou LAN. Consultar 01_MODULOS, 02_BANCO_DE_DADOS e 03_REGRAS_DE_NEGOCIO.
- Testes isolados em Chrome com rede bloqueada e serviços simulados. Conferidos formulário em desktop e celular, CEP, edição, cancelamento de respostas atrasadas, permissões, preferências simuladas, paginação e envio separado da impressão. Os lotes simulados reutilizaram um PDF de referência. LAN validada com filas do mesmo agente, estados, cópias, timeout, limite, PDFs protegidos, orientação e limites de páginas e tamanho. Revisadas sintaxe e assinaturas CSP na publicação.
- Pendentes de confirmação operacional o ViaCEP na rede do usuário, a sincronização real entre dispositivos, lotes de objetos distintos, a impressão física pelo agente e a aceitação do modelo compacto. Nenhuma postagem ou impressão real foi executada pelo assistente.

Publicação [fd16daf](https://github.com/JoiaVCode/GiocapoERP/commit/fd16daf6d84a7d4dd18b13745cf49ad480e089de), blob `5c0c9ebc8a36867284a89fb9180b0a3433961237`, SHA-256 `9f8ca191368503ff1a7ec40443fe1c6db15455d0c93c2064820da05dda079423`. [GitHub Pages](https://github.com/JoiaVCode/GiocapoERP/actions/runs/51424271868) concluiu a implantação. Em 23/12/2026, o navegador abriu [erp.giocapo.com.br](https://erp.giocapo.com.br/) e confirmou no HTML o marcador `v8.22.5 — APROVADA`, a seção Postagem SGPWeb e a permissão de conexão do ViaCEP.

## Histórico do desenvolvimento da v8.22.5

Os relatos a seguir registram testes e reversões anteriores à aprovação de 23/12/2026. Para o comportamento em produção, consultar a versão vigente acima.

### Postagem SGPWeb — preenchimento por CEP — v8.22.5 em teste — 23/12/2026

Candidata baseada na v8.22.4. Sem aprovação nem publicação do HTML. Consultado o index v7.21.8 na main, blob `e9b463f29dc3d96a1d2152b60d256d5fe567f955`. SHA-256 da candidata `1840f6e796ca9c1a3ad39b2c45ad7f597852a5083082027eeab797052430b74f`.

Ao digitar ou colar os oito dígitos do CEP, com ou sem hífen, a aba consulta o ViaCEP para remetente e destinatário, inclusive ao editar cadastros em Gerenciar preenchimentos. Selecionar um cadastro salvo não dispara consulta. Endereço, bairro, cidade e UF podem ser substituídos. Nome, número e alterações manuais feitas durante a espera são preservados. Para um retorno parcial, ficam vazios os campos sem dados. Em falha ou CEP inexistente, o operador recebe um aviso e pode revisar e preencher manualmente. Salvamento e envio aguardam o fim da consulta pertinente. Alterar o cadastro salvo requer ação explícita.

Consulta HTTPS direta do navegador a `https://viacep.com.br/ws/` autorizada no connect-src da CSP. Apenas o CEP é enviado como dado do formulário, sem credenciais, cabeçalho de referência ou persistência adicional. A consulta é cancelada após seis segundos. Sem mudança no Supabase, no agente LAN, na impressão ou no fluxo de emissão do SGPWeb.

Testes isolados em Chrome com rede bloqueada e respostas simuladas. Confirmados sobrescrita, CEP com e sem hífen, consultas independentes, troca rápida de CEP, edição durante a espera, CEP parcial ou inexistente, indisponibilidade, timeout, seleção de cadastro, edição no gerenciador e limpeza da sessão. Pendente conferir o acesso ao ViaCEP na rede do usuário. Nenhuma postagem ou impressão real.

### Impressão LAN — ERP v8.22.4 em teste — 23/12/2026

Candidata baseada no HTML v8.22.3, compatível com o agente Giocapo LAN 6.24.0. Sem aprovação nem publicação do HTML. Index v7.21.8 mantido na main, blob `e9b463f29dc3d96a1d2152b60d256d5fe567f955`. SHA-256 da candidata `39ffce2196070de7f5c448ec2250f190484e92bc24d5ec83e2b85222bb23f6fe`.

Mudança limitada à impressão LAN. As prévias e o gerenciador usam giocapo_lan_list_printers, uma escolha por device_id e preferências distintas para etiquetas e A4 por usuário e projeto no navegador. A lista atualiza ao abrir, a cada quatro segundos em primeiro plano, ao recuperar foco e antes de enviar. Sem substituição automática da fila. Cadastro de filas no agente Windows. Pareamento de computadores preservado.

Etiquetas térmicas continuam em giocapo_lan_enqueue_for_device. A postagem LAN usa exclusivamente giocapo_lan_enqueue_pdf com o PDF final integral, em Base64, 1 a 30 páginas, até 8 MiB, sem senha. O agente ajusta a saída ao A4. Até 100 cópias completas por pedido. Contador PT429 comum a 12 pedidos por usuário em 60 segundos. Acompanhamento por giocapo_lan_label_status. Na ausência de confirmação, consulta do mesmo UUID e repetição manual do pedido original apenas após conferência. PDF mantido em memória durante a tentativa, sem persistência no navegador. Ao recarregar ou sair da conta, conferir a fila antes de qualquer nova emissão.

Supabase consultado em leitura. A migração `20261223185652_giocapo_lan_shared_printers_pdf_a4_6240` reaproveitou a regra de shipping.use e administrador em giocapo_print.can_print_label da migração `20261223184510_giocapo_sgp_lan_postagem_bitmap_8223`. O corpo ativo dessa função coincide com o da migração anterior. A versão nova substituiu a listagem interna e atualizou a função de envio por dispositivo, mantendo a compatibilidade com o bitmap de postagem antigo. A v8.22.4 deixa de utilizar esse formato para postagem. Preservar as duas migrações. Observada uma fila com accepts_a4 na consulta. Sem alterações no banco, no agente ou na função SGPWeb nesta entrega.

Testes isolados no Chrome, com rede bloqueada e RPCs simuladas. Duas filas do mesmo agente, indisponibilidade, renomeação, falta de A4, atualização, preferências, acesso recusado, cópias, clique duplicado, timeout e reuso do mesmo pedido, estados de impressão, PT429, prévia móvel, orientação, igualdade dos bytes do PDF e limites de tamanho, páginas e proteção. Comparação com a v8.22.3 confirmou preservação da impressão local, composição e envio de pré-postagem. Nenhuma postagem, solicitação de PDF remoto, fila ou impressão real. Pendentes execução no agente 6.24.0 e conferência física da saída.

### Postagem SGPWeb — v8.22.3 em teste — 23/12/2026

Candidata local baseada na v8.22.2. Sem aprovação ou publicação do HTML. A main consultada mantém o index v7.21.8, blob `e9b463f29dc3d96a1d2152b60d256d5fe567f955`. SHA-256 do HTML de teste `f1f886f61ff1696f8871e5a62c6dfe4c37dbdb796d4739162f26e9cb708aebf2`.

O envio exige departamento e cartão, confirmação explícita e medidas válidas. Só o sucesso da pré-postagem define o par padrão. Gerenciar preenchimentos reúne opções compartilhadas com permissão shipping.manage e cadastros privados de remetentes, destinatários e embalagens. A conta lembra o remetente selecionado e o último modelo gerado. Destinatário começa vazio em nova postagem. Embalagem não guarda peso. Produto admite busca no catálogo e digitação livre, com valor manual.

A Área de pré-postagem separa envio e impressão. Histórico próprio em páginas de cinco, filtro por data de São Paulo, ordenação e busca por destinatário ou código. Seleção mantida ao paginar, limpa ao filtrar. Impressão em ordem de seleção. Carta com uma etiqueta central ou até quatro em grade usa o compositor compacto da v8.22.2. DACE separada preserva o arquivo original para um objeto e reúne dois originais em uma folha para dois. A conferência usa os documentos e os códigos do histórico. O formulário anterior não é armazenado para conferir os endereços na reimpressão.

Supabase aplicado. Migração `20261223183502_sgp_postal_profiles_and_private_print_8223`, cadastros sgp_book, preferências sgp_preferences com Realtime e dados adicionais em sgp_jobs. O nome do destinatário só é registrado nos novos envios. Função giocapo-sgpweb revisão 9 implantada e conferida, mantendo o pedido de PDF da API v1. A validação obrigatória de departamento, cartão e medidas também vale para clientes anteriores.

Antes da divisão de tarefas foi aplicada a migração `giocapo_sgp_lan_postagem_bitmap_8223`. Desde a orientação de separar os trabalhos, as alterações no agente Windows e na impressão no Supabase ficam com o outro responsável. Nenhuma edição no aplicativo Windows nesta entrega. O HTML segue o destino local ou LAN do ERP, com LAN no celular. A prévia LAN usa a origem postagem, 1728 × 2232 px, 1 bit por pixel, 216 bytes por linha, bit mais significativo primeiro e 642816 caracteres Base64 por página. Validar compatibilidade com o agente antes de imprimir.

Testes isolados em Chrome com rede bloqueada e respostas simuladas. Conferidos formulário em 1330, 390 e 320 px, seleção entre páginas, envio sem solicitação de PDF, preferências simuladas e três modelos com o mesmo PDF de referência repetido nos lotes. Corrigida a assinatura CSP do CSS e verificada a prévia LAN no HTML completo sem acionar fila. A função foi exercitada localmente com autenticação e serviços simulados, incluindo recusa de acesso, limites e reuso do identificador. Pendentes sincronização real entre dispositivos, lotes com objetos distintos, leitura física, compatibilidade do agente e aceitação operacional da composição. Testes reais reservados ao usuário.

### Postagem SGPWeb — v8.22.2 em teste — 22/12/2026

Base v8.22.0 após reversão da v8.22.1. Numeração distinta da tentativa revertida. Index v7.21.8 mantido (blob e9b463f29dc3d96a1d2152b60d256d5fe567f955). Sem aprovação, publicação do HTML ou alteração em Supabase. Mantida a API v1 e a função revisão 8. HTML SHA-256 a61886e8d709c53d787d3ed539002c46bb803676c2ff6aae497d50a9a391b688.

Composição local em folha Carta, uma posição superior esquerda por pedido. PDF.js lê a ordem textual, rótulos e imagens incorporadas, sem cortes por coordenadas. Leitores locais limitados aos padrões validados (Code 128, Data Matrix, QR versão 6). Confere dados com o formulário na emissão, sem guardar endereços para reimpressão. PDF-lib compõe o modelo compacto com texto auxiliar do documento de origem. Releitura de dados e padrões gráficos. Bloqueio do compacto se houver divergência ou falta de DACE. Original disponível quando o rastreamento não é rejeitado. Sem dependência externa nova.

Comparação local com PDFs fornecidos do mesmo objeto. Quatro padrões e conteúdos de leitura coincidentes, render conferido. Testes isolados de nome e endereço longos, páginas em branco, declaração comum e oito casos de bloqueio. Rede bloqueada, sem carregar a biblioteca remota de conexão e sem sessão real. Pendentes variações de documentos, teste físico, validação operacional e aceitação da composição pelos Correios. Teste real exclusivo do usuário.

### Postagem SGPWeb — retorno à v8.22.0 em teste — 22/12/2026

Por solicitação do usuário, retomar a v8.22.0 como base. A v8.22.1 foi revertida, sem aprovação ou publicação. Os registros anteriores são históricos e as pendências de teste de grid4 estão suspensas. O index da main permanece na v7.21.8. HTML v8.22.0 original conferido com a cópia da Área de Trabalho por SHA-256.

Incidente na v8.22.1 — o usuário obteve HTTP 400 e “Não foi possível buscar usuário” na rota de impressão por integração. Motivo não confirmado. Nenhuma conclusão sobre necessidade de chave distinta. Restaurado o código de sp9-edge.ts usado na v8.22.0, implantado como revisão 8 de giocapo-sgpweb, JWT ativo, conferido por releitura. PDF via v1/etiquetas e composição local. Diagnóstico JSON e grid4 removidos. SGPWEB_PRINT_KEY preservado sem uso. Cadastros, permissões, histórico, Secrets e esquema inalterados.

Simulação isolada da reimpressão com rede substituída passou. Nenhuma chamada real à SGPWeb. A DACE resumida junto à etiqueta continua pendente. Testes reais exclusivos do usuário.

### Postagem SGPWeb — diagnóstico JSON em teste — 22/12/2026

v8.22.1 candidata, index v7.21.8 inalterado. Usuário confirmou 400 com JSON não classificado na v6. Motivo ainda desconhecido. A v7 de giocapo-sgpweb foi implantada e conferida por releitura, com JWT. Em grid4, erros 400 com JSON legível retornam diagnostico.respostaSGPWeb somente ao administrador ativo e aprovado, para solicitação própria. Leitura limitada a 16 KiB, estrutura reduzida e vocabulário permitido, sem gravar corpo bruto. A resposta externa do Giocapo permanece HTTP 502. Sem mudança de Secrets, esquema, criação ou HTML. Vinte simulações locais com rede substituída passaram, incluindo controle de acesso e ocultação. Sem chamada à SGPWeb. Pendente conferir uma reimpressão pelo usuário no F12.

### Postagem SGPWeb — diagnóstico de impressão em teste — 22/12/2026

HTML candidato v8.22.1, sem alteração. Publicado v7.21.8. Usuário relatou HTTP 400 ao reimprimir. A função ativa encontrada era v5, embora o registro anterior mencionasse v4. A v5 descartava o motivo e agrupava 400, 401 e 403. Causa da recusa ainda desconhecida.

Supabase giocapo-sgpweb v6 implantada e conferida por releitura, JWT ativo. Na impressão grid4, erros HTTP passam por classificação local de até 16 KiB em memória. Retorno 502 com status de origem e mensagem predefinida, sem repassar ou registrar corpo bruto. Sem alteração na criação, nos Secrets, no banco ou no layout. Dez cenários sintéticos com rede substituída passaram, inclusive PDF válido. Nenhum teste na SGPWeb. Pendente reimpressão pelo usuário de objeto existente, sem nova pré-postagem.

### Postagem SGPWeb — v8.22.1 em teste — 22/12/2026

Base candidata v8.22.0, index v7.21.8 inalterado. Incidente: o PDF posterior trouxe a DACE completa ao lado da etiqueta. A composição local não produz o formato compacto. A quinta captura da coleção SGPWEB documenta a rota que espelha o portal. Edge Function giocapo-sgpweb v4 ativa, JWT mantido. A candidata envia layout grid4 e usa POST /print/integracao/etiquetas/10x14/4/danfe no back.sgpweb.com.br com etiquetas, posicaoInicial 0, comDanfe 0, comDeclaracao 1. Autorização por chave de integração SGPWEB_PRINT_KEY sem Bearer. Sem fallback automático, cookies ou mudança no banco. Versões anteriores mantêm impressão v1. Criação continua v1. PDF original sem recomposição. Aviso se não detectar DACE resumida, bloqueio se detectar código postal divergente. Simulação local da função e dois PDFs fornecidos, sem chamadas SGPWeb, sem sessão real. Pendente configurar chave de impressão e validação pelo usuário com objeto existente. Sem aprovação ou publicação do HTML.

### Postagem SGPWeb — v8.22.0 em teste — 22/12/2026

Candidata sobre a v8.21.9, index vigente v7.21.8. Incidente relatado pelo usuário: PDF da API com duas páginas vazias, etiqueta individual e declaração comum. PDF do portal para o mesmo objeto com DACE resumida em folha Carta. A causa da diferença no servidor não foi confirmada. A rota observada no portal não foi utilizada nem foram usados cookies.

Composição local de páginas pequenas não vazias em folha Carta 612 × 792 pt, quatro posições em escala original, usando PDF.js já incorporado para inspeção e pdf-lib incorporado para composição. Declaração separada ocupa uma posição própria. Avisa se não detectar DACE e mantém acesso ao original. Sem alterações no banco, na função ou na criação. Testes locais sem chamadas ao SGPWeb: amostra de quatro páginas virou uma, texto preservado e render conferido. PDF do portal mantido intacto. Sintaxe e CSP verificadas com rede bloqueada, sem sessão real. Pendentes impressão física, DACE integrada pela API e aprovação. Testes reais exclusivos do usuário.

### Postagem SGPWeb — v8.21.9 em teste — 22/12/2026

Correção da v8.21.8. Usuário relatou bloqueio de cartão de 8 dígitos. HTML, função e banco exigiam 10 pelo exemplo do OpenAPI sem exigência expressa. Agora admitem 8–10 dígitos literais, preservando zeros. Gerenciamento por shipping.use e shipping.manage permite editar, arquivar e reativar departamentos/cartões compartilhados, sem exclusão. Número mascarado, campo vazio na edição preserva o original. Migração 20261222171024 aplicada, Edge Function giocapo-sgpweb v3 ativa com JWT. Controle de revisão nos cadastros. Validação simulada local de comprimento, edição, arquivamento, reativação, CSP e larguras de 320, 390 e 1366 px. Sem chamadas ao SGPWeb. Aceite externo e teste real ficam com Eduardo. Index permanece v7.21.8, sem aprovação da candidata.

### Postagem SGPWeb — v8.21.8 em teste — 22/12/2026

Base v7.21.8, blob do index e9b463f29dc3d96a1d2152b60d256d5fe567f955. HTML candidato, sem aprovação nem publicação. Manter v7.21.8 vigente. Não executar chamadas de teste ao SGPWeb. Conta compartilhada, validação real exclusiva do usuário.

Aba Postagem entre Kits Ativos e Calculadora. Pré-postagem manual, departamento/cartão opcionais do cadastro interno, 03220 ou outro código, endereços essenciais, caixa em cm e g, produtos com quantidade e valor unitário, DC-e e confirmação explícita. PDF local 10x14 com declaração, posição 1. Regerar o PDF pelo registro próprio sem recriar a remessa.

Supabase aplicado com autorização direta. Migração 20261222165639, tabelas sgp_options e sgp_jobs com RLS sem leitura direta do cliente, RPC sgp_access e Edge Function giocapo-sgpweb v1 com JWT. shipping.use para usar e obter etiquetas próprias, shipping.manage adicional para cadastros. Sem concessão automática a não administradores. A função usa SGPWEB_API_KEY em Secrets. Cartão postal mascarado na listagem. Endereços, produtos e PDF não persistidos nas tabelas. Solicitações com UUID, responsável, data, resumo hash, status e código. Idempotency-Key por envio. Resultado incerto exige conferir o SGPWeb antes de nova criação.

Verificações locais isoladas com dados fictícios, sem rede externa de postagem. Sintaxe, CSP, larguras 320/390/1366, formulário, confirmação, PDF simulado, repetição e permissões simuladas. Conferidos RLS, grants e função ativa. Pendentes chave, sessão real, aceite de DC-e sem série fiscal (exemplo e esquema divergentes), campos de contrato, quatro por folha, DACE e impressão física.

## Histórico preservado — v7.21.8 — 18/12/2026

Aprovada sobre a v7.21.7. No Chrome, os testes locais cobriram o encerramento com um a dez pontos, a posição final, a preservação dos segmentos e medidas, a saída do ponteiro, a limpeza, o reinício e o limite de dez pontos no fluxo de cliques simples.

## Histórico preservado — v7.21.7 — 17/12/2026

Aprovada em 17/12/2026 sobre o index da v7.21.6. No Chrome, o teste local cobriu os dez pontos, nove segmentos, prévia do último trecho, reinício no 11º clique, Shift, Esc e ausência de marcação por toque.

## Histórico preservado — v7.21.6 — 17/12/2026

Aprovada explicitamente pelo usuário. Publicada em `index.html` na main, commit [5ca662b](https://github.com/JoiaVCode/GiocapoERP/commit/5ca662bbdf9bce97b6a2e05f2a4dbcdf10caf487), blob `37766578946b02b8c7adb254304788630c82cfb5`. O domínio erp.giocapo.com.br retornou HTML idêntico ao index publicado, confirmado byte a byte.

- Entra em operação o registro diário de novos pedidos e devoluções com desfazer independente, calendário, gráficos e edição administrativa. O tooltip de feriado mostra data e nome. Em feriados consultáveis com registros, também mostra o resumo.
- Impressão personalizada substitui Consumo. Local e O.S. ganham prévia em tempo real com o mesmo layout do PDF original. Mantida a identificação de produto pelo cadastro. A candidata de pareamento v6.20.7 segue independente.
- Migrações `20261217162053`, `20261217174447` e `20261217183416` já aplicadas. Ver `02_BANCO_DE_DADOS.md`.
- Os testes isolados em Chromium cobriram edição, bloqueio futuro, gráficos, tooltip, temas e tamanhos móveis. Foram comparados 12 PDFs de Local e O.S. com a versão anterior, todos idênticos. As migrações tiveram testes de banco com rollback. Validação autenticada da interface em produção e impressão física pendentes. O cofre local está indisponível na nuvem.

As entradas abaixo preservam o status observado em cada etapa de teste antes desta publicação.

## Histórico de publicação — v6.20.8 — 16/12/2026

Aprovação explícita do usuário. HTML gravado em `index.html` na main em [78e6654](https://github.com/JoiaVCode/GiocapoERP/commit/78e6654deabab0d5e567e1ce8db10865eec5aa27), blob `5ce1e1b879d5496b51fc503489fdfd4845dd534d`. A versão remove as descrições fixas dos códigos 1709 e 7796. A identificação Local EAN e a seriada usam o nome cadastrado para todo código. A v6.20.7 de pareamento segue como candidata independente.

Testes no Chromium com dados simulados confirmaram 1709 Bipé, local 1501, seriado 7796, terceiro código e renomeação no cadastro. A prévia LAN foi conferida sem emitir pedido. Sintaxe e CSP verificadas. Impressão física não verificada nesta aprovação. Em 16/12/2026, o domínio `erp.giocapo.com.br` retornou HTML idêntico ao index aprovado, confirmado byte a byte.

## Histórico de teste — v7.21.6 — 17/12/2026

Candidata sobre a v7.21.5, pendente de aprovação. O calendário mostra a data e o nome dos feriados fixos e móveis já definidos, usando o tooltip de movimentações com 70% de opacidade. Na consulta, feriados com registros mantêm a tabela abaixo do nome. Na edição e nas datas futuras, exibe apenas data e nome. O clique futuro continua bloqueado.

Chromium com dados simulados em 360 e 1360 px, nos temas claro e escuro. Conferidos Natal, Confraternização Universal, Sexta-feira da Paixão, Corpus Christi, dias comuns, edição, bloqueio de acesso futuro e fechamento por Esc. Sintaxe e hashes CSP validados. Sem mudança no banco, nas permissões ou no index.

## Histórico de teste — v7.21.5 — 17/12/2026

Candidata sobre a v7.21.4, pendente de aprovação. A versão publicada continua sendo a v6.20.8. Sem mudança no banco, nas permissões ou no index.

- Dados mantém mês, navegação e calendário fixos na troca de modo. O clique comprime levemente o botão no centro. O X ocupa o lugar do lápis e Salvar alterações aparece à direita, com ícone compacto no celular.
- Nos três comparativos, as quantidades aparecem em chips abaixo dos nomes e no centro das barras positivas em tom mais escuro. O percentual substitui a quantidade interna durante o hover. Zeros ficam nos chips.
- Equipamentos ganhou prévia imediata de Local e O.S. ao digitar, com as medidas do gerador de PDF de cada etiqueta. A prévia é limpa ao apagar o texto ou fechar.
- Chromium com dados simulados nos dois temas. Coordenadas comparadas em dez larguras de 320 a 1440 px e em fevereiro de quatro semanas. Conferidos os chips, o centro das barras, o hover, o fluxo de edição e as prévias LAN sem envio. Doze PDFs de Local e O.S. idênticos byte a byte aos da v7.21.4. Sintaxe e hashes da CSP validados. Impressão física pendente.

## Histórico de teste — v7.21.4 — 17/12/2026

Revisão sobre a v7.21.3. Numeração adotada para o novo HTML, pendente de aprovação. Sem publicação no index ou alterações de banco.

- Dados mostra uma tabela discreta com 70% de opacidade ao passar o mouse em dias consultáveis, com data, novos pedidos, devoluções e total. Usa os valores já carregados. Exclui futuro e modo de edição.
- Equipamentos → Impressão traz Impressão personalizada em primeiro lugar, destacada em amarelo, no lugar de Imprimir consumo. Mantém CPE - SP nas duas metades de 50 × 30 mm e o espaço de 3 mm. Um texto se repete. A primeira quebra de linha separa esquerda e direita. A prévia acompanha a digitação. Cada lado tem ajuste automático de linhas e fonte. Se o texto não couber a 4,5 pt ou houver símbolos incompatíveis com WinAnsi, a tela avisa antes de imprimir. Preservadas permissões, destinos e a origem interna `consumo` para compatibilidade LAN.
- Chromium com dados simulados nos dois temas, contagens com e sem registros, bloqueio futuro, prévia LAN desktop e mobile sem envio, PDFs locais, texto inválido, restrição de permissão, abertura de Local e O.S. Seis PDFs analisados quanto ao texto e às margens, incluindo 120 caracteres sem espaços e etiquetas diferentes. Sintaxe e CSP verificadas. Pendente validação física e aprovação. Cofre local indisponível.

## Histórico de teste — v7.21.3 — 17/12/2026

HTML candidato sobre a v7.21.2. A publicação aguarda aprovação. O index segue na v6.20.8. Migração `20261217183416` aplicada, ver `02_BANCO_DE_DADOS.md`.

- Calendário com dias futuros mais claros, sem hover ou abertura. O clique exibe “esse dia ainda não pode ser registrado”. A média considera os dias úteis completos do mês consultado, sem o dia selecionado, incluindo zeros. A contribuição divide pelo total de dias úteis do mês inteiro. Fins de semana e feriados de São Paulo capital são excluídos.
- Editar movimentações fica em Administração nas permissões individuais. O lápis aparece somente para quem tem acesso. O modo de edição marca em amarelo os dias disponíveis e em branco o selecionado. Controles de mais e menos substituem registrar e desfazer. O rascunho em memória aceita vários dias e meses e só grava ao salvar. X e Esc pedem confirmação se houver mudanças. Recarregar descarta o rascunho.
- Chromium com RPCs simuladas em temas claro e escuro, larguras de 320 a 1360 px. Verificados edição, saída, recarga, troca de mês, visibilidade por permissão, conflito, bloqueio futuro e desfazer normal. Com 10 e média 5, dezembro de 2026 deu +2,27% (22 dias úteis) e janeiro de 2027 deu +2,63% (19). Sintaxe e CSP verificadas. Falta validar a interface com sessão real. Cofre local indisponível na nuvem.

## Histórico de teste — v7.21.2 — 17/12/2026

HTML candidato sobre v7.21.1, pendente de aprovação. Cada operador desfaz os próprios pedidos e devoluções em ordem inversa independente no dia. Migração `20261217174447` aplicada e testada com rollback. Chromium com dados simulados em 1360 e 360 px confirmou os dois botões e a sequência intercalada. CSP e sintaxe verificadas. Index v6.20.8 preservado.

## Histórico de teste — v7.21.1 — 17/12/2026

Revisão da v7.20.9 pendente de aprovação. Dezembro de 2026 é o primeiro mês consultável em Dados. A seta anterior fica desativada nesse limite e a legenda de implantação aparece somente sob o calendário desse mês. As barras exibem destaque e contribuição apenas ao passar o mouse. Clique e toque não ativam nem fixam o efeito. Os valores e percentuais continuam acessíveis aos leitores de tela. Fórmula e banco preservados.

Testes no Chromium com dados simulados em desktop e toque emulado confirmaram os limites entre dezembro de 2026 e janeiro de 2027, a legenda condicional, o hover, a saída após clique e o toque sem destaque. Sintaxe e hashes CSP conferidos. O index permanece na v6.20.8. Cofre local indisponível.

## Histórico de teste — v7.20.9 — 17/12/2026

Ajustes sobre o HTML v7.20.8, ainda sem aprovação. A numeração v7.20.9 foi adotada para distinguir a revisão. A main continua com o index v6.20.8. A migração de movimentações `20261217162053` permanece inalterada.

- Em Dados, as subcategorias passam a usar chips estáticos em negrito, com KIT GNSS RTK e NTRIP GNSS RTK em maiúsculas. A legenda de cores foi reduzida em cerca de 30% e os avisos em cerca de 20%. O detalhe diário traz a seta de retorno à esquerda e a data à direita.
- Três gráficos verticais na mesma escala. As cinco cores pastel identificam as mesmas subcategorias em pedidos, soma e devoluções. Mouse, toque ou foco por teclado revelam a contribuição no centro da barra, reduzem a saturação em 40% e destacam o contorno em amarelo.
- Cálculo provisório conforme o exemplo do usuário, `100 × (valor − média) / valor / dias úteis do mês`. A média considera a mesma métrica nos demais dias úteis do mês até a data atual de São Paulo, incluindo zeros e excluindo o dia selecionado. O divisor inclui os dias úteis do mês inteiro, sem fins de semana e feriados da capital paulista. Sem amostra ou com valor zero, exibir “—”. Sem novos dados persistidos.
- Chromium com RPCs simuladas, telas de 320 a 1440 px, temas claro e escuro, mouse, teclado e toque emulado. Confirmados +2,27% para 10 com média 5 e 22 dias úteis, valores negativos, iguais à média, totais por subcategoria e caso zero. Testes de regressão de lançamento, desfazer, troca de aba e acesso, sintaxe e CSP passaram. Falta validar com sessão real e aprovar o HTML. Cofre local indisponível nesta sessão.

## Histórico de teste — v7.20.8 — 17/12/2026

A aba Dados foi reformulada em HTML candidato sobre a v6.20.8 da main, blob `5ce1e1b879d5496b51fc503489fdfd4845dd534d`. **Código pendente de aprovação, sem publicação no index.** A migração `20261217162053` já foi aplicada e testada no Supabase por autorização expressa. Ver `02_BANCO_DE_DADOS.md`. A candidata de pareamento v6.20.7 permanece independente.

- Substitui os gráficos antigos por contadores diários compartilhados de novos pedidos e devoluções, com cinco itens por categoria. Botões SVG registram uma unidade. O desfazer acompanha em ordem inversa os registros do próprio usuário no dia de São Paulo.
- O calendário mensal destaca fins de semana e feriados de São Paulo (capital). O verde usa saturações de 0, 10, 30, 50, 80 e 100%. Zero corresponde a dias sem registros. Nos demais, a participação do dia no mês é comparada à média dos dias com registros, com referência mínima de 10% do mês. Os cortes são 20%, 40%, 60% e 100% dessa referência. O detalhe diário mostra pedidos, soma por item e devoluções na mesma escala.
- Configuração por perfil e individual com `movements.view` e `movements.register`. Registrar inclui consultar. O painel de backup só aparece com pelo menos uma das permissões de exportar, importar ou apagar. A aba fica oculta sem acesso a nenhum dos dois blocos.
- Chromium com RPCs simuladas, temas claro e escuro, larguras de 320 a 1360 px, permissões isoladas, cliques rápidos, saída da aba durante gravações, desfazer, totais, troca de mês, feriados móveis, virada diária e revogação durante consulta. Sintaxe e hashes CSP verificados. Pendente validar a experiência com sessão real e aprovar o HTML. Cofre local indisponível na nuvem.

## Histórico de teste — v6.20.8 — 16/12/2026

Correção de identificação de produto nas etiquetas, sobre a v6.20.6 publicada (blob `569d6e081e46560d1e3129c4ac4055c691ef2808`). Remove a tabela fixa que dava prioridade às descrições dos exemplos Sankhya para 1709 e 7796. A função compartilhada por etiquetas Local EAN e seriadas usa o nome do produto cadastrado para todos os códigos. A v6.20.7 de pareamento segue como candidata independente.

Chromium isolado confirmou o PDF Local EAN com 1709 Bipé e local 1501, o PDF seriado 7796 com nome cadastrado, um código sem exceção e a atualização da etiqueta após renomear o cadastro simulado. Prévia LAN do 1709 conferida sem emissão de pedido. Sintaxe JS e CSP verificadas. Blob candidato `acb9768820cd182e7e11b7a4fda27001775c9927`. Registro anterior à aprovação.

## Em teste — v6.20.7 — 16/12/2026

Base publicada v6.20.6, index blob `569d6e081e46560d1e3129c4ac4055c691ef2808`. A candidata adiciona `lan.devices.pair` em Giocapo LAN. Administradores ativos e aprovados mantêm o pareamento e podem delegá-lo individualmente em Usuários → Permissões → Personalizadas. A concessão é independente de cargo e de `lan.devices.manage`. A permissão permite abrir o painel de pareamento; impressão e consulta de destinos continuam sujeitas às regras já existentes.

O SQL preparado atualiza `giocapo_lan_pair_station(text)` e a proteção de permissões delegadas, mantendo assinatura, grants e validação da digital. PGlite isolado verificou administrador, operador/consulta com concessão, perfil padrão, conta sem permissão, conta pendente/inativa, anônimo, digital inválida, idempotência, bloqueio de concessão delegada e revogação. Chromium com RPC simulada verificou matriz, acesso ao painel, pareamento e fechamento após revogação. Sintaxe e CSP verificadas.

HTML candidato: blob `72f0ba40155d26cca415f8e18dbbd64dc13683a4`. SQL pendente de aplicação e HTML pendente de publicação após aprovação. Nenhum dispositivo real foi pareado.

## Histórico preservado — v6.20.6 — 16/12/2026

O [commit 0b8bd3f](https://github.com/JoiaVCode/GiocapoERP/commit/0b8bd3fe3a0369bd08104cf787e368105ef19b64) promove o HTML aprovado a `index.html`. A migração `20261216174636_giocapo_account_interface_theme` foi aplicada antes da publicação. O Chrome, em desktop e mobile simulados, confirmou troca imediata, cache após falha, recuperação da sincronização e ausência de sombra e contorno. O banco de produção confirmou gravação e leitura para uma conta aprovada em uma transação revertida.

## Histórico preservado — v6.20.5 — 16/12/2026

Aprovação explícita do usuário. O HTML foi gravado em `index.html` na main em [1814dc6](https://github.com/JoiaVCode/GiocapoERP/commit/1814dc66219af46646fa2eb6220d3016a2226674), blob `855ee239ca113ba108a6fa6ca172520efa4c6775`. Consolida as candidatas v6.20.2 a v6.20.5 sobre a v6.20.1.

- Prévia LAN com seletor de 1 a 100 cópias, padrão 1, setas empilhadas e dimensões aproximadas de 43 × 30 px. Um único pedido contém o UUID, todas as páginas originais e a quantidade.
- Giocapo LAN 6.23.0 e limite móvel de 12 pedidos em 60 segundos por conta. A prévia conserva destino e quantidade durante a recusa, e o contador sincroniza entre abas. A liberação exige novo clique.
- Chromium com RPCs simuladas validou quantidades, duas páginas originais, recusa do 13º pedido, recarga, sincronização entre abas, destino indisponível, agente antigo, idempotência, impressão local, teclado e layouts de 320 e 1360 px. A validação física não foi confirmada nesta aprovação. Em 16/12/2026, o domínio `erp.giocapo.com.br` retornou HTML idêntico ao index aprovado, confirmado byte a byte.

## Histórico de teste — v6.20.5 — 16/12/2026

Seletor de cópias reduzido em aproximadamente 40% na largura e altura, para 43 × 30 px, sobre a candidata v6.20.4. Campo editável e setas empilhadas mantêm o estilo Giocapo. A altura do campo foi ajustada para centralizar os dígitos também no mobile. Chromium isolado validou as dimensões e o layout a 320 e 1360 px, cliques, teclado, limites de 1 a 100 e uma RPC simulada com dez cópias após clique duplo. CSP do CSS atualizada. Blob da candidata: `703fd0713fdb4bd15897067fc1b7e94772a5ca85`. Registro da candidata antes da aprovação.

## Histórico de teste — v6.20.4 — 16/12/2026

Refinamento visual sobre a candidata v6.20.3. O seletor Cópias da prévia LAN usa campo editável com duas setas empilhadas à direita, borda arredondada, cores do tema e destaque amarelo no foco. A seta superior aumenta a quantidade e a inferior diminui, respeitando o intervalo de 1 a 100. Os scripts são idênticos aos da v6.20.3. Chromium isolado conferiu cliques, teclado, limites, layout a 320 e 1360 px e uma RPC simulada com dez cópias após clique duplo. CSS com hash CSP atualizado. HTML candidato: blob `f5e2bd06f061a8db0533dd6e1b8292f9b4ce6aa2`. Aguardando aprovação e teste físico. A v6.20.1 segue publicada.

## Histórico de teste — v6.20.3 — 16/12/2026

Candidata sobre a v6.20.1 (index blob `8ba995bfc88378862cdf56025b375227656ef847`), em substituição à v6.20.2 de teste. O seletor Cópias na prévia LAN aceita inteiros de 1 a 100 e inicia em 1. Cada envio usa um UUID e uma RPC com as páginas originais e `p_copies`. Repetir a mesma tentativa preserva UUID, destino, páginas e quantidade. Os estados e as proteções contra duplicidade permanecem.

A migração `20261216163757_giocapo_lan_copies_and_rate_limit_6230` foi informada como aplicada e validada pelo responsável pelo Giocapo LAN 6.23.0. Após PT429 com `lan_rate_limit`, o aviso usa o prazo retornado pelo servidor e preserva a prévia, a seleção e a quantidade. O bloqueio LAN persiste por projeto e usuário no navegador e acompanha alterações entre abas. A liberação exige novo clique. A recusa por agente antigo permite ajustar as cópias ou o destino na prévia.

Chromium isolado com sessão e RPCs simuladas validou 1, 10 e 100 cópias, entradas inválidas, duas páginas originais, RPC única, recusa do 13º pedido, prazos de 45, 23 e 1 segundo, liberação manual, recarga, duas abas, troca de destino, offline, agente antigo, clique duplo, retry com UUID original, impressão pelo navegador e layout de 320 px. Sintaxe e CSP conferidas. Candidata HTML: blob `d0286f211f9007abf514d04b897332cb161fc851`. Sem impressão física nos testes. Candidata sucedida pela v6.20.4.

## Histórico de teste — v6.20.2 — 16/12/2026

Candidata baseada na v6.20.1 (index blob `8ba995bfc88378862cdf56025b375227656ef847`), sem alteração do index publicado. Campo de quantidade ao lado esquerdo de Enviar para impressão, padrão 1 a cada prévia, somente dígitos com até dois caracteres e intervalo válido 1–99. Cada cópia inclui o conjunto completo de páginas, com UUID próprio; a verificação de duplicidade entre solicitações permanece e ocorre uma vez antes do lote, sem exigir confirmações entre cópias solicitadas no mesmo envio.

A API LAN consultada em modo leitura não recebe quantidade e impõe 12 pedidos/minuto por conta. A candidata preserva essa regra com envio sequencial e cadenciado, progresso, bloqueio durante o lote e interrupção das cópias restantes se fechar a prévia, ocultar a aba durante o envio, perder autorização ou ocorrer falha/resultado sem confirmação. Nenhum reenvio automático. Quantidades altas podem exigir vários minutos e aba visível. Sem mudança de Supabase ou Windows. A opção de quantidade nativa exigiria evolução coordenada e não integra esta candidata.

Chromium isolado com dados, API e relógio simulados validou padrão, sanitização e bloqueio de zero/vazio, 3 cópias sem duplicidade por clique duplo, confirmação de repetição, duas páginas por cópia, interrupção por envio incerto, 99 cópias respeitando a cadência e cancelamento de restantes; layout confirmado a 320 px. Sintaxe e CSP conferidas. HTML candidato: blob `f03454e2f37a9e91fb20b6612fb62d1f1773ff45`. Candidata substituída pela v6.20.3.

## Histórico preservado — v6.20.1 — 16/12/2026

Aprovada explicitamente pelo usuário, com base na v6.20.0. HTML gravado na main em [53b5b02](https://github.com/JoiaVCode/GiocapoERP/commit/53b5b0213635bbb9241db02c9803a9e6159e64ff) (blob `8ba995bfc88378862cdf56025b375227656ef847`).

- Prévia LAN inicia em 824 × 240 px no desktop, 103 × 30 mm no mobile. Reutiliza a regra de identificação móvel existente, inclusive viewport até 700 px.
- Alternância manual preservada; cada nova abertura recalcula o padrão. Bitmap original, PDF local, integração e demais funcionalidades v6.20.0 permanecem.
- Testes isolados Node: desktop, viewport estreito, Android, iPad, UA data e viewport móvel; alternância, reabertura, conservação do payload simulado, sintaxe e CSP confirmadas. Sem alteração no banco ou no agente Windows. Impressão física não testada. Domínio conferido em 16/12/2026: a requisição de `https://erp.giocapo.com.br/?v=6.20.1` retornou HTML idêntico ao publicado, confirmado byte a byte.

## Histórico preservado — v6.20.0 — 16/12/2026

Aprovação explícita do usuário. HTML publicado na `main` em [9bf8827](https://github.com/JoiaVCode/GiocapoERP/commit/9bf88275e2a6f96c0f72536f272f57cc96843420), sobre a v6.19.20. As revisões provisórias v6.19.21 são consolidadas nesta versão.

- Prévia LAN antes do envio, renderização nítida, dimensões 103 × 30 mm por padrão, botão indicador mm/px, envio original 824 × 240 pixels.
- Integração Giocapo LAN v6.22.0: múltiplos computadores, lista online/offline, seleção lembrada por usuário/projeto, gerenciamento e pareamento administrativo, permissões específicas, status por pedido e confirmação de novas tentativas. Impressão local, dimensões e formatos preservados.
- A migração `20261216123258_giocapo_lan_rename_print_api_6220` foi informada como aplicada e validada na entrega do agente; não houve nova alteração de banco ou Windows.
- Evidências anteriores em Chromium isolado com sessão/fila simuladas: dez fluxos e preservação do payload, múltiplos dispositivos, isolamento, falhas, confirmação de repetição, limites, mobile e destino local. Ajuste final: sintaxe JS, CSP, abertura em mm, alternância e reinício validados em Node/checagem estática. Impressão física ainda não confirmada nesta aprovação. Em 16/12/2026, o domínio `https://erp.giocapo.com.br/` retornou HTML idêntico ao publicado na main (blob `3856063f38dd20fbdb5fb310b6475e4bb79f8357`), confirmando a publicação no site.

## Histórico de teste — v6.19.21 — 15/12/2026

Base v6.19.20. HTML entregue separadamente para validação, sem aprovação nem publicação desta versão. Em LAN, `previewLanLabel` reutiliza “Gerando etiqueta...” e exibe todas as páginas rasterizadas (824 × 240). Apenas “Enviar para impressão” chama `sendLanLabel` com as mesmas imagens. A engrenagem abre Dispositivo de impressão e a lista substitui o menu no mesmo painel, com seta de retorno. Zebra do estoque é o único destino, pré-selecionado. Múltiplos agentes exigirão roteamento futuro. Impressão local, PDFs, Supabase e agente permanecem inalterados.

Chromium com sessão e fila simuladas (320, 390, 740 e 1440 px) validou menu, cancelamento e navegação. Dez casos de equipamentos, acessórios, avulsas e kits confirmaram igualdade entre pixels e páginas enviadas e apenas um pedido no duplo clique. Pendentes validação do usuário e impressão física.

## Histórico preservado — v6.19.20

Aprovada em 15/12/2026. O commit [8f69c93](https://github.com/JoiaVCode/GiocapoERP/commit/8f69c935d038a057334172746c090cf953cd7038) promoveu o HTML aprovado a `index.html` sobre a v6.19.19.

- Tema claro por padrão e modo escuro em grafite, com seletor no perfil. Preferência local por conta e navegador, sem alteração no banco ou na estrutura dos registros.
- Cabeçalho com marca branca sombreada, curvas de nível sem marcações fixas e medição manual no desktop. Novo ícone de Equipamentos e contraste reforçado nos diálogos do tema escuro.
- Testes locais no Chrome com contas simuladas em 1440, 390 e 320 px verificaram CSP, troca de tema por clique e teclado, recarga, isolamento entre contas, estilos dos 17 diálogos, medição com Shift e Esc e ausência de medição por toque. O desempenho no Moto E7 físico ainda não foi validado.

## Histórico preservado — v6.19.19

Aprovada em 15/12/2026. O commit desta atualização promove o HTML aprovado a `index.html` na `main`, com base na v6.19.18 (`13affe8`).

- Cabeçalho e skeleton usam curvas de nível em SVG. No desktop, a medição mostra pixels CSS em tempo real, com até três pontos, trava angular de 45° via Shift e limpeza via Esc. As linhas confirmadas permanecem ao sair do mapa.
- No celular, a arte fica com 35% de opacidade e sem interação por toque.
- A validação local no Chrome cobriu a atualização das distâncias, os encaixes horizontal, vertical e diagonal, a troca imediata do cursor e a ausência de medição por toque em tamanhos de tela emulados.

## Histórico preservado — v6.19.18

Aprovada em 11/12/2026. O commit desta atualização promove a candidata aprovada a `index.html` na `main`, com base na v6.19.17 (`6a5fc0e`).

- Vidro fosco nos fundos e painéis, com desfoque real no desktop compatível e gradientes estáticos no celular. A estrutura de exibição dos dados e os controles foram preservados.
- Cabeçalho com curvas de nível e poligonal interativa, marca CPE em SVG embutido e sombras ajustadas na marca e no título. O mapa também aparece no skeleton de sessão.
- A validação local no Chrome conferiu controles e dimensões, ausência de desfoque no mobile e realce por ponteiro, foco e toque emulado. O desempenho no Moto E7 físico segue sem validação documentada.
- O `index.html` da v6.19.18 dispensa `assets/logo.png`. Um rollback isolado para a v6.19.17 exige restaurar o PNG junto com o HTML.

## Histórico preservado — v6.19.17

Aprovada em 11/12/2026. O commit desta atualização promove o HTML aprovado a `index.html` na `main`. A base é a v6.19.16 (`b9cd813`).

- Login responsivo com identidade CPE/Giocapo e relevo topográfico estático. Grão e reflexos aparecem somente no fundo branco do cartão “Acesse sua conta”.
- Chrome validou a navegação entre as telas de acesso, o controle de exibição de senha e a calculadora em quatro tamanhos de tela com autenticação simulada. O acabamento final foi conferido em desktop e celular.
- Os scripts são idênticos aos da v6.19.16. A assinatura CSP do CSS foi conferida.

## Histórico preservado — v6.19.16

Aprovada em 11/12/2026. Publicação em `b9cd813`, com base na v6.19.15 (`0ccc7e5`).

- O skeleton permanece visível durante a verificação e entre tentativas. Em caso de falha com conexão, o ERP tenta novamente após 2,5 segundos. A reconexão retoma a verificação.
- Reprovação e desativação confirmadas mostram mensagens específicas com orientação de contato. Perfil pendente ou ausente continua bloqueado no skeleton. Ausência de sessão confirmada abre o login.
- Chrome com respostas simuladas validou novas tentativas de sessão e de perfil, reconexão, desativação, reprovação, perfil pendente ou ausente e recuperação de senha. A validação não usou contas de produção.
- Foram atualizadas as assinaturas dos blocos CSS e JavaScript na CSP do HTML. A versão não exige migração de banco.

## Histórico preservado — v6.19.15

Aprovação em 07/12/2026. Publicação em `0ccc7e5`, com base na v6.19.14 (`9e52788`).

O PDF de 103 × 30 mm usa o padrão dos exemplos Sankhya para impressão local e LAN. Nos seriados, inclusive na identificação individual de kit, o QR contém a série e a legenda reúne série, código e descrição. O EAN-13 apresenta dígitos agrupados, código e descrição. Acessórios e N/S preservam Local à esquerda e recebem o novo EAN à direita. A página adicional de Local e as etiquetas avulsas de Local mantêm o desenho anterior.

Na v6.19.15, os códigos 1709 e 7796 usavam descrições dos exemplos. A v6.20.8 removeu essas exceções.

Em Chromium com dados simulados, a leitura digital dos bitmaps LAN confirmou os dois EANs e o QR da série. A comparação com a v6.19.14 confirmou igualdade nas três áreas de Local. A impressão física desta versão segue sem verificação documentada.

## Histórico preservado — v6.19.14

Aprovação em 07/12/2026. O commit desta atualização promove ao `index.html` da `main` o mesmo HTML entregue para validação.

- **Navegação.** No celular, a área de início do gesto que puxa a barra lateral passou de 48 a 60 px CSS a partir da borda esquerda (+25% só para a direita). O limite esquerdo, a largura visível e o gesto de fechar permanecem iguais.
- **Validação.** Chromium com toque e sessão simulados verificou as bordas de abertura, o fechamento, a rolagem vertical, o modal aberto e a ausência do gesto no desktop. A aprovação foi explícita. Não houve relato detalhado de teste em aparelho nesta conversa.
- **Base.** v6.19.13 na `main` em `fd92326`. Hash da CSP do script recalculado.

## Histórico preservado — v6.19.13

Aprovação em 04/12/2026. O commit desta atualização publica no `index.html` da `main` o mesmo HTML entregue para validação.

- **ERP.** Botão único por ação e escolha de destino no perfil do computador. No celular, todas as ações de etiqueta autorizadas usam LAN.
- **PC âncora.** GiocapoZebra v6.19.11, com suporte a páginas rasterizadas a partir dos PDFs da impressão local.
- **Supabase.** Fila de impressão com suporte a todos os tipos de etiqueta desta versão e preferências protegidas por conta. As migrações já foram aplicadas.
- **Validação registrada.** Testes em navegador com fila simulada cobriram nove fluxos, igualdade da imagem derivada do PDF local, sincronização entre contextos, contas distintas, falha de gravação e impressão móvel em LAN com a conta configurada para impressão local no computador. Os testes SQL cobriram isolamento, validação dos valores e perda de acesso após desativação.
- **Validação física.** O piloto teve confirmação de saída na Zebra. O registro de aprovação da v6.19.13 não detalha uma nova conferência física de cada tipo de etiqueta e dos respectivos códigos.

## Histórico preservado — piloto v6.19.9

**Aprovação anterior em 04/12/2026.** [Commit de publicação do piloto](https://github.com/JoiaVCode/GiocapoERP/commit/d22490f39b1201de42858fbb018a266d59d930ca).

O usuário confirmou a impressão física no piloto e aprovou o fluxo remoto. O `index.html` recebe o mesmo HTML que foi testado. **Pendência:** ajustar a formatação da etiqueta ZPL para corresponder à etiqueta de identificação impressa pelo navegador e validar o resultado na Zebra.

## Histórico preservado — v6.18.9

**Versão aprovada em 02/12/2026.** Publicação no [commit `1defe95`](https://github.com/JoiaVCode/GiocapoERP/commit/1defe95d10ecf8ab988e3f50608e0f79b32f417e).

O index.html da main contém o HTML aprovado. Os testes em Chromium com CSP ativa cobriram a animação inicial, a transição para login, a falha de conexão e os estados de acesso da conta.

## Histórico preservado — v6.18.8

**Versão aprovada em 02/12/2026.** Publicação no commit `18113a4`.

Os quatro atalhos foram verificados no Chromium com CSP ativa, conferindo a contagem de páginas do PDF e o modo de abertura selecionado. Também foi verificada a geração com local ausente. A impressão física na Zebra não foi validada nesses testes.

Na data da aprovação, o `index.html` da `main` ainda estava na v6.18.7 (commit `9fce08f`). A v6.18.8 foi publicada no `index.html` da `main` no mesmo commit que atualiza este registro.

## Histórico preservado — aprovação anterior da v6.18.7

**Versão aprovada naquele momento: v6.18.7 — aprovação explícita em 27/11/2026.**

Implementação registrada na `main` no commit [`9fce08f`](https://github.com/JoiaVCode/GiocapoERP/commit/9fce08f92431a98678bf71dbc84070f15804b5f9).

## Estado atual e validação da v6.18.7

A CSP em modo de bloqueio está presente nos dois HTMLs na `main`. Em Chromium foram verificados o bloqueio de script não autorizado, o carregamento da biblioteca com SRI, a calculadora de visitante, o indicador de força da senha e o redirecionamento do Histórico. A publicação no domínio, a sincronização entre contas reais e a impressão física na Zebra não foram verificadas nesta aprovação. `frame-ancestors` continua dependente da configuração de cabeçalhos da hospedagem. Proteção contra senhas vazadas e isolamento de leitura por módulo não fazem parte da entrega.

## Histórico preservado — aprovação anterior da v6.18.5

**Versão aprovada naquele momento: v6.18.5 — aprovação explícita em 10/11/2026.**

Base: `v6.18.4` aprovada; entrega aprovada é a revisão de `v6.18.5.html` com carregamento discreto e mensagens específicas. O usuário informou funcionamento geral e aprovou a revisão. Isso não comprova individualmente todos os testes físicos ou de dispositivos.

A migração `giocapo_v6_18_5_require_active_approved_access` foi aplicada em 09/11/2026; o ajuste visual de 10/11 não exigiu nova alteração no banco. Commit de publicação do HTML v6.18.5 não conferido nesta aprovação; não presumir publicação por este registro.

## Estado atual e próxima implementação

A v6.18.5 revisada está oficialmente aprovada e é a próxima base de desenvolvimento. Foram concluídos ativo + aprovado, correção das telas brancas, limpeza operacional na perda de acesso, descarte de respostas antigas, recuperação por aprovação/reativação e mensagens individuais com loader discreto.

Evidência: 36 verificações de acesso/interface no Chromium isolado, 27 verificações de regressão e 39 testes de eventos, sem erros de página no conjunto final. SQL real: 12 combinações operator/admin × ativo/inativo × pending/rejected/approved, verificando permissões, is_admin e leituras RLS; aprovação/rejeição por RPC com papel authenticated também conferidas. Dados sintéticos revertidos. O usuário informou funcionamento geral e aprovou; não atribuir execução individual de impressão física ou todos os dispositivos sem relato.

Próxima implementação planejada: v6.18.6 — SRI/integridade do script Supabase, avaliação da proteção contra senhas vazadas e preparação de CSP. A CSP efetiva exige etapa posterior com testes; isolamento de leitura por módulo continua fase arquitetural futura. Revisão de grants e remoção de sankhya.view seguem pendentes.

A limpeza do cache na perda de acesso/logout, anteriormente pendente, está implementada na v6.18.5. Não existe modo operacional offline nesta versão: perder conexão/verificação bloqueia visualização e descarta edições não sincronizadas. O limite de detecção depende do navegador/rede, sem garantia instantânea.

Esta aprovação atualiza somente os Markdown pertinentes na memory por commits diretos na main, conforme autorização permanente. Nenhum código ou banco foi alterado para documentar.

## Histórico preservado — estado anterior à aprovação da v6.18.5

As seções seguintes descrevem versões e decisões anteriores. Referências a versões futuras nestas seções descrevem o planejamento daquela época.

**Versão atual aprovada: v6.18.4 — aprovação explícita em 09/11/2026.**

Aprovação registrada após o usuário confirmar, pelo Console do site com conta limitada, a rejeição das oito tentativas independentes: `location`, `series`, `type`, `hce`, `balance`, `code`, `codeId` e `productId`. O servidor respondeu “Alteração incompatível com a ação autorizada: products.edit”.

Base de desenvolvimento: arquivo único `v6.18.4.html` entregue nesta conversa. Commit correspondente à v6.18.4 não consultado nem confirmado; não presumir publicação no GitHub. A aprovação original foi documentada no contexto; a autorização vigente acima determina manutenção automática dos Markdown pertinentes na pasta `memory/`.

## Estado atual e próximos passos

A v6.18.4 está oficialmente aprovada e passa a ser a base de desenvolvimento. Correção HTML entregue e migração SQL aplicada. A v6.18.3 permanece como etapa anterior aprovada de prevenção de XSS.

Verificação: 76 casos HTML/SQL, 27 verificações de regressão e 39 testes de eventos, sem erros de página no conjunto final. Teste manual reportado: todas as oito tentativas independentes pela conta limitada foram recusadas. Não foi relatado resultado individual dos testes manuais de categorias, impressão física, dispositivos móveis ou sincronização em duas sessões; aprovação não deve ser convertida em alegação desses testes.

Próxima implementação planejada: v6.18.5, padronizar ativo/aprovado nas verificações operacionais, preservando consulta do próprio cadastro pendente e aprovação administrativa. Permanecem planejados SRI/senhas, CSP progressiva e isolamento de leitura por módulo; também pendem limpeza do cache no logout, revisão de grants e remoção de sankhya.view.

A aprovação foi registrada nos seis Markdown de contexto. Esta cópia em `memory/05_ESTADO_ATUAL.md` é atualizada por solicitação explícita posterior do usuário; não implica autorização geral para futuras escritas no GitHub. Não alterar código ou banco apenas para documentação.

## Histórico preservado — estado aprovado anterior, v6.18.3

O conteúdo seguinte descreve o estado anterior; as seções acima definem o estado vigente da v6.18.4.

**Versão atual aprovada: v6.18.3 — aprovação explícita em 09/11/2026.**

Commit confirmado no `main`: `96da47f756cfe52abe5b15a19d61808d342651a3` (`v6.18.3`, de 06/11/2026). O blob do HTML entregue coincide com o `index.html` desse commit: `a3c2943bd89498acd6534aa69719f56a01ae71f4`.

## Estado atual e próxima implementação

A v6.18.3 está oficialmente aprovada. O HTML foi entregue, o main contém o commit correspondente e a validação de IDs do Supabase foi aplicada em 06/11/2026. Não houve modificação de código ou banco apenas para atualizar esta documentação.

Concluído: 39 handlers dinâmicos convertidos, escape de atributos, validação de IDs nas entradas de estado, restauração em falhas e validação SQL reforçada.

Validação registrada: 27 verificações isoladas no Chromium, 39 testes de despacho de eventos e verificações SQL após migração, sem erros de página no conjunto final. O usuário confirmou cadastro de Local/Série com marcação exibida literalmente e sincronizado na v6.18.3. Não há relato detalhado de homologação física Zebra, de todas as contas ou de dispositivos móveis; a aprovação não é evidência da execução individual desses testes.

Próxima implementação planejada: v6.18.4, restringir `products.edit` aos efeitos legítimos de categoria, preservando a normalização necessária dos equipamentos. Depois: ativo/aprovado, SRI/senhas, CSP progressiva e isolamento de leitura por módulo. Permanecem os demais riscos da auditoria fora do escopo da v6.18.3 e a remoção pendente de `sankhya.view`.

Documentação: seis arquivos atualizados; escrita no GitHub impedida por HTTP 403 da integração. A instrução posterior do usuário dispensa inclusão no repositório; a documentação deve ser mantida somente no contexto. A aprovação e esta atualização não fazem merge automático.

## Histórico preservado — fotografia de 06/11/2026 anterior à implementação

As informações abaixo descrevem a v6.18.2 e o planejamento daquele momento. Afirmações como “atual”, “não aplicado” ou “próxima etapa” nesse registro são históricas; o estado vigente é o registrado acima.


**Fotografia em:** 06/11/2026  
**Versão atual aprovada:** v6.18.2  
**Estado:** preparação documental para iniciar correções de segurança; nenhuma delas foi aplicada.

## Código e repositório

- Repositório: `JoiaVCode/GiocapoERP`, branch `main`.
- Commit consultado: `2a6b14e93430211ea838590f1b0cb267c426e13d`, mensagem `v6.18.2`.
- O HTML anexado pelo usuário é um arquivo único com 390.224 bytes e 6.659 quebras de linha; seu Git blob SHA é `9f93435fc47022bbad1516af1c756ee943555f84`, coincidente com o blob informado para o `index.html` do `main`.
- O front-end contém CSS e JavaScript inline, além da biblioteca `supabase-js` 2.117.2 servida por CDN. O levantamento anterior encontrou 159 manipuladores inline e 39 chamadas de `innerHTML`; esses totais são métricas da auditoria registrada, não uma recontagem feita para este documento.
- Não foi encontrada referência a Sankhya no HTML atual.
- A ausência de CSP/SRI foi observada no HTML. Cabeçalhos efetivamente retornados pela hospedagem ainda não foram verificados nesta consolidação.

## Supabase

- Projeto ativo em PostgreSQL 17.6, região `sa-east-1`.
- Cinco tabelas públicas, todas com RLS habilitada: `app_state`, `app_users`, `role_permissions`, `user_change_requests`, `erp_audit_history`.
- Dados operacionais: estado versão 3, revisão 293, 56 produtos, 66 códigos, 119 equipamentos, 1 kit (242 registros com ID); estado atualizado em `2026-11-05T16:46:00.397917+00:00`.
- Cinco perfis registrados, todos ativos e aprovados; composição consultada anteriormente: um admin, três operators e um viewer. Nenhum e-mail/nome é incluído aqui.
- Há 14 migrações listadas, última `20261030010647_giocapo_admin_audit_history`.
- Achados principais: leitura de `app_state` não isola por módulo; a validação de IDs não restringe formato; `products.edit` aceita alterações em equipamentos ligados ao produto; há diferença entre condição `active` da policy de leitura e condição `active + approved` da função de autorização.
- `save_giocapo_state` é `SECURITY DEFINER`, exige auth, ação válida e permissão, valida JSON e diff, trava a linha e confere a revisão antes da gravação. Advisor alerta sobre a exposição a authenticated, exigindo revisão de ACL/função; a classificação não é prova isolada de exploit.
- A auditoria anterior registrou proteção de Auth contra senhas vazadas desativada, três avisos de initplan RLS e dois índices sem uso.

## Correções: estado e próxima etapa

**Nenhuma correção de segurança foi iniciada ou aplicada.** O planejamento disponível prevê:

1. **v6.18.3 — XSS e IDs:** reforçar validação no banco e entradas locais/importadas; remover handlers com dados dinâmicos; revisar renderização HTML; manter CSP inalterada. É a próxima etapa planejada, não uma versão já criada.
2. **Depois:** corrigir `products.edit`, padronizar ativo/aprovado, avaliar SRI e proteção de senha, refatorar e implantar CSP progressivamente.
3. **Etapa arquitetural posterior:** restringir leitura por módulo.

## Riscos que devem guiar a implementação

- A mudança de eventos/renderização tem impacto alto no HTML; exige regressão de edição, duplicação, exclusão, filtros, grupos, montagem/edição de kits, gestão de usuários, importação e etiquetas.
- O servidor precisa rejeitar IDs inválidos mesmo quando a requisição não passa pelo HTML.
- A normalização de equipamentos durante edição de categorias de produto é uma exceção legítima que não pode ser quebrada na correção de `products.edit`.
- CSP estrita prematura pode bloquear eventos, estilos, Auth/Realtime, downloads/blob e impressão; só ativar depois de homologar e confirmar suporte a cabeçalhos HTTP.
- Separar leituras por módulo pode afetar sincronização, importação/exportação, montagem de kits e versões antigas abertas em outros dispositivos.

## Critérios de teste já propostos

- ID válido aceito; ID com aspas/marcação rejeitado pela API/banco.
- Texto contendo markup aparece como texto, sem executar script.
- Edição, duplicação, exclusão e agrupamentos de equipamentos continuam funcionando.
- Montagem, edição e impressão de kits continuam funcionando.
- Importação válida preserva relações; importação com ID inválido é bloqueada com mensagem clara.
- Operações de usuário/permissão, login, recuperação de senha e sincronização entre sessões continuam funcionando.
- Impressão simples, dupla e Ctrl/Cmd+clique deve ser testada; impressão física Zebra ainda exige teste real.
- Testes devem usar contas descartáveis e dados sintéticos. Não declarar teste real de contas, dispositivos ou impressora sem execução correspondente.

## Confirmações ainda necessárias antes de mudanças

- Confirmar backup restaurável e ambiente de teste isolado; a auditoria não demonstrou ensaio de restauração.
- Confirmar o cabeçalho de segurança e o mecanismo de publicação atualmente servidos pelo domínio.
- Verificar migração/backup de dados antigos e todos os geradores de IDs antes de adotar regex.
- Definir como homologar CSP e como reverter eventual mudança estrutural de banco.
- Revalidar grants excessivos, ACL e exposição do schema `app_private` por meio das configurações reais de API.
- Confirmar testes físicos da Zebra e testes em dispositivos móveis.

