<template>
  <div class="login-form-container">
    <form @submit.prevent="handleSubmit" class="login-form">
      <h2>Вход в систему</h2>
      
      <div class="form-group">
        <label for="email">Email:</label>
        <input 
          id="email"
          v-model="email" 
          type="email" 
          required 
          placeholder="Введите ваш email"
          class="form-control"
        />
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input 
          id="password"
          v-model="password" 
          type="password" 
          required 
          placeholder="Введите ваш пароль"
          class="form-control"
        />
      </div>
      
      <div class="form-group">
        <button type="submit" :disabled="!isValid" class="btn btn-primary">
          Войти
        </button>
      </div>
      
      <div class="form-footer">
        <p>
          <a href="#" @click.prevent="onForgotPassword">Забыли пароль?</a>
        </p>
        <p>
          Нет аккаунта? <a href="#" @click.prevent="onRegister">Зарегистрироваться</a>
        </p>
      </div>
    </form>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: ''
    }
  },
  computed: {
    isValid() {
      // Check if both email and password are filled
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      return emailRegex.test(this.email) && this.password.length >= 6
    }
  },
  methods: {
    handleSubmit() {
      // Validate and submit login data
      if (this.isValid) {
        // Emit login event with user data
        this.$emit('login', {
          email: this.email,
          password: this.password
        })
      }
    },
    onForgotPassword() {
      // Emit event for password recovery
      this.$emit('forgot-password')
    },
    onRegister() {
      // Emit event for registration
      this.$emit('register')
    }
  }
}
</script>

<style scoped>
.login-form-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f5f5f5;
  padding: 20px;
}

.login-form {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.form-group {
  margin-bottom: 1rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
  color: #333;
}

.form-control {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  box-sizing: border-box;
}

.form-control:focus {
  outline: none;
  border-color: #007bff;
  box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.25);
}

.btn {
  width: 100%;
  padding: 0.75rem;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
}

.btn-primary {
  background-color: #007bff;
  color: white;
}

.btn:disabled {
  background-color: #ccc;
  cursor: not-allowed;
}

.form-footer {
  margin-top: 1.5rem;
  text-align: center;
}

.form-footer a {
  color: #007bff;
  text-decoration: none;
}

.form-footer a:hover {
  text-decoration: underline;
}

h2 {
  text-align: center;
  margin-bottom: 1.5rem;
  color: #333;
}
</style>