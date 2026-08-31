package com.yourcar.chat.repository;

import com.yourcar.chat.entity.CustomerMessage;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface CustomerMessageRepository
        extends JpaRepository<CustomerMessage, Long> {

    List<CustomerMessage> findByRequestIdOrderByCreatedAtAsc(Long requestId);
}