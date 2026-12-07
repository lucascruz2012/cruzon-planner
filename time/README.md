# CruzOn Time · Cartão de ponto

Cartão de ponto com jornadas parametrizáveis, intervalo móvel, abonos e banco de horas.

**Endereço:** `https://lucascruz2012.github.io/cruzon-planner/time/`

## Bater o ponto: dois toques

1. Toque no botão grande (**Iniciar jornada**, **Registrar saída** ou **Registrar retorno**).
2. Confirme. O app mostra a hora exata e um ✓ animado. Se não confirmar em 8 segundos, nada é registrado.

Na **saída**, a confirmação oferece duas opções: **Saída** (almoço, intervalo ou saída rápida, você vai retornar) ou **Encerrar jornada**. Não existe horário fixo de almoço: você sai e retorna quando precisar, quantas vezes precisar.

No computador: clique e clique, ou a tecla **P** e depois **Enter**. Segurando o ícone do app instalado no celular aparece o atalho **Bater ponto**.

## Gestão (administrador)

Quem faz o primeiro acesso vira o administrador. Em **Gestão → Empresa e PIN** dá para criar um PIN e travar essa área.

- **Colaboradores:** cada um tem sua jornada, data de início do banco, saldo inicial e marcações. Para trocar quem está batendo o ponto, toque no nome, no topo da tela.
- **Jornadas:**
  - modelos prontos (5x2 de 40h, 42h ou 36h; 4x3 de 36h; 6h diárias; 12x36) ou jornada personalizada;
  - carga por dia da semana ou por **ciclo** (trabalha X dias e folga Y, como na 12x36);
  - **intervalo móvel**: duração mínima, duração máxima e, se quiser, a janela de horário em que o intervalo pode começar;
  - intervalo fixo ou sem intervalo;
  - entrada prevista (para avisar de atraso) e tolerância;
  - a **conferência legal** avisa, enquanto você monta a jornada, se ela passa do limite semanal, se tem menos de 2 descansos, se tem dias demais ou se o intervalo é curto.
- **Motivos de abono:** lista pronta (atestado, consulta, doação de sangue, falecimento, casamento, nascimento de filho e outros do art. 473 da CLT). Dá para criar, editar e desligar motivos. Cada um vale para o dia inteiro, para horas ou para os dois.
- **Motivos de hora extra:** os atalhos que aparecem quando o colaborador justifica o horário a mais.
- **Regras legais:** limites semanais por data de vigência, já com a EC 141/2026 (fim da escala 6x1): **42h a partir de 16/12/2026** e **40h a partir de 16/12/2027**, com 2 dias de descanso. Também ficam aqui o limite diário, as 2h extras por dia, o descanso de 11h entre jornadas e os intervalos mínimo e máximo. Tudo é editável, para o caso de acordo, convenção ou mudança nas datas.

## Alertas automáticos do dia

Intervalo menor que o mínimo ou maior que o máximo · intervalo fora da janela da jornada · mais de 2h extras · descanso menor que 11h entre jornadas · entrada atrasada · marcação faltando · hora extra sem justificativa.

## Telas

- **Ponto:** relógio, anel da jornada, saldo do dia, saída prevista (considera o intervalo móvel), marcações e justificativa.
- **Mês:** saldo, horas trabalhadas, dias sem justificativa e alertas. Ao tocar num dia, dá para corrigir as marcações (o dia fica marcado como "ajustado"), mudar o tipo do dia e **abonar o dia inteiro ou só algumas horas**. Daqui saem o espelho de ponto (PDF) e a planilha (CSV).
- **Banco:** saldo, evolução dos últimos 6 meses, horas extras por motivo, abonos e lançamentos manuais (lançamentos só pelo administrador).
- **Perfil:** jornada do colaborador (somente leitura), tema, instalação e backup.

## Onde ficam os dados

Só no aparelho (localStorage), com todos os colaboradores juntos. Nada vai para servidor. O backup em **Perfil** serve para levar os dados para outro aparelho. Dados da versão 1 são migrados automaticamente.

O PIN é uma trava simples do aparelho, não uma proteção forte. Para cada colaborador bater o ponto no próprio celular e o administrador acompanhar à distância, o próximo passo é sincronizar com o Supabase, como nos outros apps CruzOn.

## Arquivos

- `index.html`: o aplicativo inteiro.
- `manifest.webmanifest` e `sw.js`: instalação e funcionamento sem internet.
- `icone.svg` e `icone-*.png`: ícones.
