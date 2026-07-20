# Relatórios Protheus Legado (descontinuados na 12.1.2510)

Fontes dos relatórios do TOTVS Protheus **descontinuados na release 12.1.2510**, já **adaptados para compilar como funções de usuário** no RPO do cliente.

## Como usar — só compilar e trocar no menu

1. **Compile** os fontes do(s) módulo(s) que você precisa (TDS ou extensão TOTVS no VS Code), incluindo os arquivos `.ch` e `.tres` das mesmas pastas no projeto/include path.
2. **Troque o tipo da rotina no menu** do Protheus (Configurador — SIGACFG, "Menus"): no item do relatório, altere o tipo de **Função Protheus** para **Função de Usuário**. O nome do programa continua o mesmo (ex.: `MATR460`) — o Protheus passa a chamar `U_MATR460` automaticamente.
3. Pronto — o relatório volta a funcionar exatamente como antes (mesmas perguntas/SX1, mesmos parâmetros).

> ⚠️ **Encoding:** os fontes estão em **Windows-1252 (CP1252)**. Não converta para UTF-8 ao editar/compilar, ou os acentos serão corrompidos.

## O que foi alterado nos fontes

Os fontes originais usavam `Function`, que **não compila em RPO de cliente** (reservada ao repositório padrão TOTVS). A adaptação foi:

| Situação original | Adaptação |
|---|---|
| Função principal do relatório (entra no menu) | `User Function` — chame como `U_NOME` |
| Funções auxiliares internas do próprio fonte | `Static Function` (sem impacto externo) |
| Funções compartilhadas entre fontes (bibliotecas, cabeçalhos comuns) | `User Function` + chamadas ajustadas para `U_` |
| Chamadas dinâmicas por string (`aRotina`, `FunName()`, `FindFunction`, validações de SX1, `FWLoadModel` etc.) | Strings ajustadas com prefixo `U_` |

Grupos de perguntas (SX1), títulos, nomes de arquivo de impressão e demais identificadores **não foram alterados**.

## Funções renomeadas (colisão de nomes)

O ADVPL considera apenas os **10 primeiros caracteres** de um símbolo. Com o prefixo `U_`, alguns nomes longos passariam a colidir entre si; estes foram renomeados (no menu, informe o **nome novo** como Função de Usuário):

| Nome original | Nome novo |
|---|---|
| CTBR010R4 | CTBR00R4 |
| GRAVAR455 | GRAVA455 |
| GRAVAR465 | GRAVA465 |
| JURRPAD024 | JURRP024 |
| JURRPAD025 | JURRP025 |
| JURRPAD026 | JURRP026 |
| JURRPAD031 | JURRP031 |
| MNR900VISU | MNR90ISU |
| MNTR375IMP | MNTR3IMP |
| MNTR375PES | MNTR3PES |
| MNTR990HG | MNTR90HG |
| OFIOR010E | OFIOR10E |
| OFIOR010N | OFIOR10N |
| VEICR500TP | VEICR0TP |
| VEICR501TP | VEICR1TP |
| VEICR501V | VEICR01V |

(`JURRPAD018` manteve o nome original.)

## Relatórios presentes em duas pastas — compile apenas uma cópia

Alguns relatórios pertencem a dois módulos e o fonte existe (idêntico) nas duas pastas. **Compilar as duas cópias gera erro de função duplicada no RPO** — escolha uma:

| Relatório(s) | Pastas |
|---|---|
| AGRR105, AGRR255 | AGRO e MATERIAIS |
| CDAR010, CDAR011, CDAR015, CDAR020, CDAR030, CDAR031 | CONTROLADORIA e FINANCEIRO |
| FATR010, FATR020, FATR030, FATR040, FATR050, FATR060, FATR320, FATR600 | MATERIAIS e VENDAS |
| MDTR940 | MEDICINA_DO_TRABALHO e QUALIDADE |

## Estrutura

Uma pasta por segmento/módulo (AGRO, CONTROLADORIA, FINANCEIRO, MATERIAIS, RH, VENDAS…), cada uma com os fontes `.prw`/`.prx`, os includes `.ch` e os recursos de tradução `.tres` dos relatórios daquele módulo.

## Observações

- Alguns fontes chamam funções do repositório padrão que continuam existindo no RPO (ex.: `CTBR462`, funções de framework) — nada a fazer nesses casos.
- Se um relatório for chamado por customização sua, ajuste a chamada para `U_NOME(...)`.
