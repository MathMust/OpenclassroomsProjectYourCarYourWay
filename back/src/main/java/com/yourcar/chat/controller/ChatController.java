package com.yourcar.chat.controller;

import com.yourcar.chat.model.ChatMessage;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.SendTo;
import org.springframework.stereotype.Controller;

import java.time.Instant;

@Controller
public class ChatController {

    @MessageMapping("/chat")
    @SendTo("/topic/messages")
    public ChatMessage sendMessage(ChatMessage message) {

        if (message.getTimestamp() == null ||
                message.getTimestamp().isBlank()) {
            message.setTimestamp(Instant.now().toString());
        }

        return message;
    }
}