# Giocapo ERP — histórico de decisões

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

## Aprovação das dez otimizações — v8.22.7 — 30/12/2026

Eduardo aprovou a versão de [8a1f20a](https://github.com/JoiaVCode/GiocapoERP/commit/8a1f20a0ef24917b558cc61057c5a0b480bad681). O escopo inclui testes comparativos, remoção de renderizações repetidas, busca vazia, observação de tabelas, compartilhamento do PNG, compactação de PNG e SVG, minificação e consolidação do CSS, remoção de comentários dispensáveis, prévia LAN sem atraso mínimo e limpeza do repositório. A exclusão autorizada de assets/logo_icon.png e assets/logo_text.png foi feita separadamente em [0e6a7ec](https://github.com/JoiaVCode/GiocapoERP/commit/0e6a7ecab7daf85da7bd7ad23cd48aa5a34c92aa). O favicon foi mantido. Não houve minificação das bibliotecas nem alteração de banco.

## Aprovação da Postagem SGPWeb — v8.22.5 — 23/12/2026

O usuário aprovou expressamente a v8.22.5, que reúne a aba Postagem, o histórico próprio, os cadastros, o preenchimento por CEP, os três modelos e a impressão LAN 6.24.0.

O bloqueio do cartão de oito dígitos na v8.21.8 foi corrigido na v8.21.9. O retorno da API divergiu do formato compacto do portal. A tentativa da v8.22.1 recebeu HTTP 400 com a mensagem “Não foi possível buscar usuário”, sem causa confirmada. Após retorno à v8.22.0 foi adotada a composição local validada a partir do PDF da API v1. A impressão passou a ser independente do envio. A escolha reduz o risco de criar um segundo objeto ao tentar imprimir de novo.

O agente Windows e a evolução do banco de impressão ficaram sob responsabilidade separada. A consulta das migrações confirmou o reaproveitamento da permissão anterior. Mantidas ambas. Os testes reais de postagem na conta compartilhada ficam reservados ao usuário.

[Commit da publicação](https://github.com/JoiaVCode/GiocapoERP/commit/fd16daf6d84a7d4dd18b13745cf49ad480e089de). Ver 05_ESTADO_ATUAL para verificações e pendências.

## Aprovação — v7.21.8 — 18/12/2026

O usuário aprovou o encerramento antecipado por duplo clique após corrigir a remoção do ponto final. A medição permanece visível até a limpeza.

## Aprovação — v7.21.7 — 17/12/2026

O usuário aprovou ampliar de três para dez cliques a medição da arte topográfica no cabeçalho. O próximo clique começa outra marcação.

## Aprovação — v6.20.8 — 16/12/2026

O usuário identificou na prévia Local EAN o texto do exemplo Sankhya no código 1709, apesar do cadastro Bipé. Foi removida a tabela de descrições fixas para 1709 e 7796 e aprovada a regra única de usar o nome cadastrado. Testes simulados com dois códigos anteriormente especiais, um código comum e renomeação. Publicação em [78e6654](https://github.com/JoiaVCode/GiocapoERP/commit/78e6654deabab0d5e567e1ce8db10865eec5aa27). O pareamento da candidata v6.20.7 segue separado.

## Aprovação — v6.20.6 — 16/12/2026

O usuário aprovou salvar o tema por conta, com troca imediata e cache local quando a gravação falha. A escolha pendente é reenviada após o retorno da conexão. A revisão final aumentou levemente a marca e os textos do cabeçalho e retirou sombras e contornos.

## Aprovação — v6.20.5, 16/12/2026

Aprovação explícita após refinamento do seletor compacto. A v6.20.2 testou o envio por cópia. A v6.20.3 migrou para quantidade nativa em uma RPC e contador com prazo do servidor. A v6.20.4 introduziu setas empilhadas. A v6.20.5 reduziu cerca de 40% na largura e altura e corrigiu a altura mínima aplicada no mobile. Testes simulados e inspeção responsiva registrados em `05_ESTADO_ATUAL.md`. Sem confirmação de teste físico. Publicação do HTML em [1814dc6](https://github.com/JoiaVCode/GiocapoERP/commit/1814dc66219af46646fa2eb6220d3016a2226674).

## Aprovação — v6.20.1, 16/12/2026

O usuário esclareceu que deseja px por padrão no desktop e mm no mobile e aprovou explicitamente a correção. Publicação do HTML na main: [53b5b02](https://github.com/JoiaVCode/GiocapoERP/commit/53b5b0213635bbb9241db02c9803a9e6159e64ff). A implementação reutiliza a detecção já existente de impressão móvel. Testes isolados com Node cobriram desktop, viewport estreito, Android, iPad, identificação por UA data e viewport móvel, alternância manual, reabertura e inalteração do payload simulado; sintaxe e CSP conferidas. Sem mudanças no Supabase, agente Windows ou formato de impressão. Impressão física não testada nesta revisão.

## Aprovação — v6.20.0, 16/12/2026

Aprovada explicitamente pelo usuário, consolidando as etapas provisórias da v6.19.21 desde a v6.19.20. Publicação do HTML: [9bf8827](https://github.com/JoiaVCode/GiocapoERP/commit/9bf88275e2a6f96c0f72536f272f57cc96843420). Evolução: prévia antes do envio, seleção e feedback de dispositivos, prévia nítida e redimensionável, integração com Giocapo LAN v6.22.0 para múltiplos computadores, gerenciamento/pareamento e acompanhamento dos pedidos; unidade ativa mm por padrão e alternância px. Os logs anteriores de Chromium simulado registram seleção, reconexão, permissões, pareamento, falhas, duplicidade, limites e dez fluxos de etiquetas, além de impressão local e mobile. No ajuste final, Node validou sintaxe, estado padrão, alternância, retorno e reinício em mm; CSP recalculada e assinaturas conferidas. Sem novo teste físico ou migração nesta publicação.

## Aprovação — v6.19.20, 15/12/2026

O usuário aprovou a interface com temas claro e escuro, o novo ícone vetorial de Equipamentos e o cabeçalho sem marcações fixas. A preferência é local por conta para manter o esquema de dados e as preferências de impressão existentes. Os gradientes são estáticos e a medição continua exclusiva do desktop.

## Aprovação — v6.19.19, 15/12/2026

O usuário aprovou a substituição da arte rasterizada pelas curvas de nível em SVG e a medição ilustrativa no desktop. O cursor passa a usar a mira nativa na área do mapa e volta imediatamente ao ponteiro ao sair. A leitura mostra pixels CSS em tempo real, com texto sem contorno e alinhamento ao segmento. O mapa móvel é decorativo.

## Aprovação — v6.19.18, 11/12/2026

O usuário aprovou o vidro fosco limitado aos fundos e painéis, o cabeçalho topográfico interativo e a vetorização da marca CPE. A versão móvel simula o vidro com gradientes estáticos devido ao histórico de lentidão da barra lateral em celulares do estoque. O usuário autorizou remover `assets/logo.png` após confirmar que a nova versão está no ar.

## Aprovação — v6.19.17, 11/12/2026

O usuário aprovou o novo login. A composição partiu do CPE Control como referência e adotou uma ilustração topográfica própria. Para limitar o custo de renderização, o acabamento de vidro usa uma superfície opaca com reflexos e grão estáticos no cartão de login, sem desfoque em tempo real.

## Aprovação — v6.19.16, 11/12/2026

O usuário aprovou manter o skeleton nas verificações de sessão e nas falhas temporárias. O aviso genérico foi removido desse fluxo. Reprovação ou desativação confirmada passa a receber uma orientação de contato com um administrador. O HTML aprovado e a documentação são promovidos no mesmo commit.

## Aprovação — v6.19.15, 07/12/2026

O usuário aprovou a padronização das identificações pelos modelos Sankhya em ambos os destinos. Os códigos 1709 e 7796 usam as descrições dos exemplos fornecidos. Para os demais, vale o nome cadastrado no Giocapo até a disponibilização do catálogo completo. A versão foi promovida junto com esta documentação.

## Aprovação — v6.19.14, 07/12/2026

No celular, a área de início do gesto que puxa a barra lateral passou de 48 a 60 px CSS a partir da borda esquerda (+25% só para a direita). O limite esquerdo, a largura visível e o gesto de fechar permanecem iguais. A publicação corresponde ao commit que atualiza este registro e o HTML.

## Aprovação — v6.19.13, 04/12/2026

O usuário aprovou a v6.19.13. Esta versão consolida o alinhamento com a impressão local iniciado na v6.19.11 e o botão único da v6.19.12. A aprovação vale para a v6.19.13, que incorpora as mudanças intermediárias.

- **Layout.** Gerar o mesmo PDF para os dois destinos e rasterizá-lo para a Zebra na LAN. Aplicar a mesma regra também aos acessórios, equipamentos sem série, kits e etiquetas avulsas.
- **Interface.** Concentrar a escolha de destino no menu do perfil no computador. Exibir as ações de impressão no celular e encaminhá-las via LAN.
- **Preferências.** Salvar no Supabase por conta, com reuso da mesma estrutura pelas futuras preferências individuais. A regra mobile de impressão é aplicada no dispositivo.
- **Publicação.** O HTML aprovado e a atualização da memória entram juntos no commit de publicação na `main`.

## Histórico preservado — piloto v6.19.9

**Aprovação anterior em 04/12/2026.** [Commit de publicação do piloto](https://github.com/JoiaVCode/GiocapoERP/commit/d22490f39b1201de42858fbb018a266d59d930ca).

O [commit do piloto](https://github.com/JoiaVCode/GiocapoERP/commit/fff5938aaacb71cc3944e10544476f2c2d74560c) publicou a versão para validação. Em 04/12/2026 o usuário confirmou que a etiqueta impressa chegou à Zebra, relatou divergência na formatação e aprovou a versão testada. A aprovação promove o mesmo HTML ao `index.html`.

## Histórico preservado — v6.18.9

**Versão aprovada em 02/12/2026.** Publicação no [commit `1defe95`](https://github.com/JoiaVCode/GiocapoERP/commit/1defe95d10ecf8ab988e3f50608e0f79b32f417e).

Em 02/12/2026, Eduardo aprovou o skeleton baseado na tela de Equipamentos. O carregamento ocupa a área do ERP e as ações de recuperação aparecem quando há falha na verificação.

## Histórico preservado — v6.18.8

**Versão aprovada em 02/12/2026.** Publicação no commit `18113a4`.

Aprovada em 02/12/2026. A etiqueta de local passa a ser opcional para evitar gerar a segunda página em toda impressão. Shift controla a inclusão do local e Ctrl controla a abertura em nova aba.

Na data da aprovação, o `index.html` da `main` ainda estava na v6.18.7 (commit `9fce08f`). A v6.18.8 foi publicada no `index.html` da `main` no mesmo commit que atualiza este registro.

## Histórico preservado — aprovação anterior da v6.18.7

**Versão aprovada naquele momento: v6.18.7 — aprovação explícita em 27/11/2026.**

Implementação registrada na `main` no commit [`9fce08f`](https://github.com/JoiaVCode/GiocapoERP/commit/9fce08f92431a98678bf71dbc84070f15804b5f9).

## Decisões e aprovação da v6.18.7

A `v6.18.5_fix_patch` corrigiu o carregamento preso ao retornar à guia. A v6.18.6 preparou a CSP e teve revisão do retorno de recuperação de senha. Na v6.18.7 adotou-se CSP por meta tag para os dois HTMLs do ERP. O usuário optou por pular a homologação manual antes de aplicar a política, pediu um único commit direto na `main` e aprovou a versão em 27/11/2026.

## Histórico preservado — aprovação anterior da v6.18.5

**Versão aprovada naquele momento: v6.18.5 — aprovação explícita em 10/11/2026.**

Base: `v6.18.4` aprovada; entrega aprovada é a revisão de `v6.18.5.html` com carregamento discreto e mensagens específicas. O usuário informou funcionamento geral e aprovou a revisão. Isso não comprova individualmente todos os testes físicos ou de dispositivos.

A migração `giocapo_v6_18_5_require_active_approved_access` foi aplicada em 09/11/2026; o ajuste visual de 10/11 não exigiu nova alteração no banco. Commit de publicação do HTML v6.18.5 não conferido nesta aprovação; não presumir publicação por este registro.

## Aprovação e decisões — 10/11/2026, v6.18.5

O relatório diagnostico.docx mostrou tela branca para pendentes/inativos/rejeitados, dados e ações residuais após desativação, cloudReady ainda true e interface desatualizada após exclusão. As leituras operacionais das contas desativadas foram negadas no diagnóstico; dados já carregados não comprovavam novas leituras autorizadas.

Decidiu-se corrigir o fluxo de inicialização, tratar perfil ausente, exigir ativo + aprovado, limpar dados no bloqueio e manter monitor independente para recuperação. O usuário também autorizou bloquear quando não for possível confirmar acesso, com impacto no uso offline.

Em 09/11 foi aplicada a migração. Os testes SQL usaram contas sintéticas em subtransação revertida; a primeira tentativa foi cancelada porque a fixture administrativa contrariava constraint existente, depois corrigida sem mudança de regra de produção.

Na revisão de 10/11 o usuário pediu o loader discreto da v6.18.4 durante verificação, telas maiores só para estados da conta e textos individualizados. A versão permaneceu v6.18.5 por estar em homologação.

O usuário declarou “versão aprovada” em 10/11/2026. Essa aprovação cobre a revisão final entregue e a implementação descrita acima. Mantidas as decisões das v6.18.3 e v6.18.4. Próximas fases permanecem planejadas.

## Histórico preservado — estado anterior à aprovação da v6.18.5

As seções seguintes descrevem versões e decisões anteriores. Referências a versões futuras nestas seções descrevem o planejamento daquela época.

**Versão atual aprovada: v6.18.4 — aprovação explícita em 09/11/2026.**

Aprovação registrada após o usuário confirmar, pelo Console do site com conta limitada, a rejeição das oito tentativas independentes: `location`, `series`, `type`, `hce`, `balance`, `code`, `codeId` e `productId`. O servidor respondeu “Alteração incompatível com a ação autorizada: products.edit”.

Base de desenvolvimento: arquivo único `v6.18.4.html` entregue nesta conversa. Commit correspondente à v6.18.4 não consultado nem confirmado; não presumir publicação no GitHub. A aprovação original foi documentada no contexto; a autorização vigente acima determina manutenção automática dos Markdown pertinentes na pasta `memory/`.

## Decisão sobre persistência — 09/11/2026

Após confirmar escrita e criação de arquivos na main, o usuário autorizou permanentemente atualizar os Markdown pertinentes de memory por aprovação de versão ou pedido equivalente de registro. A restrição anterior de atualizar apenas cópias no contexto foi superada. A falha de criação de branch foi distinguida do acesso funcional a arquivos. Os limites técnicos e de escopo constam na regra vigente acima.

## Decisão e aprovação — 09/11/2026, v6.18.4

O teste anterior do usuário confirmou gravação indevida de sete campos de equipamento usando `products.edit`; somente `productId` já era bloqueado. Após a correção, o usuário repetiu o teste no site e confirmou as oito recusas pela regra de autorização, com HTTP 400 e mensagem específica.

O usuário declarou “versão aprovada” para a v6.18.4. Decisão: comparar o equipamento inteiro com a normalização determinística, em vez de liberar qualquer alteração nos campos série/tipo/HCE/saldo. Motivo: permitir somente consequências legítimas da categoria e impedir que a mesma operação esconda alterações independentes.

O HTML passou a normalizar somente quando a categoria muda e alinhou saldo/tipo/HCE ao resultado esperado pelo banco. Não houve escrita no GitHub. Histórico e decisões anteriores ficam preservados abaixo.

## Histórico preservado — estado aprovado anterior, v6.18.3

O conteúdo seguinte descreve o estado anterior; as seções acima definem o estado vigente da v6.18.4.

**Versão atual aprovada: v6.18.3 — aprovação explícita em 09/11/2026.**

Commit confirmado no `main`: `96da47f756cfe52abe5b15a19d61808d342651a3` (`v6.18.3`, de 06/11/2026). O blob do HTML entregue coincide com o `index.html` desse commit: `a3c2943bd89498acd6534aa69719f56a01ae71f4`.

## Decisão aprovada em 09/11/2026

O usuário utilizou a expressão exata “versão aprovada” para a v6.18.3. A prevenção de XSS e a validação de identificadores passam de provisórias a aprovadas.

A implementação converteu 39 handlers dinâmicos para delegação, revisou escapes de atributos, validou entradas de estado e garantiu restauração do estado anterior em falhas. A migração de validação de IDs foi aplicada ao Supabase em 06/11/2026. CSP foi deliberadamente mantida para etapa posterior; autenticação, permissões, `products.edit` e leitura por módulo não foram corrigidas nesta versão.

O commit v6.18.3 já estava no main em 06/11/2026 e foi confirmado na aprovação. As fases v6.18.4 em diante continuam propostas, sem implementação nesta aprovação.

Em 09/11/2026 a criação da branch `docs/v6.18.3-aprovada` foi recusada com HTTP 403, `Resource not accessible by integration`. Nenhum documento foi escrito no GitHub por esta operação. Os seis Markdown foram atualizados de forma persistente no contexto; por instrução posterior do usuário, não há pendência de inclusão no repositório.

O resultado do teste manual de ID sugerido no console não foi informado; não registrar sua execução como comprovada. O erro transitório de sincronização na v6.18.2 não foi reproduzido pelo usuário e sua causa não foi determinada.

## Histórico preservado — fotografia de 06/11/2026 anterior à implementação

As informações abaixo descrevem a v6.18.2 e o planejamento daquele momento. Afirmações como “atual”, “não aplicado” ou “próxima etapa” nesse registro são históricas; o estado vigente é o registrado acima.


Este registro preserva motivos e estado das decisões. **“Planejada” não significa implementada.** Datas referem-se às informações disponíveis nas conversas e consultas recuperadas.

## Base atual e fluxo de trabalho

| Data/contexto | Decisão ou fato | Estado |
|---|---|---|
| 06/11/2026 | O usuário confirmou `v6.18.2` como versão atual aprovada. A leitura do GitHub apontou o commit `2a6b14e93430211ea838590f1b0cb267c426e13d`, mensagem `v6.18.2`; o blob do `index.html` anexado coincide com `9f93435fc47022bbad1516af1c756ee943555f84`. | Base de referência confirmada. |
| Histórico do projeto | O ERP foi consolidado em aplicação monolítica de HTML único com CSS/JS embutidos, usando Supabase Auth e sincronização do estado operacional. | Implementado na base. |
| Histórico do projeto | Alterações devem ser isoladas em branch temporária; o usuário revisa e faz o merge manual após aprovação. Não alterar `main` por conta própria. | Regra de trabalho recuperada; verificar acesso atual antes de qualquer ação. |
| Histórico do projeto | O fluxo de escrita pelo conector GitHub já encontrou erro 403. | Limitação anterior; não foi revalidada nesta etapa. |

## Decisões e funcionalidades de produto registradas

- Navegação atual inclui Equipamentos, Produtos, Montar Kit, Kits Ativos, Calculadora de Diárias, Usuários, Permissões, Histórico e Dados; área Conta também existe. O módulo Sankhya não está no HTML v6.18.2.
- A sincronização usa um estado JSON versão 3, revisão otimista e RPC de escrita que valida ações no servidor.
- Foram incorporados autenticação, níveis de acesso, perfis customizados, aprovações, presença e histórico administrativo.
- Impressões, importação/exportação, regras de cadastro e apresentação visual são parte do comportamento aprovado da v6.18.2; devem ser preservadas ao corrigir segurança.

## Auditoria de segurança e roteiro

| Ordem proposta | Mudança | Motivo/risco | Estado |
|---|---|---|---|
| v6.18.3 | Prevenção de XSS: validar IDs, remover dados dinâmicos de handlers inline e revisar renderização HTML. | Maior risco confirmado: ID aceito pelo banco pode alcançar atributo executável; os testes da transcrição mostraram interpretação de markup. Mudanças no HTML têm impacto alto e regressões possíveis em listas, kits e impressão. | Próxima implementação planejada; ainda não iniciada. |
| v6.18.4 proposta | Corrigir a autorização de `products.edit`, preservando normalizações legítimas ligadas à categoria. | Evitar que permissão de produto modifique campos independentes de equipamento. Risco de rejeitar normalização legítima. | Planejada, não implementada. |
| v6.18.5 proposta | Padronizar as verificações de usuário ativo e aprovado. | Impedir acesso operacional por usuário pendente/inativo sem quebrar a tela de espera e aprovação. | Planejada, não implementada. |
| v6.18.6 proposta | Adicionar SRI ao script Supabase e revisar proteção contra senhas vazadas/configuração de Auth; preparar CSP. | Reduzir risco de cadeia/CDN e credenciais. SRI incompatível pode impedir login; política de senha pode dificultar cadastros. | Planejada, não implementada. |
| v6.18.7 proposta | Aplicar CSP efetiva após modo de relatório, refatoração dos eventos e homologação. | CSP estrita pode bloquear scripts, estilos, WebSocket, PDFs/blob, exportações e impressão. | Planejada, não implementada. |
| Etapa arquitetural | Restringir leituras do estado por módulo, possivelmente separando dados ou criando API seletiva. | A leitura atual expõe o JSON completo a qualquer usuário ativo; alteração arriscada para sincronização e relações entre módulos. | Planejada para depois das refatorações anteriores. |

Os números v6.18.3–v6.18.7 são uma proposta de organização registrada na conversa; não são tags, arquivos de versão ou commits existentes.

## Decisão sobre CSP

A CSP não deve ser ativada estritamente na primeira entrega. A transcrição registrou que permitir scripts por hashes não mantém os handlers `onclick` funcionando. A ordem escolhida foi: remover dependências inline, testar configuração em ambiente de relatório/homologação e só então aplicar política efetiva por cabeçalhos HTTP. A configuração real da hospedagem ainda precisa ser confirmada.

## Decisão sobre Sankhya

O usuário informou que a permissão `sankhya.view` pode ser removida. A consulta no banco mostrou a chave em `role_permissions` para `operator` (`true`) e `viewer` (`false`), sem perfis customizados contendo a chave; o HTML atual não possui módulo Sankhya. **A decisão está registrada, mas a remoção não foi executada.**

## Divergência de contagem resolvida

A transcrição cita 236 IDs numa passagem e 242 em outra. A consulta atual ao estado no Supabase encontrou 242 registros: 56 produtos, 66 códigos, 119 equipamentos e 1 kit. Para a fotografia desta documentação, usa-se o total medido de 242; a divergência textual da transcrição fica preservada como observação histórica.

