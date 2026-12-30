# Giocapo ERP — regras de negócio e decisões operacionais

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

## Prévia LAN e pesquisa — v8.22.7 — 30/12/2026

A prévia de etiquetas e de PDF A4 pode abrir assim que o conteúdo estiver pronto e a autorização tiver sido reconferida. A abertura não envia o trabalho. Permanecem a confirmação de envio e os controles de cópias e permissões. Em Equipamentos, pesquisa vazia ou com espaços mantém os filtros de disponibilidade e categoria.

## Revogação LAN — v8.22.6 — 28/12/2026

Somente administradores ativos e aprovados podem remover pareamentos. A confirmação exclui a autorização de todas as filas da estação e preserva os vínculos do histórico. O banco bloqueia a remoção se houver trabalhos em fila nos últimos 15 minutos ou em processamento nos últimos 2 minutos. Para retomar o acesso é necessário novo pareamento.

## Postagem e impressão — v8.22.5 — 23/12/2026

- `shipping.use` permite operar e acessar etiquetas próprias. A administração de departamentos e cartões compartilhados também exige `shipping.manage`. Cartões aceitam de 8 a 10 dígitos, inclusive zeros iniciais. Arquivar preserva o histórico.
- Departamento e cartão são obrigatórios, inicialmente sem escolha. O último par enviado com sucesso vira padrão. O remetente é lembrado ao selecionar e o modelo ao gerar a prévia. O destinatário começa vazio em nova postagem. Remetentes, destinatários e embalagens salvos são privados por conta. Dados iguais não duplicam cadastro. O mesmo nome com dados diferentes pede confirmação.
- Digitar ou colar o CEP com ou sem hífen busca endereço, bairro, cidade e UF. O retorno pode substituir valores anteriores e preserva nome, número e correções feitas durante a espera. Selecionar cadastro salvo não consulta o ViaCEP. Se o resultado for parcial, completar os campos. Em falha ou CEP inexistente, revisar manualmente. A busca expira em seis segundos. Salvar um cadastro continua sendo uma ação explícita.
- Pré-postagem manual com serviço inicial 03220 e DC-e. Altura, largura e comprimento mínimos de 1, 10 e 15 cm, respectivamente. Máximo de 100 cm por lado e soma entre 21,4 e 200 cm. Peso manual em gramas, fora do cadastro da embalagem. Produto por busca ou texto livre, com quantidade e valor unitário manual.
- Confirmar o envio não imprime. Em caso de dúvida sobre a criação, verificar o histórico e o SGPWeb antes de repetir. Para reimprimir, usar o registro existente. Histórico com busca por código ou destinatário, filtro por data de São Paulo, ordenação e cinco registros por página. Paginar conserva a seleção. Alterar os filtros limpa a seleção.
- DACE embutida em folha Carta com uma etiqueta central ou até quatro em grade, da esquerda para a direita e de cima para baixo. DACE separada com um PDF original preservado ou dois originais reunidos em duas linhas. Se a composição falhar, conferir o PDF original sem recriar o objeto.
- LAN 6.24.0 com escolhas independentes para térmica e A4 por projeto e conta no navegador. Selecionar por `device_id`. Para postagem, somente fila A4 online. Atualizar ao abrir, a cada quatro segundos enquanto visível, ao recuperar foco e antes do envio. Nunca trocar de destino automaticamente. Enviar o PDF da prévia com 1 a 30 páginas, até 8 MiB e sem senha. De 1 a 100 cópias por pedido, limite conjunto de 12 pedidos em 60 segundos. Em timeout, consultar o mesmo UUID. Repetição manual da tentativa não confirmada conserva arquivo, UUID, destino e cópias. Após recarregar, conferir a fila. O estado submitted indica entrega ao Windows e ainda exige conferência física.

## Movimentações e etiquetas — v7.21.6 — 17/12/2026

- O dia fecha pela data do servidor em São Paulo. Registro normal vale para o dia atual. O desfazer percorre em ordem inversa os lançamentos próprios de cada categoria de forma independente.
- Consultar e registrar têm permissões distintas. Registrar inclui consulta. Editar movimentações é privilégio de administrador ou concessão individual por administrador. Backup e dados locais aparecem somente com uma das permissões de exportar, importar ou apagar.
- A média usa os demais dias úteis completos do mês consultado até a data atual e inclui dias com zero. A contribuição usa o total de dias úteis do mês como divisor final. Fins de semana e feriados da capital paulista ficam fora da contagem de dias úteis.
- Dezembro de 2026 é o primeiro mês consultável. Dias futuros exibem o aviso de bloqueio ao clique. Tooltip de feriado pode informar o nome antes da data.

