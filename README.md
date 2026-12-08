# Retorno da educação (equação de Mincer)

Estimativa do retorno salarial de um ano adicional de escolaridade, a partir da equação minceriana.

## Pergunta

Quanto um ano a mais de escolaridade está associado a um aumento no salário?

## Dados

Painel `Wages` (pacote `plm`): 595 indivíduos norte-americanos observados entre 1976 e 1982. Não requer download.

## Metodologia

- Regressão do log do salário/hora sobre anos de escolaridade, experiência, experiência ao quadrado e controles (região, área metropolitana, estado civil, sindicalização, cor, ocupação de colarinho azul, semanas trabalhadas).
- Erros-padrão robustos à heterocedasticidade (HC1).
- Intervalo de confiança de 95% para o coeficiente de escolaridade.

## Resultados

- Cada ano adicional de escolaridade está associado a **5,7%** a mais de salário (IC 95%: 5,2% a 6,2%).
- Tabela completa em `saidas/regressao_mincer.csv`.

## Limitações

- Associação, não causalidade: pessoas com mais escolaridade podem ter mais habilidade ou mais apoio familiar, fatores que não estão no modelo.
- Estimação por MQO agrupado, sem efeitos fixos de indivíduo; não trata viés de seleção.

## Estrutura

- `analise.R`: script completo.
- `saidas/`: tabela de coeficientes com erros robustos.

## Como reproduzir

Requer R e os pacotes `plm`, `sandwich` e `lmtest`.

```r
install.packages(c("plm", "sandwich", "lmtest"))
```

```bash
Rscript analise.R
```
