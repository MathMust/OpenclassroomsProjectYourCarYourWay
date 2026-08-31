import { Injectable } from '@angular/core';
import { Client, IMessage } from '@stomp/stompjs';
import { Observable, Subject } from 'rxjs';

export interface ChatMessage {
  requestId: number;
  userId: number;
  senderType: string;
  message: string;
}

@Injectable({
  providedIn: 'root'
})
export class WebsocketService {

  private client: Client;
  private messageSubject = new Subject<ChatMessage>();

  constructor() {

    this.client = new Client({
      brokerURL: 'ws://localhost:8080/ws',

      reconnectDelay: 5000,

      debug: (message: string) => {
        console.log(message);
      }
    });

    this.client.onConnect = () => {

      console.log('WebSocket connecté');

      this.client.subscribe(
        '/topic/messages',
        (message: IMessage) => {

          const chatMessage: ChatMessage =
            JSON.parse(message.body);

          this.messageSubject.next(chatMessage);
        }
      );
    };

    this.client.onStompError = (frame) => {
      console.error(
        'Erreur STOMP :',
        frame.headers['message']
      );
    };
  }

  connect(): void {

    if (!this.client.active) {
      this.client.activate();
    }
  }

  sendMessage(message: ChatMessage): void {

    this.client.publish({
      destination: '/app/chat',
      body: JSON.stringify(message)
    });
  }

  getMessages(): Observable<ChatMessage> {

    return this.messageSubject.asObservable();
  }

  disconnect(): void {

    this.client.deactivate();
  }
}