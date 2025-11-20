#intervalo de confianca para media
# x duracao de vida de uma peca, n = 100 pecas
# media x\ = 501,2, desvio padrao = 4
# ic de 95% para mi
media <- 501.2
standard_deviation <- 4
sam_ple <- 100
erro_padrao <- standard_deviation/sqrt(sam_ple)
print(erro_padrao)
#coeficente de confianca para 95 eh z = 1.96
limite_inferior <- media - erro_padrao*1.96
limite_superior <- media + erro_padrao*1.96
ic <- paste(limite_inferior, limite_superior)
print(ic)
#outro exemplo, amostra de n=100, e media amostral de 48ml, 
#queremos ic de 90 e 95 por cento de confianca
#desvio padrao de 5
#ic eh paramentro +- erro padrao * z
media_suco <- 48
amostra_garrafas <- 100
desvio_padrao_suco <- 5
erro_padro_suco <- desvio_padrao_suco/sqrt(amostra_garrafas) *1.64
limite_inferior_suco <- media_suco - erro_padro_suco
limite_superior_suco <- media_suco + erro_padro_suco
ic_suco <- paste(limite_inferior_suco, limite_superior_suco)
print(ic_suco)
#
desv_pad_cafe <- 10
media_cafe <- 485
amostra_cafe <- 25
erro_padrao_suco <- desv_pad_cafe/sqrt(amostra_cafe) * 1.96
limite_inferior_cafe <- media_cafe - erro_padrao_suco
limite_superior_cafe <- media_cafe + erro_padrao_suco
ic_cafe <- paste(limite_inferior_cafe, limite_superior_cafe)
print(ic_cafe)
