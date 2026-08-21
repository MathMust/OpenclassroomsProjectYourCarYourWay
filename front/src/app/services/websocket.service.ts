import { Injectable } from '@angular/core';
import {
  Client,
  IMessage,
  StompSubscription
} from '@stomp/stompjs';

export interface ChatMessage {
  sender: string;
  content: string;
  timestamp: string;
}

@Injectable({
  providedIn: 'root'
})
export class WebsocketService {

  private client: Client;
  private subscription?: StompSubscription;

  constructor() {
    this.client = new Client({
      brokerURL: 'ws://localhost:8080/ws',
      reconnectDelay: 5000,
      debug: (message: string) => {
        console.log('[STOMP]', message);
      }
    });
  }

  connect(
    onMessage: (message: ChatMessage) => void,
    onConnected?: () => void
  ): void {
    this.client.onConnect = () => {
      console.log('WebSocket connected');
      this.subscription = this.client.subscribe(
        '/topic/messages',
        (message: IMessage) => {
          const chatMessage: ChatMessage =
            JSON.parse(message.body);
          onMessage(chatMessage);
        }
      );
      if (onConnected) {
        onConnected();
      }
    };

    this.client.onStompError = (frame) => {
      console.error(
        'STOMP error:',
        frame.headers['message'],
        frame.body
      );
    };

    this.client.onWebSocketError = (error) => {
      console.error(
        'WebSocket error:',
        error
      );
    };
    this.client.activate();
  }

  sendMessage(message: ChatMessage): void {
    if (!this.client.connected) {
      console.error(
        'WebSocket is not connected'
      );
      return;
    }

    this.client.publish({
      destination: '/app/chat',
      body: JSON.stringify(message)
    });
  }

  disconnect(): void {
    this.subscription?.unsubscribe();
    this.client.deactivate();
  }

}