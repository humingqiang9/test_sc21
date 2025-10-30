<template>
  <div>
    <h2>Filtro de Lista com Propriedade Computada</h2>
    
    <input v-model="searchTerm" placeholder="Filtrar itens..." />
    
    <ul>
      <li v-for="item in filteredList" :key="item.id">
        {{ item.name }} - {{ item.category }}
      </li>
    </ul>
    
    <p>Total de itens filtrados: {{ filteredList.length }}</p>
  </div>
</template>

<script>
export default {
  name: 'ComputedFilterExample',
  data() {
    return {
      searchTerm: '',
      items: [
        { id: 1, name: 'Maçã', category: 'Fruta' },
        { id: 2, name: 'Banana', category: 'Fruta' },
        { id: 3, name: 'Cenoura', category: 'Legume' },
        { id: 4, name: 'Alcatra', category: 'Carne' },
        { id: 5, name: 'Picanha', category: 'Carne' },
        { id: 6, name: 'Alface', category: 'Verdura' },
        { id: 7, name: 'Laranja', category: 'Fruta' }
      ]
    }
  },
  computed: {
    // Propriedade computada que filtra a lista com base no termo de busca
    filteredList() {
      if (!this.searchTerm) {
        return this.items;
      }
      
      return this.items.filter(item => 
        item.name.toLowerCase().includes(this.searchTerm.toLowerCase()) ||
        item.category.toLowerCase().includes(this.searchTerm.toLowerCase())
      );
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}

input {
  padding: 8px;
  margin-bottom: 16px;
  width: 300px;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 8px;
  margin: 4px 0;
  background-color: #f0f0f0;
  border-radius: 4px;
}
</style>