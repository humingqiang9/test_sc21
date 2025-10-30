import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RandomUserComponent } from './angular-component-random-user.component';
import { RandomDataService } from './angular-module-random-12345.service';

@NgModule({
  declarations: [
    RandomUserComponent
  ],
  imports: [
    CommonModule
  ],
  providers: [
    RandomDataService
  ],
  exports: [
    RandomUserComponent
  ]
})
export class RandomUserModule { }