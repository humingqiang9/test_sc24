<template>
  <div>
    <h2>Loaded Data</h2>
    <div v-if="loading">Loading...</div>
    <div v-else-if="error">Error: {{ error }}</div>
    <ul v-else>
      <li v-for="item in data" :key="item.id">{{ item.name }}</li>
    </ul>
  </div>
</template>

<script>
export default {
  name: 'MyDataComponent',
  data() {
    return {
      data: [],
      loading: true,
      error: null
    }
  },
  async created() {
    try {
      // Simulate API call with fetch
      const response = await fetch('https://jsonplaceholder.typicode.com/users');
      if (!response.ok) {
        throw new Error(`HTTP error! status: ${response.status}`);
      }
      this.data = await response.json();
    } catch (err) {
      this.error = err.message;
    } finally {
      this.loading = false;
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}
</style>