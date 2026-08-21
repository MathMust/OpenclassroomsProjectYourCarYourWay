import {
  Component,
  OnDestroy,
  OnInit
} from '@angular/core';

import {
  ChatMessage,
  WebsocketService
} from '../services/websocket.service';

@Component({
  selector: 'app-chat',
  templateUrl: './chat.component.html',
  styleUrls: ['./chat.component.css']
})
export class ChatComponent
  implements OnInit, OnDestroy {

  username = '';
  messageContent = '';
  messages: ChatMessage[] = [];
  connected = false;

  constructor(
    private websocketService: WebsocketService
  ) {
  }

  ngOnInit(): void {
    this.websocketService.connect(
      (message: ChatMessage) => {
        this.messages.push(message);
      },
      () => {
        this.connected = true;
      }
    );
  }

  sendMessage(): void {
    if (!this.username.trim()) {
      return;
    }
    if (!this.messageContent.trim()) {
      return;
    }

    const message: ChatMessage = {
      sender: this.username.trim(),
      content: this.messageContent.trim(),
      timestamp: new Date().toISOString()
    };
    this.websocketService.sendMessage(message);
    this.messageContent = '';
  }

  ngOnDestroy(): void {
    this.websocketService.disconnect();
  }
}