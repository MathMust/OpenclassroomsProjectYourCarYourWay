package com.yourcar.chat.controller;

import com.yourcar.chat.dto.ChatMessageDto;
import com.yourcar.chat.entity.CustomerMessage;
import com.yourcar.chat.service.ChatService;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.SendTo;
import org.springframework.stereotype.Controller;

@Controller
public class ChatController {

    private final ChatService chatService;

    public ChatController(ChatService chatService) {
        this.chatService = chatService;
    }

    @MessageMapping("/chat")
    @SendTo("/topic/messages")
    public ChatMessageDto sendMessage(ChatMessageDto message) {

        CustomerMessage savedMessage =
                chatService.saveMessage(message);

        ChatMessageDto response = new ChatMessageDto();

        response.setRequestId(
                savedMessage.getRequest().getId());

        response.setUserId(
                savedMessage.getRequest().getUserId());

        response.setSenderType(
                savedMessage.getSenderType());

        response.setMessage(
                savedMessage.getMessage());

        return response;
    }
}