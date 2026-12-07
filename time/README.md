# CruzOn Time · Cartão de ponto

Cartão de ponto pessoal: marque seus pontos do dia, justifique as horas extras e acompanhe o banco de horas.

**Endereço:** `https://lucascruz2012.github.io/cruzon-planner/time/`

## O que já faz

- **Hoje:** um botão grande que sabe qual é a próxima marcação (entrada → intervalo → volta → saída), relógio ao vivo, anel de progresso da jornada, saldo do dia, **saída prevista** e banco de horas. Botão "Desfazer" depois de cada marcação.
- **Justificativa:** quando você passa do horário, o app pede o motivo (atalhos como *Demanda urgente*, *Fechamento / folha*, *Reunião*) e um campo de texto livre. Salva sozinho.
- **Mês:** saldo, horas trabalhadas, dias com hora extra e dias **sem justificativa**; gráfico de saldo por dia; lista de dias para editar marcações, tipo do dia (feriado, folga, férias, atestado, falta, compensação) e justificativa.
- **Banco:** saldo total, evolução dos últimos 6 meses, horas extras agrupadas por motivo e **lançamentos manuais** (horas pagas na folha, folga combinada, banco zerado…).
- **Espelho de ponto** para imprimir/salvar em PDF e **planilha CSV** do mês.
- **Ajustes:** jornada por dia da semana, intervalo, tolerância (padrão CLT de 10 min), início do banco, saldo inicial, tema claro/escuro, backup e restauração.
- **App instalável** (PWA): no celular, "Adicionar à tela de início"; no computador (Chrome/Edge), ícone de instalar na barra de endereço — abre em janela própria e funciona sem internet. Atalho no computador: tecla **P** registra o ponto.

## Onde ficam os dados

Só no aparelho (localStorage do navegador). Nada vai para o GitHub nem para servidor. Para levar para outro aparelho: **Ajustes → Exportar backup** e, no outro, **Restaurar backup**.

## Regras de cálculo

- Saldo do dia = trabalhado − jornada prevista do dia da semana.
- Diferença dentro da tolerância conta como zero (pode desligar em Ajustes).
- Hoje só entra no banco quando o expediente é encerrado; até lá aparece como "com hoje".
- Dia antigo com marcação ímpar (faltou a saída) não conta e aparece com o aviso "marcação faltando".
- Dias úteis sem marcação **não** contam como falta, a menos que você ligue essa opção em Ajustes.

## Arquivos

- `index.html` — o aplicativo inteiro.
- `manifest.webmanifest`, `sw.js` — instalação e funcionamento offline.
- `icone.svg` e `icone-*.png` — ícones.
