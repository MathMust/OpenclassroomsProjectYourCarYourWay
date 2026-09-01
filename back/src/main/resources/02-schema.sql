CREATE TABLE users (
id BIGINT AUTO_INCREMENT PRIMARY KEY,
email VARCHAR(255) NOT NULL UNIQUE,
password_hash VARCHAR(255) NOT NULL,
first_name VARCHAR(100) NOT NULL,
last_name VARCHAR(100) NOT NULL,
date_of_birth DATE,
phone VARCHAR(30),
address_line1 VARCHAR(255),
address_line2 VARCHAR(255),
postal_code VARCHAR(20),
city VARCHAR(100),
country VARCHAR(100),
created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE agencies (
id BIGINT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(255) NOT NULL,
address_line1 VARCHAR(255) NOT NULL,
address_line2 VARCHAR(255),
postal_code VARCHAR(20) NOT NULL,
city VARCHAR(100) NOT NULL,
country VARCHAR(100) NOT NULL,
timezone VARCHAR(100) NOT NULL,
phone VARCHAR(30),
email VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE vehicle_categories (
id BIGINT AUTO_INCREMENT PRIMARY KEY,
acriss_code VARCHAR(10) NOT NULL UNIQUE,
name VARCHAR(100) NOT NULL,
description TEXT,
passenger_capacity INT NOT NULL,
luggage_capacity INT NOT NULL,
transmission VARCHAR(50),
fuel_type VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE vehicles (
id BIGINT AUTO_INCREMENT PRIMARY KEY,
registration_number VARCHAR(50) NOT NULL UNIQUE,
status VARCHAR(50) NOT NULL,
category_id BIGINT NOT NULL,
current_agency_id BIGINT,
CONSTRAINT fk_vehicle_category
    FOREIGN KEY (category_id)
    REFERENCES vehicle_categories(id),
CONSTRAINT fk_vehicle_agency
    FOREIGN KEY (current_agency_id)
    REFERENCES agencies(id)
) ENGINE=InnoDB;

CREATE TABLE reservations (
id BIGINT AUTO_INCREMENT PRIMARY KEY,
reservation_number VARCHAR(50) NOT NULL UNIQUE,
user_id BIGINT NOT NULL,
agency_id BIGINT NOT NULL,
vehicle_category_id BIGINT NOT NULL,
start_date_time DATETIME NOT NULL,
end_date_time DATETIME NOT NULL,
status VARCHAR(50) NOT NULL,
total_amount DECIMAL(10,2) NOT NULL,
currency CHAR(3) NOT NULL,
created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,
CONSTRAINT fk_reservation_user
    FOREIGN KEY (user_id)
    REFERENCES users(id),
CONSTRAINT fk_reservation_agency
    FOREIGN KEY (agency_id)
    REFERENCES agencies(id),
CONSTRAINT fk_reservation_category
    FOREIGN KEY (vehicle_category_id)
    REFERENCES vehicle_categories(id),
CONSTRAINT chk_reservation_dates
    CHECK (end_date_time > start_date_time)
) ENGINE=InnoDB;

CREATE TABLE options (
id BIGINT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(255) NOT NULL,
description TEXT,
price DECIMAL(10,2) NOT NULL,
currency CHAR(3) NOT NULL,
active BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE reservation_options (
reservation_id BIGINT NOT NULL,
option_id BIGINT NOT NULL,
quantity INT NOT NULL DEFAULT 1,
unit_price DECIMAL(10,2) NOT NULL,
total_price DECIMAL(10,2) NOT NULL,
PRIMARY KEY (reservation_id, option_id),
CONSTRAINT fk_reservation_option_reservation
    FOREIGN KEY (reservation_id)
    REFERENCES reservations(id)
    ON DELETE CASCADE,
CONSTRAINT fk_reservation_option_option
    FOREIGN KEY (option_id)
    REFERENCES options(id)
) ENGINE=InnoDB;

CREATE TABLE payments (
id BIGINT AUTO_INCREMENT PRIMARY KEY,
reservation_id BIGINT NOT NULL,
provider VARCHAR(100) NOT NULL,
provider_payment_id VARCHAR(255),
amount DECIMAL(10,2) NOT NULL,
currency CHAR(3) NOT NULL,
status VARCHAR(50) NOT NULL,
payment_date DATETIME,
refund_amount DECIMAL(10,2) DEFAULT 0.00,
created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
CONSTRAINT fk_payment_reservation
    FOREIGN KEY (reservation_id)
    REFERENCES reservations(id)
) ENGINE=InnoDB;

CREATE TABLE customer_requests (
id BIGINT AUTO_INCREMENT PRIMARY KEY,
user_id BIGINT NOT NULL,
reservation_id BIGINT NULL,
subject VARCHAR(255) NOT NULL,
status VARCHAR(50) NOT NULL,
channel VARCHAR(50) NOT NULL,
created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,
CONSTRAINT fk_customer_request_user
    FOREIGN KEY (user_id)
    REFERENCES users(id),
CONSTRAINT fk_customer_request_reservation
    FOREIGN KEY (reservation_id)
    REFERENCES reservations(id)
) ENGINE=InnoDB;

CREATE TABLE customer_messages (
id BIGINT AUTO_INCREMENT PRIMARY KEY,
request_id BIGINT NOT NULL,
sender_type VARCHAR(50) NOT NULL,
message TEXT NOT NULL,
created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
CONSTRAINT fk_customer_message_request
    FOREIGN KEY (request_id)
    REFERENCES customer_requests(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE notifications (
id BIGINT AUTO_INCREMENT PRIMARY KEY,
user_id BIGINT NOT NULL,
type VARCHAR(100) NOT NULL,
title VARCHAR(255) NOT NULL,
content TEXT NOT NULL,
channel VARCHAR(50) NOT NULL,
status VARCHAR(50) NOT NULL,
created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
read_at DATETIME NULL,
CONSTRAINT fk_notification_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;
