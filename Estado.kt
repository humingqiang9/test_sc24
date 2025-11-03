/**
 * Classe selada que representa diferentes estados possíveis
 */
sealed class Estado {
    object Carregando : Estado()
    object Sucesso : Estado()
    object Erro : Estado()
    data class ComDado(val dado: String) : Estado()
}