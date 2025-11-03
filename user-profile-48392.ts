import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  avatar: string;
  bio: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img [src]="userProfile.avatar" alt="Profile Picture" class="avatar">
        <div class="user-info">
          <h1>{{ userProfile.firstName }} {{ userProfile.lastName }}</h1>
          <p class="email">{{ userProfile.email }}</p>
          <p class="phone">{{ userProfile.phone }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <h2>About</h2>
        <p>{{ userProfile.bio }}</p>
        
        <div class="info-grid">
          <div class="info-item">
            <label>Member since:</label>
            <span>{{ userProfile.joinDate | date:'longDate' }}</span>
          </div>
          <div class="info-item">
            <label>Status:</label>
            <span [class.active]="userProfile.isActive" [class.inactive]="!userProfile.isActive">
              {{ userProfile.isActive ? 'Active' : 'Inactive' }}
            </span>
          </div>
          <div class="info-item">
            <label>User ID:</label>
            <span>{{ userProfile.id }}</span>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #e0e0e0;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .user-info h1 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email, .phone {
      margin: 3px 0;
      color: #666;
    }
    
    .profile-details h2 {
      margin-top: 0;
      color: #333;
      border-bottom: 1px solid #eee;
      padding-bottom: 10px;
    }
    
    .info-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 15px;
      margin-top: 15px;
    }
    
    .info-item {
      display: flex;
      flex-direction: column;
    }
    
    .info-item label {
      font-weight: bold;
      color: #555;
      margin-bottom: 3px;
      font-size: 0.9em;
    }
    
    .active {
      color: green;
      font-weight: bold;
    }
    
    .inactive {
      color: red;
      font-weight: bold;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1001,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    avatar: 'https://via.placeholder.com/100',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating user-friendly applications and solving complex problems.',
    joinDate: new Date(2022, 2, 15),
    isActive: true
  };

  constructor() { }

  ngOnInit(): void {
  }
}