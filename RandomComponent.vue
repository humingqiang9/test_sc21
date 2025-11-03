<template>
  <div>
    <h1>Datos Cargados</h1>
    <ul>
      <li v-for="item in items" :key="item.id">{{ item.name }}</li>
    </ul>
    <p v-if="loading">Cargando...</p>
    <p v-if="error">Error: {{ error }}</p>
  </div>
</template>

<script>
export default {
  name: 'RandomComponent',
  data() {
    return {
      items: [],
      loading: true,
      error: null
    }
  },
  created() {
    // Simular la carga de datos en el gancho created
    this.loadData()
  },
  methods: {
    async loadData() {
      try {
        // Simulamos una llamada asincrónica para obtener datos
        await new Promise(resolve => setTimeout(resolve, 1000))
        
        // Datos simulados
        this.items = [
          { id: 1, name: 'Elemento 1' },
          { id: 2, name: 'Elemento 2' },
          { id: 3, name: 'Elemento 3' }
        ]
      } catch (err) {
        this.error = err.message
      } finally {
        this.loading = false
      }
    }
  }
}
</script>

<style scoped>
h1 {
  color: #42b883;
}
</style>