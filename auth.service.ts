import { Injectable } from '@angular/core';

export interface User {
  id: number;
  username: string;
  email: string;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUser: User | null = null;
  private isAuthenticatedValue = false;

  constructor() { }

  login(username: string, password: string): boolean {
    // Lógica de autenticación simulada
    if (username && password) {
      this.currentUser = {
        id: 1,
        username: username,
        email: 'user@example.com'
      };
      this.isAuthenticatedValue = true;
      return true;
    }
    return false;
  }

  logout(): void {
    this.currentUser = null;
    this.isAuthenticatedValue = false;
  }

  isAuthenticated(): boolean {
    return this.isAuthenticatedValue;
  }

  getCurrentUser(): User | null {
    return this.currentUser;
  }

  getToken(): string | null {
    // En una implementación real, devolvería un token real
    return this.isAuthenticated() ? 'fake-jwt-token' : null;
  }
}