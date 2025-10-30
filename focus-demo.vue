<template>
  <div class="focus-demo">
    <h2>Vue自定义聚焦指令演示</h2>
    
    <!-- 使用自定义聚焦指令 -->
    <div class="input-group">
      <label>自动聚焦输入框:</label>
      <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    </div>
    
    <div class="input-group">
      <label>条件聚焦输入框:</label>
      <input v-focus="shouldFocus" type="text" placeholder="根据条件决定是否聚焦" />
    </div>
    
    <div class="controls">
      <button @click="toggleFocus">切换聚焦状态</button>
      <button @click="shouldFocus = true">强制聚焦条件输入框</button>
    </div>
    
    <p>当前条件聚焦状态: {{ shouldFocus ? '开启' : '关闭' }}</p>
  </div>
</template>

<script>
export default {
  name: 'FocusDemo',
  data() {
    return {
      shouldFocus: false
    }
  },
  methods: {
    toggleFocus() {
      this.shouldFocus = !this.shouldFocus;
    }
  },
  directives: {
    // 局部注册聚焦指令
    focus: {
      mounted(el, binding) {
        if (binding.value !== false) {
          setTimeout(() => {
            el.focus();
          }, 0);
        }
      },
      updated(el, binding) {
        if (binding.value) {
          setTimeout(() => {
            el.focus();
          }, 0);
        }
      }
    }
  }
}
</script>

<style scoped>
.focus-demo {
  max-width: 500px;
  margin: 20px auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.input-group {
  margin-bottom: 15px;
}

.input-group label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

input {
  width: 100%;
  padding: 10px;
  border: 2px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
}

input:focus {
  border-color: #409eff;
  outline: none;
}

.controls {
  margin: 20px 0;
}

button {
  padding: 8px 15px;
  margin-right: 10px;
  background-color: #409eff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #66b1ff;
}

p {
  margin-top: 15px;
  font-style: italic;
}
</style>