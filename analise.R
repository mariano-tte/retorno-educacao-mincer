# Projeto 04 — Retorno da educação (equação de Mincer) com dados em painel
# Dados: Wages (pacote plm), 595 indivíduos, 1976–1982, sem download.
# Pergunta: quanto um ano a mais de escolaridade aumenta o log do salário?
library(plm)
library(sandwich)
library(lmtest)
data("Wages", package = "plm")

m <- lm(lwage ~ ed + exp + I(exp^2) + wks + bluecol + south + smsa + married + union + black, data = Wages)
erros <- coeftest(m, vcov = vcovHC(m, type = "HC1"))
print(erros)

coef_ed <- coef(m)["ed"]
ic <- confint(m, "ed", level = 0.95)
cat(sprintf("Retorno de 1 ano de escolaridade: %.1f%% (IC95%%: %.1f%% a %.1f%%)\n",
            100 * coef_ed, 100 * ic[1], 100 * ic[2]))

dir.create("saidas", showWarnings = FALSE)
write.csv(as.data.frame(unclass(erros)), "saidas/regressao_mincer.csv")
