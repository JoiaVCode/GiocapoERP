# Giocapo ERP — banco de dados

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

## Exclusão de pareamento LAN — 24/12/2026

Migração 20261224152830 aplicada, interface v8.22.6 aprovada e publicada em 28/12/2026 no commit d88bece. lan_anchor ganhou pairing_id UUID exclusivo. As RPCs giocapo_lan_pairings e giocapo_lan_unpair exigem administrador ativo e aprovado. A consulta retorna identificador de pareamento, nome e filas adicionais. A remoção bloqueia a estação, verifica trabalhos em fila nos últimos 15 minutos e em processamento nos últimos 2 minutos, exclui a autorização de lan_anchor e substitui o vínculo antigo em lan_devices por identificador aleatório. As filas deixam de participar de printer_routes. Os registros de dispositivo e seus vínculos históricos com lan_jobs ficam preservados para integridade referencial e novo pareamento.

Transação de teste revertida confirmou listagem, remoção, desaparecimento da rota, repetição segura e rejeição de sessão inválida. Execução anônima bloqueada nas duas RPCs.

## Postagem SGPWeb e filas LAN — v8.22.5 — 23/12/2026

Estruturas aplicadas durante o desenvolvimento. A publicação do HTML não exige reaplicação de migrações.

- As migrações de 22/12/2026 `20261222165639` e `20261222171024` criaram a base de postagem e ajustaram cartões e manutenção de cadastros. `sgp_options` contém departamentos e cartões compartilhados. `sgp_jobs` identifica solicitações por UUID, titular, estado e código. `sgp_access` verifica acesso. A função `giocapo-sgpweb` revisão 9 valida a sessão e as permissões, mantém a chave fora do HTML e usa a API v1. A listagem exibe só os dígitos finais do cartão.
- `20261223183502_sgp_postal_profiles_and_private_print_8223` acrescentou `sgp_book` e `sgp_preferences` por conta e ampliou `sgp_jobs`. O histórico passou a guardar o nome do destinatário em novos registros. Cadastros de pessoas salvos intencionalmente incluem os endereços. Preservar o isolamento por titular, RLS e revisão de registros. O gatilho de sucesso grava departamento e cartão. Realtime sincroniza preferências, com recarga periódica.
- Preservar `20261223184510_giocapo_sgp_lan_postagem_bitmap_8223` e `20261223185652_giocapo_lan_shared_printers_pdf_a4_6240`. A segunda reutiliza a autorização para postagem da primeira e mantém compatibilidade com o envio antigo. O HTML usa `giocapo_lan_list_printers`, `giocapo_lan_enqueue_pdf` para postagem, `giocapo_lan_enqueue_for_device` para as demais etiquetas e `giocapo_lan_label_status` para acompanhar. O navegador não persiste o PDF. A fila no servidor trata o PDF temporariamente. As operações de compartilhamento e retirada de trabalhos são do agente.

## Edição administrativa de movimentações — v7.21.3 — 17/12/2026

Migração `20261217183416_giocapo_movement_editor_7213` aplicada no Supabase. A permissão `movements.edit` inclui a consulta e permite corrigir contagens, sem conceder registro normal. Acesso automático de administradores aprovados e ativos. Para os demais, apenas concessão individual em modo personalizado por administrador. A função `app_private.has_permission` ignora concessões por cargo para essa chave. Gatilhos em app_users e role_permissions protegem a atribuição e a remoção.

A leitura devolve o booleano edit. A RPC `public.giocapo_edit_movements(p_month,p_changes)` usa SECURITY INVOKER e execução autenticada. A função privada verifica a permissão e grava em transação as tuplas de data, índice, quantidade esperada e nova quantidade. Valida desde 01/12/2026 até hoje em São Paulo, quantidades inteiras não negativas e item único por dia no lote. Se o valor armazenado mudou, o lote inteiro é recusado. O registro normal e a edição usam bloqueios compatíveis. Ao reduzir uma contagem de hoje, se houver mais lançamentos reversíveis do que o novo total, desativa apenas o excedente daquela subcategoria, priorizando os do editor. Os demais botões de desfazer continuam independentes.

