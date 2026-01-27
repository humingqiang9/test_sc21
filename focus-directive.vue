<template>
  <div>
    <h2>Vue 自定义指令 - 聚焦输入框示例</h2>
    
    <!-- 使用 v-focus 指令 -->
    <input type="text" v-focus placeholder="页面加载时自动聚焦" />
    
    <br><br>
    
    <button @click="focusInput">点击按钮聚焦输入框</button>
    
    <input type="text" ref="myInput" placeholder="通过方法聚焦" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  
  directives: {
    // 全局自定义指令 - 自动聚焦
    focus: {
      mounted(el) {
        el.focus();
      }
    }
  },
  
  methods: {
    focusInput() {
      this.$refs.myInput.focus();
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
  margin: 10px 0;
  width: 300px;
}

button {
  padding: 8px 16px;
  background-color: #4CAF50;
  color: white;
  border: none;
  cursor: pointer;
  border-radius: 4px;
}

button:hover {
  background-color: #45a049;
}
</style>
