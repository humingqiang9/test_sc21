<template>
  <div>
    <h1>Vue Focus Directive Example</h1>
    <input v-focus type="text" placeholder="This input will be focused on mount" />
    <br><br>
    <input type="text" placeholder="This input will not be focused" />
    <br><br>
    <input v-focus-immediate type="text" placeholder="This input will be focused immediately" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // 定义聚焦指令
    focus: {
      // 在绑定元素的父组件被挂载后调用
      mounted(el) {
        el.focus();
      }
    },
    // 立即聚焦指令（在元素插入到DOM后立即聚焦）
    'focus-immediate': {
      // 在绑定元素插入到DOM后调用
      inserted(el) {
        el.focus();
      },
      // Vue 3 中使用 mounted 替代 inserted
      mounted(el) {
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>