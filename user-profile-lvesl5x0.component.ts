import { Component, Input } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <h2>User Profile</h2>
      </div>
      <div class="profile-content" *ngIf="user">
        <div class="profile-field">
          <label>Name:</label>
          <span>{{ user.name }}</span>
        </div>
        <div class="profile-field">
          <label>Email:</label>
          <span>{{ user.email }}</span>
        </div>
        <div class="profile-field">
          <label>Phone:</label>
          <span>{{ user.phone }}</span>
        </div>
        <div class="profile-field">
          <label>Website:</label>
          <span>{{ user.website }}</span>
        </div>
        <div class="profile-field" *ngIf="user.address">
          <label>Address:</label>
          <span>{{ user.address.street }}, {{ user.address.city }}, {{ user.address.zipcode }}</span>
        </div>
        <div class="profile-field" *ngIf="user.company">
          <label>Company:</label>
          <span>{{ user.company.name }}</span>
        </div>
      </div>
      <div *ngIf="!user" class="no-user">
        No user data available
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .profile-header h2 {
      color: #333;
      margin: 0;
    }
    
    .profile-content {
      display: flex;
      flex-direction: column;
    }
    
    .profile-field {
      display: flex;
      margin-bottom: 10px;
      padding-bottom: 8px;
      border-bottom: 1px solid #eee;
    }
    
    .profile-field label {
      font-weight: bold;
      min-width: 100px;
      color: #555;
    }
    
    .profile-field span {
      flex: 1;
      color: #333;
    }
    
    .no-user {
      text-align: center;
      color: #999;
      font-style: italic;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}