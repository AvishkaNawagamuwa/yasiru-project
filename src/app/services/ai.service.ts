import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ChatMessage {
  text: string;
  isUser: boolean;
  timestamp: Date;
}

export interface Product {
  id: number;
  name: string;
  gender: string;
  color: string;
  price: number;
  category: string;
  description: string;
  style: string;
  imageUrls: string[];
  sizes: string[];
  occasions: string[];
}

export interface ChatResponse {
  aiMessage: string;
  products: Product[];
  followUpQuestions: string[];
}

@Injectable({
  providedIn: 'root'
})
export class AiService {
  private apiUrl = 'http://localhost:8080/api/ai';

  constructor(private http: HttpClient) { }

  sendMessage(message: string): Observable<ChatResponse> {
    return this.http.post<ChatResponse>(`${this.apiUrl}/chat`, { message });
  }
}