## Regra vigente do nome nas etiquetas — v6.20.8 — 16/12/2026

A legenda usa o nome cadastrado do produto para todos os códigos, incluindo 1709 e 7796. A regra substitui as exceções pelos exemplos Sankhya registradas na v6.19.15. Código, EAN, QR e local mantêm sua origem anterior.

## Regras vigentes das cópias e do limite LAN — v6.20.5 — 16/12/2026

O padrão é uma cópia por prévia. Cada envio comporta até 100 cópias completas e ocupa uma vaga na janela móvel de 12 pedidos em 60 segundos por usuário. Repetir a mesma tentativa conserva UUID, destino, páginas e quantidade. Após PT429, o prazo local fica separado por projeto e conta e sincroniza entre abas. Expirar libera a ação quando as demais condições estiverem atendidas. O envio depende de clique explícito. O estado submitted indica entrega ao spooler.

## Regras vigentes da escala de prévia LAN — v6.20.1 — 16/12/2026

Na abertura de cada prévia, usar px no desktop (824 × 240) e mm no mobile (103 × 30). A classificação usa a regra existente de impressão (viewport ≤ 700 px ou dispositivo móvel identificado). A alteração manual dura apenas até a próxima abertura. Esta regra substitui o padrão universal em mm da v6.20.0; demais regras da impressão LAN permanecem vigentes.

## Regras da impressão LAN — v6.20.0 (padrão de escala substituído pela v6.20.1) — 16/12/2026

A prévia é obrigatória e inicia em mm, mesmo após alternância para px em uma abertura anterior. O clique em enviar é a autorização do pedido; fechar/cancelar a prévia não imprime. A seleção local é separada por projeto e usuário e somente dispositivos online podem receber novas solicitações. Não trocar automaticamente o destino indisponível. Repetições exigem conferência explícita; resultado incerto não dispara reenvio automático. Acesso ao gerenciamento não concede impressão; pareamento exclusivo de administrador ativo/aprovado. A impressão local e os formatos de etiqueta vigentes permanecem como antes; no celular, LAN obrigatório.

## Regras da verificação de sessão — v6.19.16, 11/12/2026

- Falhas temporárias e perfis ausentes ou pendentes mantêm o skeleton e a área operacional bloqueada. Com conexão, a nova tentativa é agendada 2,5 segundos após a falha. Quando o navegador fica offline, a verificação retoma ao reconectar.
- Somente cadastro reprovado ou conta aprovada com atividade desmarcada recebe a tela explicativa. A orientação é contatar um administrador para revisar a reprovação ou solicitar a reativação.
- Em operação normal, o monitor mantém a consulta a cada 10 segundos e o bloqueio após mais de 30 segundos sem verificação válida. A liberação da área exige um perfil ativo e aprovado.

## Etiquetas — v6.19.15, 07/12/2026

Na v6.19.15, os códigos 1709 e 7796 usavam descrições dos exemplos. A v6.20.8 removeu essas exceções. O QR codifica somente a série. A descrição e o código aparecem nas legendas.

## Destino de impressão e preferências individuais — v6.19.13

Aprovação em 04/12/2026.

- Toda nova preferência individual do ERP deve sincronizar pela conta no Supabase. A conta deve recuperar a preferência ao entrar por outro computador ou navegador. Tema claro/escuro é um exemplo futuro.
- No computador, a conta escolhe impressão local ou LAN em **Perfil → Configuração de impressão**. A impressão local é o padrão até a primeira escolha. O navegador pode importar a opção da v6.19.12 se a conta ainda não tiver uma escolha no Supabase. Uma opção já salva no Supabase tem prioridade.
- No celular, o destino é sempre LAN. A preferência de computador da conta é preservada.
- O destino se aplica a equipamentos seriados, sem série e acessórios, kit completo, identificação e local em kits, e etiquetas avulsas de Local, O.S. e Consumo. Cada ação continua sujeita à permissão do respectivo módulo.
- Nos seriados, o clique normal gera a primeira página e `Shift` inclui a etiqueta de local. Na impressão local, `Ctrl` ou `Cmd` abre a prévia do PDF. Os dois destinos usam o mesmo PDF de origem.
- **Enviada à fila do Windows** indica aceite pelo spooler. Se o envio ficar sem confirmação, conferir a Zebra ou consultar o pedido no painel antes de solicitar outra impressão.

## Histórico preservado — piloto v6.19.9

