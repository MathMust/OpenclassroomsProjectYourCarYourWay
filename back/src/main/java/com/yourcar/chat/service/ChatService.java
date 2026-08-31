package com.yourcar.chat.service;

import com.yourcar.chat.dto.ChatMessageDto;
import com.yourcar.chat.entity.CustomerMessage;
import com.yourcar.chat.entity.CustomerRequest;
import com.yourcar.chat.repository.CustomerMessageRepository;
import com.yourcar.chat.repository.CustomerRequestRepository;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class ChatService {

    private final CustomerRequestRepository requestRepository;
    private final CustomerMessageRepository messageRepository;

    public ChatService(
            CustomerRequestRepository requestRepository,
            CustomerMessageRepository messageRepository) {

        this.requestRepository = requestRepository;
        this.messageRepository = messageRepository;
    }

    public CustomerMessage saveMessage(ChatMessageDto dto) {

        CustomerRequest request =
                requestRepository.findById(dto.getRequestId())
                        .orElseThrow(() ->
                                new IllegalArgumentException(
                                        "Conversation introuvable"));

        CustomerMessage message = new CustomerMessage();

        message.setRequest(request);
        message.setSenderType(dto.getSenderType());
        message.setMessage(dto.getMessage());
        message.setCreatedAt(LocalDateTime.now());

        request.setUpdatedAt(LocalDateTime.now());

        requestRepository.save(request);

        return messageRepository.save(message);
    }

    public List<CustomerMessage> getMessages(Long requestId) {

        return messageRepository
                .findByRequestIdOrderByCreatedAtAsc(requestId);
    }

    public CustomerRequest createConversation(
            Long userId,
            String subject) {

        CustomerRequest request = new CustomerRequest();

        request.setUserId(userId);
        request.setSubject(subject);
        request.setStatus("OPEN");
        request.setChannel("CHAT");

        LocalDateTime now = LocalDateTime.now();

        request.setCreatedAt(now);
        request.setUpdatedAt(now);

        return requestRepository.save(request);
    }
}