Testes em PostgreSQL local com perfis simulados cobriram atribuição, bloqueios, edição, revogação, conflito, rollback de lote e desfazer. Teste remoto com rollback verificou correção, conflito, rejeição de data futura e ausência de acesso sem perfil válido. Execução anônima da nova RPC bloqueada.

## Desfazer por categoria — v7.21.2 — 17/12/2026

Migração `20261217174447` aplicada. As funções privadas de leitura e gravação preservam a estrutura e os registros existentes. `heads` retorna o último lançamento próprio do dia por categoria (pedidos, devoluções), preservando `last` global para compatibilidade. O servidor valida o último ticket do grupo solicitado e preserva os demais. Teste remoto com rollback confirmou a restauração das contagens e das duas sequências.

## Movimentações diárias — v7.20.8 — 17/12/2026

Migração `20261217162053_giocapo_daily_movements_7208` aplicada no Supabase remoto com autorização direta. A aba Dados entrou em operação na v7.21.6 em 17/12/2026. A implantação do banco precedeu a do HTML.

- `app_private.movement_days` guarda a quantidade por data de São Paulo e índice de 0 a 9. Os índices 0 a 4 representam novos pedidos e os de 5 a 9 representam devoluções, na mesma ordem de itens em cada grupo (Kit GNSS RTK, Ntrip GNSS RTK, Laser, Drone e Estação Total). Não há registro obrigatório para zero. O cliente calcula os totais, as cores e os gráficos. Nenhuma alteração em `app_state`, nos cadastros ou nos backups JSON.
- `app_private.movement_undo` mantém uma linha por operador. O servidor conserva a ordem dos lançamentos e os identificadores já desfeitos para impedir reenvios. Só o último lançamento ativo do próprio usuário no dia corrente pode ser desfeito. Na primeira gravação de outro dia a linha é reutilizada. O fechamento é lógico pela data do servidor em `America/Sao_Paulo`, sem agendamento.
- As duas tabelas têm RLS e não concedem acesso direto a anon ou authenticated. As RPCs públicas `giocapo_movements(p_month)` e `giocapo_move(p_month,p_day,p_slot,p_ticket,p_undo)` são SECURITY INVOKER para authenticated. As funções privadas validam a sessão e as permissões via `app_private.has_permission`, com search_path vazio. A leitura retorna contagens do mês solicitado e do dia atual, data e tempo até a virada, permissão de escrita e último lançamento próprio quando permitido. A gravação usa bloqueio por operador, atualização atômica e UUID por incremento.
- `movements.view` permite consultar. `movements.register` inclui consulta, registro e desfazer. Administradores ativos e aprovados têm acesso. Os demais dependem de concessão por perfil ou individual. A permissão antiga `data.view` e as de backup não liberam os novos dados. Nenhuma permissão existente foi ampliada.
- Testes isolados em PostgreSQL local com perfis simulados cobriram leitura, bloqueio, separação de usuários, reenvio, desfazer e mudança de data. No servidor, conferidos grants e RLS. Transação com rollback validou gravação, reenvio, ordem de desfazer, restauração e recusa sem perfil válido. Ambas as tabelas ficaram vazias após o teste.

## Preferência de tema por conta — v6.20.6 — 16/12/2026

A migração aplicada `20261216174636_giocapo_account_interface_theme` acrescenta `interface_theme` à validação de `public.account_preferences`, com os valores JSONB `"light"` e `"dark"`. A chave `print_destination` conserva os valores `"local"` e `"lan"`. A política existente restringe acesso às preferências da própria conta ativa e aprovada. Um teste no banco de produção confirmou inserção e atualização por upsert, leitura das duas opções, rejeição de valor inválido e preservação da preferência de impressão. A transação de teste foi revertida.

## Integração Giocapo LAN v6.23.0 — ERP v6.20.5 — 16/12/2026

