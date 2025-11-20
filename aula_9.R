#normal padronizada
z <- 1.23
area_esquerda <- pnorm(z)
print(area_direita)
#pnorm fornece area a esquerda, eh a area acumulada
area_esquerda <- 1 - pnorm(z)
print(area_esquerda)
sum(area_direita,area_esquerda)
densidade <- dnorm(z)
print(densidade)
za <- 3.43
area_esquerda_za <- pnorm(za)
print(area_esquerda_za)
area_direita_za <- 1 - pnorm(za)
print(area_direita_za)
sum(area_esquerda_za,area_direita_za)

zb <- 0.93
area_esquerda_zb <- pnorm(zb)
print(area_esquerda_zb)
area_direita_zb <- 1 - pnorm(zb)
print(area_direita_zb)
#agora area intervalar
zc <- 0
area_esquerda_zc <- pnorm(zc)
print (area_esquerda_zc)
zx <- 1.73
area_esquerda_zx <- pnorm(zx)
print(area_esquerda_zx)
#area entre intervalos
area_entre_intervalos <- area_esquerda_zx - area_esquerda_zc
print(area_entre_intervalos)
# o grafico abaixo esta mostrando como a dnorm mostra a altura da curva e nao a area.
library(ggplot2)
z_seq <- seq(-3, 3, 0.01)
df <- data.frame(z = z_seq, densidade = dnorm(z_seq))

ggplot(df, aes(x = z, y = densidade)) +
  geom_line() +
  geom_vline(xintercept = 1.23, linetype = "dashed", color = "red") +
  geom_point(aes(x = 1.23, y = dnorm(1.23)), color = "blue", size = 3) +
  annotate("text", x = 1.23, y = dnorm(1.23) + 0.02,
           label = paste0("Altura = ", round(dnorm(1.23), 4)),
           color = "blue") +
  labs(title = "Função densidade da normal padrão",
       x = "z", y = "Densidade (altura)")
#parei slide 39 - o restante dos exercicios sao analogos