/**
 * Classe selada que representa diferentes estados possíveis em uma aplicação
 */
sealed class Estado {
    object Carregando : Estado()
    object Sucesso : Estado()
    object Erro : Estado()
    data class ComDado(val dado: String) : Estado()
    
    // Exemplo de função que poderia usar esses estados
    fun descricao(): String = when(this) {
        is Carregando -> "Carregando dados..."
        is Sucesso -> "Operação bem sucedida"
        is Erro -> "Ocorreu um erro"
        is ComDado -> "Estado com dado: $dado"
    }
}