package com.yourcar.chat.controller;

import com.yourcar.chat.entity.CustomerMessage;
import com.yourcar.chat.entity.CustomerRequest;
import com.yourcar.chat.service.ChatService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/chat")
@CrossOrigin(origins = "http://localhost:4200")
public class ChatRestController {

    private final ChatService chatService;

    public ChatRestController(ChatService chatService) {
        this.chatService = chatService;
    }

    @PostMapping("/conversations")
    public CustomerRequest createConversation(
            @RequestParam Long userId,
            @RequestParam String subject) {

        return chatService.createConversation(
                userId,
                subject);
    }

    @GetMapping("/conversations/{requestId}/messages")
    public List<CustomerMessage> getMessages(
            @PathVariable Long requestId) {

        return chatService.getMessages(requestId);
    }
}