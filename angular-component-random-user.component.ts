import { Component, OnInit } from '@angular/core';
import { User, RandomDataService } from './angular-module-random-12345.service';

@Component({
  selector: 'app-random-user',
  template: `
    <div class="user-container">
      <h2>Random Users</h2>
      <div *ngFor="let user of users" class="user-card">
        <h3>{{ user.name }}</h3>
        <p>Email: {{ user.email }}</p>
        <p>ID: {{ user.id }}</p>
      </div>
    </div>
  `,
  styles: [`
    .user-container {
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    .user-card {
      border: 1px solid #ccc;
      padding: 10px;
      margin: 10px 0;
      border-radius: 4px;
      background-color: #f9f9f9;
    }
  `]
})
export class RandomUserComponent implements OnInit {
  users: User[] = [];

  constructor(private randomDataService: RandomDataService) { }

  ngOnInit(): void {
    this.randomDataService.getRandomUsers().subscribe(data => {
      this.users = data;
    });
  }
}