A migração `20261216163757_giocapo_lan_copies_and_rate_limit_6230` foi informada como aplicada e validada pelo responsável pelo agente. O ERP envia `p_copies` inteiro em `giocapo_lan_enqueue_for_device` junto ao mesmo conjunto original de páginas. `giocapo_lan_label_status` informa `copies`. A recusa PT429 com `lan_rate_limit` fornece `retry_after_seconds`. A publicação do HTML não executou migração nem atualizou o agente Windows.

## Integração Giocapo LAN v6.22.0 — ERP v6.20.0 — 16/12/2026

A entrega do agente Windows informou que a migração `20261216123258_giocapo_lan_rename_print_api_6220` já foi aplicada, testada e validada. O site passa a chamar `giocapo_lan_list_devices`, `giocapo_lan_pair_station`, `giocapo_lan_enqueue_for_device` e `giocapo_lan_label_status`. A escolha usa UUID, o pareamento depende de autorização administrativa e o pedido vincula o dispositivo e seu identificador de solicitação. Sem nova migração, DDL ou alteração do agente nesta publicação. O estado físico da impressão não é comprovado pelo status de spooler.

## Preferências por conta e impressão LAN — v6.19.13

Aprovação em 04/12/2026. Migrações confirmadas no Supabase do Giocapo.

| Migração | Efeito |
|---|---|
| `20261204164620` · `giocapo_zebra_pdf_bitmap` | Acrescenta trabalhos com páginas rasterizadas à fila já usada pela estação Zebra. |
| `20261204170510` · `giocapo_zebra_all_label_types` | Publica `giocapo_zebra_enqueue_label` e `giocapo_zebra_label_status`. A solicitação valida o tipo de etiqueta, a conta, as permissões do módulo e os vínculos exigidos para equipamentos e kits. O status fica disponível ao solicitante. |
| `20261204171432` · `giocapo_account_preferences` | Cria `public.account_preferences`. A chave primária é `(user_id, preference_key)` e o valor usa JSONB. A primeira chave, `print_destination`, aceita `local` ou `lan`. |

A tabela de preferências mantém uma linha por conta e configuração. A FK para `app_users` exclui as preferências junto com a conta. A política RLS permite leitura e gravação somente ao titular com conta ativa e aprovada. As permissões para impressão continuam nas regras de cada módulo. Para adicionar uma preferência, incluir a chave e a validação correspondente na restrição do banco e usar a mesma rotina de gravação no ERP.

## Histórico preservado — piloto v6.19.9

