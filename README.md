# CRUZON Planner RH

> Neste repositório também está o **CruzInvest** (pasta [`cruzinvest/`](cruzinvest/README.md)), app de acompanhamento da carteira de investimentos.
>
> E o **CruzOn Finance** (pasta [`finance/`](finance/README.md)), gestão financeira pessoal: receitas, despesas, cartões, orçamentos e metas. Endereço: `https://lucascruz2012.github.io/cruzon-planner/finance/`
>
> E o **CruzOn Time** (pasta [`time/`](time/README.md)), cartão de ponto com jornadas 5x2/12x36, intervalo móvel, abonos e banco de horas. Endereço: `https://lucascruz2012.github.io/cruzon-planner/time/`
>
> **Página de apresentação** dos três apps (para indicações): [`conheca/`](conheca/index.html) · **Avisos para o administrador** por e-mail/WhatsApp: [`avisos/LEIA-ME.md`](avisos/LEIA-ME.md) · **Pix na assinatura**: rode [`supabase/14-pix.sql`](supabase/14-pix.sql) uma vez. **Assinatura do Finance e do CruzInvest** (teste e acesso por app): rode [`supabase/15-acesso-por-app.sql`](supabase/15-acesso-por-app.sql) uma vez. **Teste automático no Planner** (sem precisar liberar): rode [`supabase/16-planner-teste-automatico.sql`](supabase/16-planner-teste-automatico.sql) uma vez. **E-mail em cópia nos avisos**: rode [`supabase/17-aviso-copia.sql`](supabase/17-aviso-copia.sql) uma vez. **Cópia do relatório do CruzInvest** para o mesmo e-mail em cópia dos avisos: rode [`supabase/21-relatorio-copia.sql`](supabase/21-relatorio-copia.sql) uma vez, com a chave combinada. **Administrador gratuito em todos os apps**: rode [`supabase/19-admin-livre-todos-apps.sql`](supabase/19-admin-livre-todos-apps.sql) uma vez. **Preços automáticos na página Conheça**: rode [`supabase/20-precos-publicos.sql`](supabase/20-precos-publicos.sql) uma vez.

Aplicativo de planejamento semanal de atividades de RH/DP — arquivo único, sem instalação e sem servidor.

**Acesso:** https://SEU-USUARIO.github.io/cruzon-planner/
*(troque `SEU-USUARIO` pelo seu usuário do GitHub depois de ativar o Pages)*

---

## Como publicar (primeira vez)

1. No GitHub, clique em **New repository**. Nome sugerido: `cruzon-planner`. Deixe **Public** e clique em **Create repository**.
2. Na tela seguinte, clique em **uploading an existing file** e arraste o `index.html` (e este `README.md`, se quiser). Clique em **Commit changes**.
3. Vá em **Settings → Pages**. Em *Source*, escolha **Deploy from a branch**; em *Branch*, selecione **main** e a pasta **/ (root)**. Clique em **Save**.
4. Aguarde de 1 a 2 minutos e abra o endereço que o GitHub mostrar no topo da página de Pages.

## Como atualizar para uma versão nova

1. No repositório: **Add file → Upload files**.
2. Arraste o `index.html` novo (mesmo nome) e confirme em **Commit changes** — o GitHub substitui o arquivo.
3. Em cerca de um minuto o site está no ar. Se o navegador insistir na versão antiga, atualize com **Ctrl + F5**.

> Trocar o arquivo **não apaga as atividades**: elas ficam gravadas no navegador de cada pessoa, não dentro do arquivo.

## Antes de migrar do arquivo local para o site

Os dados do arquivo aberto por duplo clique (`file://`) **não** aparecem no site, porque o navegador trata os dois como lugares diferentes. Para levar tudo:

1. No arquivo local: **Ajustes → Exportar backup completo**.
2. Abra o site pela primeira vez, crie o mesmo perfil de administrador e vá em **Ajustes → Restaurar backup**.
3. Selecione o arquivo `.json` exportado no passo 1.

## O que é público e o que não é

- **Público:** o código do aplicativo, o logotipo e a arte da tela de login — qualquer pessoa com o endereço vê a tela de login.
- **Não público:** as atividades, os perfis e as senhas. Nada disso vai para o GitHub — fica no navegador de cada computador, com o cofre criptografado em AES-256.
- Cada computador/navegador tem a sua própria base. Para levar dados de um para o outro, use exportar/restaurar backup.

## Estrutura

- `index.html` — o aplicativo inteiro (páginas, estilos, scripts, fontes, logotipo e imagens embutidos).
