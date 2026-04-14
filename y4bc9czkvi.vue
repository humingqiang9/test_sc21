<template>
  <div class="data-loader">
    <h2>Cargador de Datos</h2>
    <div v-if="loading">Cargando datos...</div>
    <div v-else-if="error">{{ error }}</div>
    <div v-else>
      <ul>
        <li v-for="item in datos" :key="item.id">
          {{ item.nombre }}
        </li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'DataLoader',
  data() {
    return {
      datos: [],
      loading: false,
      error: null
    };
  },
  created() {
    this.cargarDatos();
  },
  methods: {
    async cargarDatos() {
      this.loading = true;
      this.error = null;
      
      try {
        // Simulación de llamada a API
        const respuesta = await fetch('https://jsonplaceholder.typicode.com/users');
        
        if (!respuesta.ok) {
          throw new Error('Error al cargar los datos');
        }
        
        this.datos = await respuesta.json();
      } catch (err) {
        this.error = err.message;
      } finally {
        this.loading = false;
      }
    }
  }
};
</script>

<style scoped>
.data-loader {
  padding: 20px;
  font-family: Arial, sans-serif;
}

.data-loader h2 {
  color: #333;
}

.data-loader ul {
  list-style-type: none;
  padding: 0;
}

.data-loader li {
  padding: 8px 0;
  border-bottom: 1px solid #eee;
}
</style>