**Aprovação anterior em 04/12/2026.** [Commit de publicação do piloto](https://github.com/JoiaVCode/GiocapoERP/commit/d22490f39b1201de42858fbb018a266d59d930ca).

A impressão remota cobre a identificação de seriados com QR da série e EAN-13. A estação busca a fila e usa a Zebra cadastrada no Windows. Pedidos ainda na fila expiram após 15 minutos. **Enviada à fila do Windows** indica aceite pelo spooler. Se o envio ficar sem confirmação, confira a impressora antes de solicitar outra etiqueta.

## Histórico preservado — v6.18.9

**Versão aprovada em 02/12/2026.** Publicação no [commit `1defe95`](https://github.com/JoiaVCode/GiocapoERP/commit/1defe95d10ecf8ab988e3f50608e0f79b32f417e).

Durante a verificação, o ERP exibe apenas espaços reservados. Se a verificação falhar, oferece nova tentativa. Contas pendentes, rejeitadas, desativadas ou ausentes recebem a mensagem correspondente.

## Histórico preservado — v6.18.8

**Versão aprovada em 02/12/2026.** Publicação no commit `18113a4`.

Para equipamentos seriados: clique simples → identificação no diálogo de impressão. Shift + clique → identificação e local no diálogo. Ctrl + clique → identificação em nova aba. Ctrl + Shift + clique → identificação e local em nova aba. A validação do local para a segunda etiqueta só é aplicada quando ela é solicitada.

Na data da aprovação, o `index.html` da `main` ainda estava na v6.18.7 (commit `9fce08f`). A v6.18.8 foi publicada no `index.html` da `main` no mesmo commit que atualiza este registro.

## Histórico preservado — aprovação anterior da v6.18.7

**Versão aprovada naquele momento: v6.18.7 — aprovação explícita em 27/11/2026.**

Implementação registrada na `main` no commit [`9fce08f`](https://github.com/JoiaVCode/GiocapoERP/commit/9fce08f92431a98678bf71dbc84070f15804b5f9).

## Regras de manutenção da CSP

Ao alterar um bloco de script ou estilo autorizado por hash, recalcular o hash correspondente antes de publicar. Ao atualizar a versão da biblioteca do Supabase, conferir seu hash SRI e atualizar a autorização correspondente na CSP. Links de recuperação recusados devem orientar a solicitação de novo e-mail, sem abrir a troca de senha com a sessão anterior.

## Histórico preservado — aprovação anterior da v6.18.5

**Versão aprovada naquele momento: v6.18.5 — aprovação explícita em 10/11/2026.**

Base: `v6.18.4` aprovada; entrega aprovada é a revisão de `v6.18.5.html` com carregamento discreto e mensagens específicas. O usuário informou funcionamento geral e aprovou a revisão. Isso não comprova individualmente todos os testes físicos ou de dispositivos.

A migração `giocapo_v6_18_5_require_active_approved_access` foi aplicada em 09/11/2026; o ajuste visual de 10/11 não exigiu nova alteração no banco. Commit de publicação do HTML v6.18.5 não conferido nesta aprovação; não presumir publicação por este registro.

## Regras da sessão e bloqueio na v6.18.5

- Operações e verificações administrativas pertinentes exigem conta ativa e aprovada. Contas pendentes/rejeitadas/desativadas/removidas não recebem dados operacionais.
- Criação pendente: informar que ainda não foi aprovada por administrador, orientar aguardar 24 a 48 horas ou contatar administrador. O prazo é orientação textual, não aprovação automática nem SLA implementado.
- Rejeição: informar que foi rejeitada por um administrador e orientar contato. Desativação/ausência: explicar indisponibilidade, possível exclusão/desativação e contato com administrador.
- Verificação normal de sessão usa o loader discreto anterior. Falha de conexão/verificação usa apresentação compacta.
- Detectada perda de acesso, bloquear a área, fechar modais, cancelar salvamentos agendados, limpar estado/DOM/caches controle_kits_v2 e v1 e arquivos de histórico em sessionStorage; interromper serviços operacionais e descartar respostas antigas.
- Aprovação/reativação permite recuperação pelo monitor ou Verificar novamente, com leitura nova do servidor, sem upload automático de cache anterior.
- Monitor: UPDATE do próprio perfil, consulta a cada 10 segundos, foco/retorno à aba e reconexão. Timeout do perfil: 8 segundos. Sem validação bem-sucedida por mais de 30 segundos, bloquear; offline também bloqueia.
- Temporizadores podem ser limitados em abas suspensas; não prometer bloqueio instantâneo. Servidor controla novas operações.
- Alterações não sincronizadas são descartadas no bloqueio. Requisições já enviadas podem ter sido processadas; não há reversão retroativa automática.
- Voltar ao login encerra apenas a sessão local, não os outros dispositivos.
- Não se recolhem dados já exportados, impressos ou copiados.
- Essas regras tratam perda de acesso à conta. Isolamento de dados por permissão de módulo continua etapa futura.

## Histórico preservado — estado anterior à aprovação da v6.18.5

As seções seguintes descrevem versões e decisões anteriores. Referências a versões futuras nestas seções descrevem o planejamento daquela época.

**Versão atual aprovada: v6.18.4 — aprovação explícita em 09/11/2026.**

Aprovação registrada após o usuário confirmar, pelo Console do site com conta limitada, a rejeição das oito tentativas independentes: `location`, `series`, `type`, `hce`, `balance`, `code`, `codeId` e `productId`. O servidor respondeu “Alteração incompatível com a ação autorizada: products.edit”.

Base de desenvolvimento: arquivo único `v6.18.4.html` entregue nesta conversa. Commit correspondente à v6.18.4 não consultado nem confirmado; não presumir publicação no GitHub. A aprovação original foi documentada no contexto; a autorização vigente acima determina manutenção automática dos Markdown pertinentes na pasta `memory/`.

## Regras vigentes da edição de produtos

- Sem mudança de categoria, `products.edit` não pode modificar nenhum campo de equipamento.
- Alteração de categoria exige uma categoria reconhecida e permite exclusivamente o resultado calculado pelo servidor.
- Acessório: série `N/S`, tipo vazio, HCE desativado e saldo mínimo 1 a partir do saldo anterior.
- Outras categorias: removem saldo. Receptor mantém tipo existente ou usa `RX` se vazio; demais limpam tipo. Coletora mantém HCE existente ou inicializa desativado se ausente; demais desativam HCE.
- Trocar Acessório por categoria seriada preserva `N/S`, conforme comportamento anterior; a série real deve ser definida pela edição de equipamento.
- Local, código, codeId, productId, IDs e campos adicionais não podem mudar independentemente por `products.edit`.
- Ter `equipment.edit` não libera alterações arbitrárias dentro de `products.edit`: a edição independente deve usar a ação própria.
- A validação é aplicada no Supabase e também protege requisições vindas de HTML antigo. HTML antigo pode sofrer recusa ao normalizar desnecessariamente numa renomeação; usar a base v6.18.4.

## Histórico preservado — estado aprovado anterior, v6.18.3

O conteúdo seguinte descreve o estado anterior; as seções acima definem o estado vigente da v6.18.4.

**Versão atual aprovada: v6.18.3 — aprovação explícita em 09/11/2026.**

Commit confirmado no `main`: `96da47f756cfe52abe5b15a19d61808d342651a3` (`v6.18.3`, de 06/11/2026). O blob do HTML entregue coincide com o `index.html` desse commit: `a3c2943bd89498acd6534aa69719f56a01ae71f4`.

## Regras vigentes após aprovação

- IDs operacionais devem ser strings únicas de 1–64 caracteres, apenas A–Z, a–z, 0–9, hífen e sublinhado. A regra é aplicada no banco e nas entradas do navegador.
- Referências locais também são validadas antes da normalização. Não renomear IDs malformados automaticamente.
- Para migrações legadas, IDs ausentes de equipamentos/kits podem ser gerados pelo comportamento anterior; não confundir ausência legada com ID explicitamente inválido.
- Dados não podem compor instruções JavaScript em handlers dinâmicos. Ações usam delegação e argumentos serializados/escapados.
- Uma falha ao preparar estado recebido restaura o estado anterior; a importação exibe motivo compreensível e mantém dados anteriores.
- Texto com marcação em Local/Série já era escapado na v6.18.2; sua exibição literal, isoladamente, não prova a correção dos IDs.
- Ambas as versões apontam para o banco com a validação nova. Comparações entre HTMLs não reproduzem o banco anterior.
- A regra de aprovação explícita e o merge manual continuam vigentes. A próxima base de desenvolvimento é o HTML v6.18.3 entregue.

## Histórico preservado — fotografia de 06/11/2026 anterior à implementação

As informações abaixo descrevem a v6.18.2 e o planejamento daquele momento. Afirmações como “atual”, “não aplicado” ou “próxima etapa” nesse registro são históricas; o estado vigente é o registrado acima.


**Base:** v6.18.2 e estrutura do banco consultada em 06/11/2026. Regras que não aparecem completas no histórico devem ser confirmadas no HTML antes de alteração.

## Dados e relações

- O estado sincronizado usa versão de dados 3 e agrupa produtos, códigos, equipamentos e kits em um único JSON.
- Cada entidade tem ID próprio. Equipamento referencia um produto e um código; kit referencia equipamentos existentes.
- `nextKitNumber` deve ser número inteiro a partir de 1 e é incrementado na montagem de kit conforme a validação do banco.
- IDs devem ser únicos e não vazios. A validação atual **não restringe caracteres**, mesmo que os IDs gerados normalmente sigam um formato interno.
- Importações devem preservar referências entre registros. Não corrigir IDs automaticamente: isso pode romper vínculos de equipamentos e kits.

## Usuários e permissões

- Papéis existentes: `admin`, `operator`, `viewer`.
- O perfil pode usar matriz de permissões por papel ou permissões personalizadas (`permission_mode`/`permissions`).
- A função de autorização exige simultaneamente usuário ativo e aprovado.
- O administrador tem tratamento especial; regras/triggers protegem permissões administrativas e o último administrador ativo.
- Cadastros e mudanças de nome passam por fluxos de aprovação no servidor.
- Ocultar uma aba ou botão no HTML não substitui a validação de autorização no banco/API.
- A permissão `sankhya.view` não corresponde a uma página no HTML atual; foi encontrada como chave residual na matriz de papéis (`operator: true`, `viewer: false`) e não em perfis customizados. O usuário autorizou que ela seja removida; a remoção ainda não foi executada.

## Operações de equipamentos e produtos

- Cadastro, edição, duplicação, exclusão e ajuste de saldo de equipamentos usam chaves de ação distintas no salvamento.
- Exclusão de produto é bloqueada na interface quando há equipamentos associados; exclusão de código é bloqueada quando há equipamentos que o utilizam.
- Alterações de categoria de produto podem normalizar informações de equipamentos associados. A regra atual precisa ser preservada com exatidão ao corrigir `products.edit`.
- O problema de autorização registrado é que `products.edit` pode ser usado para modificar campos de equipamentos ligados ao produto editado sem exigir `equipment.edit`; a regra do servidor não limita quais campos de equipamento podem mudar.
- Código/serial/local/HCE e saldo possuem regras específicas no HTML que devem ser verificadas antes de refatorar.

## Kits

- Kits são formados por referências a equipamentos existentes e guardam nome, número e metadados de atualização no estado da aplicação.
- O servidor valida unicidade dos equipamentos listados e referências válidas.
- O HTML possui uma validação de compatibilidade para determinados kits laser/HCE.
- Montagem, edição e desmonte são ações separadas com permissões próprias e são comparadas pelo servidor.

## Histórico e dados

- O histórico cobre criação, edição, duplicação e exclusão de produtos/equipamentos, incluindo ator, horário, operação e dados antes/depois.
- `history.view` dá acesso aos registros. `history.export` controla a função de exportação do ERP, mas não impede que alguém copie dados que já pode visualizar.
- Backup JSON pode ser importado/exportado com permissões próprias. A importação passa pela função de salvamento e validação de estado.
- O Supabase mantém estado operacional em uma linha JSONB global; consequência: permissões de módulo não isolam os dados recebidos.
- O navegador mantém cache em `localStorage` sob `controle_kits_v2`. A transcrição registra que a cópia não é limpa ao sair; é um ponto planejado de segurança, sem mudança aplicada.

## Identificadores e prevenção de XSS

- A aplicação não deve interpretar valores de dados como código ou markup executável.
- A regra proposta para IDs na próxima correção é `^[A-Za-z0-9_-]{1,64}$`. É uma proposta da transcrição, ainda não aplicada. Antes de adotá-la, confirmar compatibilidade com IDs de todos os ambientes, backups e geração de IDs.
- Valores não confiáveis devem ser inseridos como texto ou escapados de acordo com o contexto HTML/atributo/URL; escapar HTML não torna segura interpolação dentro de JavaScript.
- Eventos devem ser associados por `addEventListener`/delegação, sem handlers JavaScript montados com dados dinâmicos.
- Não corrigir automaticamente IDs malformados: retornar erro claro e preservar backup para análise.

## Regras de mudança e publicação

- `v6.18.2` é a versão atual aprovada, confirmada pelo usuário e correspondente ao commit atual do `main` consultado.
- Correções em desenvolvimento são provisórias. “Funcionou” não equivale a aprovação oficial; a expressão **“versão aprovada”** é o gatilho do protocolo de aprovação do projeto.
- O roteiro de segurança não é implementação nem aprovação de mudança de banco. Cada fase precisa ser desenvolvida/testada e aprovada segundo o fluxo do projeto.
- `sankhya.view` foi autorizada para remoção, porém não houve alteração no banco nesta etapa de contexto.

