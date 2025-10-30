import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id?: number;
  username: string;
  email: string;
}

@Injectable({
  providedIn: 'root'
})
export class hvkakqnqcnService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  private isAuthenticatedSubject = new BehaviorSubject<boolean>(false);
  public isAuthenticated$ = this.isAuthenticatedSubject.asObservable();

  constructor() {
    // Verificar si hay un usuario autenticado en localStorage al iniciar
    this.checkStoredSession();
  }

  private checkStoredSession(): void {
    const storedUser = localStorage.getItem('currentUser');
    if (storedUser) {
      const user: User = JSON.parse(storedUser);
      this.currentUserSubject.next(user);
      this.isAuthenticatedSubject.next(true);
    }
  }

  login(username: string, password: string): Observable<boolean> {
    // Simulación de autenticación
    // En una aplicación real, aquí se haría una llamada HTTP al backend
    return new Observable(observer => {
      // Simulación de validación de credenciales
      if (username && password) {
        const user: User = {
          id: 1,
          username: username,
          email: `${username}@example.com`
        };
        
        // Almacenar usuario en el servicio
        this.currentUserSubject.next(user);
        this.isAuthenticatedSubject.next(true);
        
        // Almacenar en localStorage para persistencia
        localStorage.setItem('currentUser', JSON.stringify(user));
        
        observer.next(true);
      } else {
        observer.next(false);
      }
      observer.complete();
    });
  }

  logout(): void {
    // Eliminar usuario del servicio y localStorage
    this.currentUserSubject.next(null);
    this.isAuthenticatedSubject.next(false);
    localStorage.removeItem('currentUser');
  }

  register(userData: { username: string; email: string; password: string }): Observable<boolean> {
    // Simulación de registro
    return new Observable(observer => {
      // En una aplicación real, aquí se haría una llamada HTTP al backend
      console.log('Registro de usuario:', userData);
      observer.next(true);
      observer.complete();
    });
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  isAuthenticated(): boolean {
    return this.isAuthenticatedSubject.value;
  }

  // Método para verificar si el token ha expirado (simulado)
  isTokenExpired(): boolean {
    // En una aplicación real, aquí se verificaría la expiración del token JWT
    return false;
  }
}