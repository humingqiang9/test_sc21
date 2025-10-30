// 全局聚焦指令定义
// 可以在main.js中导入并全局注册

const focusDirective = {
  mounted(el, binding) {
    // 检查是否有绑定值，如果有则根据绑定值决定是否聚焦
    if (binding.value !== false) {
      // 在下一个DOM更新周期后聚焦元素
      // 这样可以确保元素已经完全渲染
      setTimeout(() => {
        el.focus();
      }, 0);
    }
  },
  updated(el, binding) {
    // 当绑定值更新时，根据新值决定是否聚焦
    if (binding.value) {
      setTimeout(() => {
        el.focus();
      }, 0);
    }
  }
};

// 导出指令定义
export default focusDirective;

// 如果需要在main.js中注册，可以使用以下代码：
/*
import { createApp } from 'vue';
import App from './App.vue';
import focusDirective from './global-focus-directive.js';

const app = createApp(App);
app.directive('focus', focusDirective);
app.mount('#app');
*/