**Aprovação anterior em 04/12/2026.** [Commit de publicação do piloto](https://github.com/JoiaVCode/GiocapoERP/commit/d22490f39b1201de42858fbb018a266d59d930ca).

A migração `giocapo_zebra_pilot_queue` criou o schema `giocapo_print`, com `zebra_anchor` e `zebra_jobs`. As RPCs `giocapo_zebra_enqueue` e `giocapo_zebra_status` verificam a conta ativa e aprovada e as permissões de Equipamentos. A consulta de status é limitada ao solicitante. As RPCs `giocapo_zebra_claim` e `giocapo_zebra_finish` validam a credencial da estação. O cadastro armazena a impressão digital da credencial, gerada no PC da Zebra.

## Histórico preservado — v6.18.9

**Versão aprovada em 02/12/2026.** Publicação no [commit `1defe95`](https://github.com/JoiaVCode/GiocapoERP/commit/1defe95d10ecf8ab988e3f50608e0f79b32f417e).

A v6.18.9 altera a interface e o tratamento da verificação de sessão no navegador. A publicação dispensa migrações no Supabase.

## Histórico preservado — v6.18.8

**Versão aprovada em 02/12/2026.** Publicação no commit `18113a4`.

A v6.18.8 altera a geração local do PDF e o hash do script na CSP. A entrega não exige migração ou alteração no Supabase.

Na data da aprovação, o `index.html` da `main` ainda estava na v6.18.7 (commit `9fce08f`). A v6.18.8 foi publicada no `index.html` da `main` no mesmo commit que atualiza este registro.

## Histórico preservado — aprovação anterior da v6.18.7

**Versão aprovada naquele momento: v6.18.7 — aprovação explícita em 27/11/2026.**

Implementação registrada na `main` no commit [`9fce08f`](https://github.com/JoiaVCode/GiocapoERP/commit/9fce08f92431a98678bf71dbc84070f15804b5f9).

## Banco na v6.18.7

A entrega é restrita ao frontend. Não houve migração, mudança de schema, RLS, RPCs ou configurações do Supabase. A CSP autoriza os destinos HTTPS e WebSocket do projeto e não substitui as verificações de acesso do banco.

## Histórico preservado — aprovação anterior da v6.18.5

**Versão aprovada naquele momento: v6.18.5 — aprovação explícita em 10/11/2026.**

Base: `v6.18.4` aprovada; entrega aprovada é a revisão de `v6.18.5.html` com carregamento discreto e mensagens específicas. O usuário informou funcionamento geral e aprovou a revisão. Isso não comprova individualmente todos os testes físicos ou de dispositivos.

A migração `giocapo_v6_18_5_require_active_approved_access` foi aplicada em 09/11/2026; o ajuste visual de 10/11 não exigiu nova alteração no banco. Commit de publicação do HTML v6.18.5 não conferido nesta aprovação; não presumir publicação por este registro.

## Banco — implementação aprovada da v6.18.5

Migração aplicada: `giocapo_v6_18_5_require_active_approved_access`, em 09/11/2026; aprovação em 10/11/2026.

| Componente | Regra vigente |
|---|---|
| app_state SELECT | Exige active=true e approval_status='approved'. |
| role_permissions SELECT do próprio papel | Exige ativo e aprovado; mantém alternativas administrativas autorizadas. |
| app_private.is_admin() | Exige papel admin, ativo e aprovado. |
| app_private.has_permission() | Aprovação verificada com IS DISTINCT FROM, negando também NULL. |
| app_private.touch_user_last_seen() | Atualiza somente usuário ativo e aprovado. |
| app_private.protect_last_admin() | Protege o último administrador ativo e aprovado, inclusive contra retirada da aprovação. |
| Presença realtime.messages SELECT/INSERT | Exige ativo e aprovado. |
| Publicação supabase_realtime | Inclui app_users para UPDATE do próprio perfil, sujeito às políticas RLS; não se depende de DELETE para detectar exclusão. |

Leitura do perfil próprio por contas pendentes/inativas preservada. Fluxos RPC de aprovação/rejeição continuam funcionando. Edge Function de exclusão conferida: já exigia administrador ativo/aprovado e não precisou de alteração. Não houve nova tabela nem mudança do JSON operacional.

Evidência da implantação: revisão 338 e hash operacional MD5 b9156ed45f283e2159f7d8128b72a536 preservados antes/depois; 6 perfis, 6 usuários Auth e 1 administrador ativo/aprovado. Snapshot de 09/11, não contagem atual. Testes sintéticos foram revertidos, sem contas QA persistidas.

A leitura integral para contas ativas/aprovadas ainda não isola por módulo. Os alertas anteriores de função privilegiada exposta e proteção contra senhas vazadas permanecem fora do escopo.

## Histórico preservado — estado anterior à aprovação da v6.18.5

As seções seguintes descrevem versões e decisões anteriores. Referências a versões futuras nestas seções descrevem o planejamento daquela época.

**Versão atual aprovada: v6.18.4 — aprovação explícita em 09/11/2026.**

Aprovação registrada após o usuário confirmar, pelo Console do site com conta limitada, a rejeição das oito tentativas independentes: `location`, `series`, `type`, `hce`, `balance`, `code`, `codeId` e `productId`. O servidor respondeu “Alteração incompatível com a ação autorizada: products.edit”.

Base de desenvolvimento: arquivo único `v6.18.4.html` entregue nesta conversa. Commit correspondente à v6.18.4 não consultado nem confirmado; não presumir publicação no GitHub. A aprovação original foi documentada no contexto; a autorização vigente acima determina manutenção automática dos Markdown pertinentes na pasta `memory/`.

## Migração aprovada da v6.18.4

Em 09/11/2026 foi aplicada `giocapo_v6_18_4_restrict_product_equipment_changes`, substituindo somente `app_private.giocapo_state_change_allowed(jsonb,jsonb,text)`. Preservados atributos, demais ramos de ação, tabelas, grants e RLS.

O ramo `products.edit` mantém uma única edição de produto, sem adições/exclusões de equipamentos e sem alterações de códigos/kits/sequência. Calcula o equipamento esperado a partir do anterior e da nova categoria, comparando o objeto inteiro: campos fora da normalização, vínculos e equipamentos de outros produtos devem permanecer idênticos. Categoria alterada exige um array com exatamente uma categoria reconhecida pelo formulário.

Migração executada com 76 assertions transacionais baseadas em estados produzidos pelo HTML. A primeira tentativa tinha erro de separação de instruções e foi recusada; a seguinte concluiu. Revisão antes/depois: 329; hash MD5 do JSON antes/depois: c2c8556eb9542673744edee7eb5c0c50; estado válido. Esses valores descrevem o momento da implantação, não um snapshot atual após testes do usuário.

A falha de `products.edit` descrita nos registros históricos abaixo foi corrigida. Leituras por módulo, ativo/aprovado, cache e alertas anteriores fora do escopo continuam pendentes. SQL anterior e novo foram preservados no pacote v6.18.4_suporte.zip; rollback reabre a falha e exige avaliação técnica.

## Histórico preservado — estado aprovado anterior, v6.18.3

O conteúdo seguinte descreve o estado anterior; as seções acima definem o estado vigente da v6.18.4.

**Versão atual aprovada: v6.18.3 — aprovação explícita em 09/11/2026.**

Commit confirmado no `main`: `96da47f756cfe52abe5b15a19d61808d342651a3` (`v6.18.3`, de 06/11/2026). O blob do HTML entregue coincide com o `index.html` desse commit: `a3c2943bd89498acd6534aa69719f56a01ae71f4`.

## Banco: mudança aplicada e aprovada

Em 06/11/2026 foi aplicada a migração `giocapo_v6_18_3_validate_identifiers`, aprovada oficialmente em 09/11/2026.

A função `app_private.giocapo_json_array_has_unique_ids(jsonb)` mantém linguagem SQL, IMMUTABLE e `search_path` vazio. Agora retorna false para entrada que não seja array, elementos que não sejam objetos, ID que não seja string ou que não atenda a `^[A-Za-z0-9_-]{1,64}$`, além de IDs repetidos. A validação geral de estado usa essa função; referências continuam sujeitas às regras de integridade existentes.

A migração inclui uma verificação do estado existente, cancelando a aplicação se houver incompatibilidade. Não houve alteração de tabelas, relações, RLS ou permissões nesta entrega. A revisão permaneceu 293 imediatamente após a aplicação; isso é evidência de 06/11, não uma contagem atual de 09/11.

Testes SQL após aplicação confirmaram estado válido e rejeição de aspas, markup, números, NULL, entrada não array, duplicação, comprimento excessivo e quebra de linha. Os testes não gravaram dados sintéticos na produção. SQL de migração e rollback foram preservados no pacote de suporte entregue.

A falha de formato dos IDs descrita no snapshot abaixo foi corrigida. Os outros achados permanecem pendentes; não houve nova auditoria integral do banco nesta aprovação.

## Histórico preservado — fotografia de 06/11/2026 anterior à implementação

As informações abaixo descrevem a v6.18.2 e o planejamento daquele momento. Afirmações como “atual”, “não aplicado” ou “próxima etapa” nesse registro são históricas; o estado vigente é o registrado acima.


**Consulta somente leitura em:** 06/11/2026  
**Projeto Supabase:** `GiocapoERP` (`dqmntzvnmfnlyjqbhffz`), PostgreSQL 17.6, `sa-east-1`.  
**Aviso:** este arquivo registra o estado observado nesta data; confirme novamente antes de qualquer DDL ou mudança de política.

## Tabelas observadas

Todas as cinco tabelas do schema `public` consultadas têm RLS habilitada. Não foi observado `FORCE ROW LEVEL SECURITY`.

| Tabela | Finalidade e estrutura principal | Relacionamentos observados |
|---|---|---|
| `public.app_state` | Estado operacional global: `id`, `data` JSONB, `data_version`, `revision`, `updated_at`, `updated_by`. Há uma linha (`id = main`), versão 3, revisão 293 na consulta. | `updated_by` → `auth.users.id`. |
| `public.app_users` | Perfil do ERP: `user_id`, `display_name`, `role`, `active`, `created_at`, `email`, `permissions` JSONB, estado e dados de aprovação, `last_seen_at`, `permission_mode`. Papéis permitidos: `admin`, `operator`, `viewer`; aprovação: `pending`, `approved`, `rejected`. | `user_id` → `auth.users.id`; `approval_reviewed_by` → `auth.users.id`. |
| `public.role_permissions` | JSONB de permissões padrão por papel, com `updated_at` e `updated_by`. Chave primária `role`. Há três papéis. | `updated_by` → `auth.users.id`. |
| `public.user_change_requests` | Pedidos de alteração de nome: usuário, tipo/valor solicitado, estado, datas, revisor, valor aprovado e nota. | `user_id` e `reviewed_by` → `auth.users.id`. |
| `public.erp_audit_history` | Histórico de produtos/equipamentos, com ator, operação, entidade, estado antes/depois, contexto, origem e lista de alterações. Operações permitidas no constraint: `created`, `updated`, `deleted`, `duplicated`. | Não foi observada FK em `actor_user_id`; IDs de entidade são texto. |

### Estrutura do estado operacional

O JSONB contém seis chaves: `dataVersion`, `products`, `codes`, `equipments`, `kits` e `nextKitNumber`. A versão aceita no banco é 3. Cada array de entidade exige objeto com ID não vazio e único; o banco também valida referências de equipamento para produto/código e de kit para equipamento.

Snapshot do conteúdo em `app_state` na consulta: 56 produtos, 66 códigos, 119 equipamentos e 1 kit: **242 registros com ID**. Revisão 293; última atualização registrada `2026-11-05T16:46:00.397917+00:00`.

## RLS e autorização observadas

| Tabela | Políticas observadas |
|---|---|
| `app_state` | `active_users_can_read_state`: SELECT para `authenticated` se o perfil correspondente tiver `active = true`. Não verifica `approval_status` nem permissões por módulo. O acesso de escrita da aplicação passa pela RPC privilegiada, além das regras e privilégios SQL existentes. |
| `app_users` | Leitura do próprio perfil ou por administrador/permissões de gestão, consulta ou aprovação. UPDATE por admin ou permissões `users.manage`/`permissions.manage`; trigger adicional protege atualização delegada. |
| `role_permissions` | Leitura do próprio papel ou por perfis com poderes de gestão/administração. UPDATE por admin, com restrição para não atualizar o papel `admin`; há trigger de proteção. |
| `user_change_requests` | SELECT do próprio pedido ou por quem tem `approvals.name`. Solicitações e revisões também passam por funções RPC. |
| `erp_audit_history` | SELECT condicionado a `app_private.has_permission('history.view')`. |

O banco também possui privilégios SQL mais amplos que o necessário em algumas tabelas/roles, incluindo operações administrativas que devem ser revisadas. A transcrição confirma as concessões excessivas, mas não demonstrou uma rota REST explorável para `TRUNCATE` com apenas a chave pública.

## Funções relevantes

| Função | Papel observado |
|---|---|
| `public.save_giocapo_state(action_key, expected_revision, new_data, new_data_version)` | `SECURITY DEFINER`. Exige usuário autenticado, valida ação/versão/estrutura, confere `has_permission`, trava a linha principal, rejeita revisão incompatível e verifica as diferenças permitidas antes de gravar. O Supabase marca a exposição a authenticated para revisão manual; isso, isoladamente, não comprova uma vulnerabilidade. |
| `app_private.has_permission(permission_key)` | Resolve admin, permissões personalizadas ou matriz por papel; exige `active = true` e `approval_status = 'approved'`. |
| `app_private.giocapo_state_is_valid(data, version)` | Valida versão 3, conjunto de chaves, IDs únicos não vazios e referências entre entidades. Não restringe os caracteres/formato do ID. |
| `app_private.giocapo_json_array_has_unique_ids(array)` | Confere tipo array, IDs não vazios e unicidade; não valida expressão regular/alfabeto seguro. |
| `app_private.giocapo_state_change_allowed(old, new, action)` | Compara alterações e limita cada ação. A regra atual de `products.edit` permite que equipamentos ligados ao produto editado também sejam alterados, desde que continuem associados ao mesmo produto; a auditoria identificou alterações indevidas de campos de equipamento por essa via. |
| `app_private.giocapo_log_state_changes()` | Trigger de auditoria para mudança de `app_state.data`. |
| `app_private.is_admin()` | Verifica papel administrativo. |
| `app_private.protect_delegated_user_update()` e `protect_admin_permissions()` | Protegem alterações delegadas em perfis e permissões administrativas. |
| `app_private.protect_last_admin()` | Trigger para proteger o último administrador ativo. |
| `app_private.handle_new_auth_user()` | Cria perfil do ERP após inserção de usuário em Auth. |
| `app_private.guard_auth_user_deletion()` | Bloqueia condições proibidas de exclusão de conta. |
| `app_private.request_display_name_change()` / `review_user_change_request()` | Solicitação e aprovação/rejeição de alteração de nome. |
| `app_private.review_user_activation()` | Fluxo administrativo de ativação/aprovação. |
| `app_private.touch_user_last_seen()` | Atualiza último acesso/presença. |

Há wrappers públicos para alguns fluxos de identidade/aprovação e para `save_giocapo_state`. As funções internas observadas usam `search_path` vazio. As funções `SECURITY DEFINER` precisam continuar sendo revisadas por origem, ACL e autorização; não as tratar como falha automática nem presumir que são inofensivas.

## Triggers observados

- `auth.users`: `on_auth_user_created_erpsp` chama `app_private.handle_new_auth_user()`; `guard_erp_auth_user_deletion` chama `app_private.guard_auth_user_deletion()`.
- `public.app_state`: `trg_giocapo_state_audit` registra alterações do JSONB.
- `public.app_users`: `protect_delegated_user_update` e `protect_last_admin_update`.
- `public.role_permissions`: `protect_admin_permissions_update`.

O nome `on_auth_user_created_erpsp` preserva uma referência legada, embora a função chame Giocapo.

## Migrações e serviços

Foram listadas 14 migrações. A mais recente é `20261030010647_giocapo_admin_audit_history`. Não apareceu migração posterior à versão v6.18.2 na lista consultada; o estado pode conter mudanças feitas por outra via, portanto a lista não prova por si só ausência de alterações.

Serviços observados anteriormente na auditoria: Edge Function `giocapo-delete-user` ativa, com verificação JWT e controles administrativos; `temporary-print` ativa, mas retorna 410 Gone; bucket `temporary-labels` privado, limite de 5 MB, sem objetos na consulta anterior.

## Alertas registrados

- Leitura do estado inteiro para qualquer usuário ativo autenticado, sem isolamento por permissão de módulo.
- Falta de restrição de caracteres dos IDs no banco.
- Regra `products.edit` permissiva em relação a alterações concomitantes de equipamentos.
- Inconsistência entre políticas que usam apenas `active = true` e funções que exigem ativo e aprovado.
- Proteção contra senhas vazadas desativada no Auth, segundo o diagnóstico registrado.
- Alerta de advisors para `save_giocapo_state` como `SECURITY DEFINER` disponível a authenticated; exige revisão da implementação e grants.
- Três alertas de performance para initplans de RLS e dois índices sem uso foram relatados; não são, por si, vulnerabilidades.

