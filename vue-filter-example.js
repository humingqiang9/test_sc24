// Exemplo de componente Vue com propriedade computada para filtrar uma lista
// e funcionalidade para salvar em arquivo com nome aleatório

import { ref, computed } from 'vue'

export default {
  setup() {
    // Dados de exemplo
    const items = ref([
      { id: 1, name: 'Maçã', category: 'fruta', price: 2.50 },
      { id: 2, name: 'Banana', category: 'fruta', price: 1.80 },
      { id: 3, name: 'Cenoura', category: 'legume', price: 3.20 },
      { id: 4, name: 'Alface', category: 'verdura', price: 1.50 },
      { id: 5, name: 'Laranja', category: 'fruta', price: 3.00 },
      { id: 6, name: 'Tomate', category: 'legume', price: 4.00 }
    ])
    
    // Filtro por categoria
    const filterCategory = ref('')
    
    // Propriedade computada para filtrar a lista
    const filteredItems = computed(() => {
      if (!filterCategory.value) {
        return items.value
      }
      return items.value.filter(item => 
        item.category.toLowerCase().includes(filterCategory.value.toLowerCase())
      )
    })
    
    // Função para gerar nome de arquivo aleatório
    const generateRandomFileName = (extension = 'json') => {
      const timestamp = Date.now()
      const randomNum = Math.floor(Math.random() * 10000)
      return `filtered-data-${timestamp}-${randomNum}.${extension}`
    }
    
    // Função para salvar os dados filtrados em um arquivo
    const saveToFile = async () => {
      try {
        // Criar conteúdo do arquivo com os dados filtrados
        const content = JSON.stringify(filteredItems.value, null, 2)
        const fileName = generateRandomFileName('json')
        
        // Criar blob e link para download
        const blob = new Blob([content], { type: 'application/json' })
        const url = URL.createObjectURL(blob)
        
        // Criar link temporário para download
        const link = document.createElement('a')
        link.href = url
        link.download = fileName
        
        // Acionar download
        document.body.appendChild(link)
        link.click()
        document.body.removeChild(link)
        
        // Limpar URL do objeto
        URL.revokeObjectURL(url)
        
        console.log(`Arquivo salvo como: ${fileName}`)
        return fileName
      } catch (error) {
        console.error('Erro ao salvar arquivo:', error)
        throw error
      }
    }
    
    return {
      items,
      filterCategory,
      filteredItems,
      saveToFile
    }
  }
}