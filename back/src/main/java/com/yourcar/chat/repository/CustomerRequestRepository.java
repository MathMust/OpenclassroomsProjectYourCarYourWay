package com.yourcar.chat.repository;

import com.yourcar.chat.entity.CustomerRequest;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CustomerRequestRepository
        extends JpaRepository<CustomerRequest, Long> {
}