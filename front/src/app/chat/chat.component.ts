import {
  Component,
  OnDestroy,
  OnInit
} from '@angular/core';

import {
  Subscription
} from 'rxjs';

import {
  ChatMessage,
  WebsocketService
} from '../services/websocket.service';

import {
  ChatService
} from '../services/chat.service';

@Component({
  selector: 'app-chat',
  templateUrl: './chat.component.html',
  styleUrls: ['./chat.component.css']
})
export class ChatComponent
  implements OnInit, OnDestroy {

  requestId = 1;
  userId = 1;

  senderType: 'CUSTOMER' | 'AGENT' = 'CUSTOMER';

  messageText = '';

  messages: ChatMessage[] = [];

  private subscription?: Subscription;

  constructor(
    private websocketService: WebsocketService,
    private chatService: ChatService
  ) { }

  ngOnInit(): void {

    this.loadHistory();

    this.websocketService.connect();

    this.subscription =
      this.websocketService
        .getMessages()
        .subscribe(message => {

          if (message.requestId === this.requestId) {
            this.messages.push(message);
          }
        });
  }

  loadHistory(): void {

    this.chatService
      .getMessages(this.requestId)
      .subscribe(messages => {

        this.messages = messages;
      });
  }

  sendMessage(): void {

    if (!this.messageText.trim()) {
      return;
    }

    const message: ChatMessage = {

      requestId: this.requestId,

      userId: this.userId,

      senderType: this.senderType,

      message: this.messageText
    };

    this.websocketService.sendMessage(message);

    this.messageText = '';
  }

  ngOnDestroy(): void {

    this.subscription?.unsubscribe();

    this.websocketService.disconnect();
  }
}