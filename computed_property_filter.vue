<template>
  <div class="container">
    <h1>Exemplo de Propriedade Computada para Filtrar Lista</h1>
    
    <div class="controls">
      <label for="filter">Filtrar por nome:</label>
      <input 
        id="filter" 
        v-model="filterText" 
        type="text" 
        placeholder="Digite para filtrar..." 
      />
      
      <label for="min-age">Idade mínima:</label>
      <input 
        id="min-age" 
        v-model.number="minAge" 
        type="number" 
        placeholder="Idade mínima" 
      />
    </div>
    
    <div class="results">
      <h2>Usuários ({{ filteredUsers.length }} encontrados)</h2>
      
      <div v-if="filteredUsers.length === 0" class="no-results">
        Nenhum usuário encontrado com os critérios especificados.
      </div>
      
      <div v-else class="user-list">
        <div 
          v-for="user in filteredUsers" 
          :key="user.id" 
          class="user-card"
        >
          <h3>{{ user.name }}</h3>
          <p>Idade: {{ user.age }}</p>
          <p>Departamento: {{ user.department }}</p>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'ComputedPropertyFilter',
  data() {
    return {
      filterText: '',
      minAge: 0,
      users: [
        { id: 1, name: 'João Silva', age: 28, department: 'TI' },
        { id: 2, name: 'Maria Oliveira', age: 34, department: 'RH' },
        { id: 3, name: 'Pedro Santos', age: 22, department: 'Financeiro' },
        { id: 4, name: 'Ana Costa', age: 31, department: 'TI' },
        { id: 5, name: 'Carlos Pereira', age: 45, department: 'Marketing' },
        { id: 6, name: 'Fernanda Lima', age: 29, department: 'TI' },
        { id: 7, name: 'Roberto Almeida', age: 37, department: 'Operações' }
      ]
    }
  },
  computed: {
    // Propriedade computada que combina múltiplos filtros
    filteredUsers() {
      return this.users.filter(user => {
        const matchesText = this.filterText 
          ? user.name.toLowerCase().includes(this.filterText.toLowerCase())
          : true;
          
        const matchesAge = user.age >= this.minAge;
        
        return matchesText && matchesAge;
      });
    }
  }
}
</script>

<style scoped>
.container {
  max-width: 800px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.controls {
  margin-bottom: 30px;
  padding: 20px;
  background-color: #f5f5f5;
  border-radius: 8px;
}

.controls label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.controls input {
  width: 100%;
  padding: 8px;
  margin-bottom: 15px;
  border: 1px solid #ddd;
  border-radius: 4px;
  box-sizing: border-box;
}

.results h2 {
  color: #333;
  border-bottom: 2px solid #007bff;
  padding-bottom: 10px;
}

.no-results {
  text-align: center;
  padding: 40px;
  color: #666;
  font-style: italic;
}

.user-list {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
  gap: 20px;
}

.user-card {
  border: 1px solid #ddd;
  border-radius: 8px;
  padding: 15px;
  background-color: white;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

.user-card h3 {
  margin-top: 0;
  color: #007bff;
}
</style>