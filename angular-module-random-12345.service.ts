import { Injectable } from '@angular/core';
import { Observable, of } from 'rxjs';

export interface User {
  id: number;
  name: string;
  email: string;
}

@Injectable({
  providedIn: 'root'
})
export class RandomDataService {
  
  constructor() { }

  getRandomUsers(): Observable<User[]> {
    const users: User[] = [
      { id: 1, name: 'John Doe', email: 'john@example.com' },
      { id: 2, name: 'Jane Smith', email: 'jane@example.com' },
      { id: 3, name: 'Bob Johnson', email: 'bob@example.com' }
    ];
    return of(users);
  }

  getRandomUser(id: number): Observable<User> {
    const user: User = { 
      id: id, 
      name: `User ${id}`, 
      email: `user${id}@example.com` 
    };
    return of(user);
  }
}