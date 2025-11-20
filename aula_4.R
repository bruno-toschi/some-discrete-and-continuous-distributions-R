#vamos tentar aproximar binomial a poisson
#precisamos aumentar n e diminuir p de maneira que n*p fique constante

# Carregar pacote
library(ggplot2)

# Definir os parâmetros
lambda <- 3

# Simular distribuições binomiais com diferentes n e p
set.seed(123)  # Reprodutibilidade

sim_binom <- data.frame(
  valor = c(
    rbinom(10000, size = 10, prob = 0.3),
    rbinom(10000, size = 30, prob = 0.1),
    rbinom(10000, size = 100, prob = 0.03)
  ),
  tipo = factor(rep(c("n=10, p=0.3", "n=30, p=0.1", "n=100, p=0.03"), each = 10000))
)

# Simular a distribuição de Poisson para lambda = 3
sim_poisson <- data.frame(
  valor = rpois(10000, lambda = 3),
  tipo = "Poisson (λ = 3)"
)

# Juntar tudo
sim_total <- rbind(sim_binom, sim_poisson)

# Visualizar
ggplot(sim_total, aes(x = valor, fill = tipo)) +
  geom_histogram(binwidth = 1, position = "identity", alpha = 0.5, color = "black") +
  facet_wrap(~tipo, ncol = 2) +
  labs(
    title = "Aproximação da Binomial pela Poisson",
    x = "Número de Sucessos",
    y = "Frequência"
  ) +
  theme_minimal()

#chat fez melhor
#agora poisson a normal
# Pacotes
library(ggplot2)

# Parâmetro
lambda <- 40

# Simular a Poisson
set.seed(123) #seed deixa os resultados sempre iguais
poisson_sim <- rpois(10000, lambda = lambda)

# Transformar em data frame
dados <- data.frame(valor = poisson_sim)

# Plotar histograma da Poisson
ggplot(dados, aes(x = valor)) +
  geom_histogram(aes(y = ..density..), binwidth = 1, fill = "skyblue", color = "black", alpha = 0.6) +
  stat_function(fun = dnorm, args = list(mean = lambda, sd = sqrt(lambda)), 
                color = "red", size = 1.2) +
  labs(
    title = "Convergência da Poisson para a Normal",
    x = "Número de Ocorrências",
    y = "Densidade"
  ) +
  theme_minimal()

#vamos fazer um exercicio simples de poisson
dpois(2,3) #poisson com com x=2 e lambda igual a 3
#lambida 4 e x= 5
dpois(5,4)
