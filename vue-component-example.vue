<template>
  <div class="app">
    <h1>Filtrar e Salvar Lista</h1>
    
    <div class="controls">
      <label for="category-filter">Filtrar por categoria:</label>
      <input 
        id="category-filter"
        v-model="filterCategory" 
        placeholder="Digite a categoria (ex: fruta, legume, verdura)"
      />
    </div>
    
    <div class="stats">
      <p>Total de itens: {{ items.length }}</p>
      <p>Itens filtrados: {{ filteredItems.length }}</p>
    </div>
    
    <div class="list-container">
      <h2>Lista de Itens</h2>
      <ul>
        <li v-for="item in filteredItems" :key="item.id">
          <strong>{{ item.name }}</strong> - {{ item.category }} - R$ {{ item.price.toFixed(2) }}
        </li>
      </ul>
    </div>
    
    <div class="actions">
      <button @click="saveToFile" :disabled="filteredItems.length === 0">
        Salvar dados filtrados em arquivo
      </button>
    </div>
  </div>
</template>

<script>
import { ref, computed } from 'vue'

export default {
  name: 'FilterAndSaveExample',
  setup() {
    // Dados de exemplo
    const items = ref([
      { id: 1, name: 'Maçã', category: 'fruta', price: 2.50 },
      { id: 2, name: 'Banana', category: 'fruta', price: 1.80 },
      { id: 3, name: 'Cenoura', category: 'legume', price: 3.20 },
      { id: 4, name: 'Alface', category: 'verdura', price: 1.50 },
      { id: 5, name: 'Laranja', category: 'fruta', price: 3.00 },
      { id: 6, name: 'Tomate', category: 'legume', price: 4.00 },
      { id: 7, name: 'Pepino', category: 'legume', price: 2.80 },
      { id: 8, name: 'Espinafre', category: 'verdura', price: 3.50 }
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
        const content = JSON.stringify({
          timestamp: new Date().toISOString(),
          filter: filterCategory.value,
          items: filteredItems.value
        }, null, 2)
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
        
        alert(`Arquivo salvo como: ${fileName}`)
        return fileName
      } catch (error) {
        console.error('Erro ao salvar arquivo:', error)
        alert('Ocorreu um erro ao salvar o arquivo.')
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
</script>

<style scoped>
.app {
  max-width: 800px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.controls {
  margin-bottom: 20px;
}

.controls label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.controls input {
  width: 100%;
  padding: 8px;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

.stats {
  margin-bottom: 20px;
  padding: 10px;
  background-color: #f5f5f5;
  border-radius: 4px;
}

.list-container {
  margin-bottom: 20px;
}

.list-container ul {
  list-style-type: none;
  padding: 0;
}

.list-container li {
  padding: 8px;
  margin-bottom: 5px;
  background-color: #f9f9f9;
  border-radius: 4px;
  border-left: 4px solid #007bff;
}

.actions {
  text-align: center;
}

button {
  background-color: #007bff;
  color: white;
  padding: 10px 20px;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
}

button:hover:not(:disabled) {
  background-color: #0056b3;
}

button:disabled {
  background-color: #ccc;
  cursor: not-allowed;
}
</style>