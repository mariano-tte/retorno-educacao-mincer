# 04 — Retorno da educação (equação de Mincer)

**Pergunta:** quanto um ano a mais de escolaridade aumenta o salário?
**Dados:** Wages (pacote `plm`): 595 indivíduos, 1976–1982, sem download.
**Método:** regressão de log do salário por escolaridade, experiência, experiência ao quadrado e controles; erros-padrão robustos (HC1).

**Resultados**
- Cada ano adicional de escolaridade está associado a **5,7%** a mais de salário (IC95%: 5,2% a 6,2%).
- Tabela completa em `saidas/regressao_mincer.csv`.

**Limite:** a regressão mostra associação, não causa. Não há controle de habilidade inata.

**Como rodar:** `Rscript analise.R`.
