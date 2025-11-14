import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { AiService, ChatMessage, Product } from '../../services/ai.service';

@Component({
  selector: 'app-ai-chatbot',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './ai-chatbot.component.html',
  styleUrl: './ai-chatbot.component.scss'
})
export class AiChatbotComponent implements OnInit {
  messages: ChatMessage[] = [];
  products: Product[] = [];
  userInput: string = '';
  isLoading: boolean = false;
  isChatOpen: boolean = false;

  constructor(private aiService: AiService) { }

  ngOnInit(): void {
    this.addMessage('Hello! I\'m your AI fashion assistant. Tell me what you\'re looking for! For example: "I need a black shirt for a wedding" or "show me casual women dresses"', false);
  }

  toggleChat(): void {
    this.isChatOpen = !this.isChatOpen;
  }

  sendMessage(): void {
    if (!this.userInput.trim() || this.isLoading) return;

    const userMessage = this.userInput.trim();
    this.addMessage(userMessage, true);
    this.userInput = '';
    this.isLoading = true;

    this.aiService.sendMessage(userMessage).subscribe({
      next: (response: any) => {
        this.addMessage(response.aiMessage, false);
        this.products = response.products || [];
        this.isLoading = false;
      },
      error: (error: any) => {
        console.error('Error:', error);
        this.addMessage('Sorry, I encountered an error. Please try again.', false);
        this.isLoading = false;
      }
    });
  }

  private addMessage(text: string, isUser: boolean): void {
    this.messages.push({
      text,
      isUser,
      timestamp: new Date()
    });
  }

  onKeyPress(event: KeyboardEvent): void {
    if (event.key === 'Enter' && !event.shiftKey) {
      event.preventDefault();
      this.sendMessage();
    }
  }
}
