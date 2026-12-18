# PR 02 — Fundamentos ABAP

## Especificação
Relatório didático para calcular tarifa percentual sobre valor positivo, sem persistência ou integração real. Taxa entre 0 e 100 inclusive. Valores monetários com duas casas decimais. Usa parâmetros, tipos packed decimal, condicionais, operadores e saída WRITE. O total inclui a tarifa arredondada.

## Casos de aceitação (resultados esperados, ainda não executados em SAP)
| Caso | Valor | Taxa | Tarifa | Total |
|---|---:|---:|---:|---:|
| Positivo | 100 | 2,50 | 2,50 | 102,50 |
| Taxa zero | 100 | 0 | 0 | 100 |
| Limite superior | 100 | 100 | 100 | 200 |
| Valor zero | 0 | 2 | rejeitar | — |
| Valor negativo | -10 | 2 | rejeitar | — |
| Taxa negativa | 100 | -1 | rejeitar | — |
| Taxa acima do limite | 100 | 101 | rejeitar | — |
| Arredondamento | 10,01 | 2,50 | 0,25 | 10,26 |

## Execução
Em ambiente ABAP clássico autorizado, criar/importar o programa ZFIN_FUNDAMENTOS, ativar e executar via ADT ou SE38. Registrar entradas, saídas e release. Não há evidência de execução SAP neste momento. Testes unitários serão adicionados na etapa planejada; estes casos são especificações manuais.

## Limitações
O relatório é introdutório; não processa pagamentos reais. Valores muito grandes podem exceder a capacidade dos campos packed; tratamento de limites e exceções será refinado em PR posterior. ABAP Cloud não suporta este modelo clássico de relatório.
