CREATE DATABASE IF NOT EXISTS bookmyevent;
USE bookmyevent;

CREATE TABLE categories (
                            category_id   INT PRIMARY KEY AUTO_INCREMENT,
                            category_name VARCHAR(60) NOT NULL,

                            INDEX category_name (category_name)
);

CREATE TABLE users (
                       user_id    INT PRIMARY KEY AUTO_INCREMENT,
                       full_name  VARCHAR(100) NOT NULL,
                       email      VARCHAR(120) NOT NULL,
                       phone      VARCHAR(20),
                       password   VARCHAR(255) NOT NULL,
                       role       VARCHAR(10)  NOT NULL DEFAULT 'USER',
                       status     VARCHAR(10)  NOT NULL DEFAULT 'ACTIVE',
                       created_at TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,

                       UNIQUE INDEX email (email),
                       INDEX phone (phone)
);

CREATE TABLE events (
                        event_id        INT PRIMARY KEY AUTO_INCREMENT,
                        title           VARCHAR(150) NOT NULL,
                        description     TEXT,
                        location        VARCHAR(150),
                        event_date      DATE         NOT NULL,
                        event_time      TIME         NOT NULL,
                        ticket_price    DECIMAL(10,2) NOT NULL DEFAULT 0.00,
                        total_seats     INT          NOT NULL,
                        available_seats INT          NOT NULL,
                        category_id     INT,
                        image_path      VARCHAR(255),
                        status          VARCHAR(10)  NOT NULL DEFAULT 'ACTIVE',
                        created_at      TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,

                        INDEX idx_events_status_date (status, event_date),
                        INDEX idx_events_category (category_id),

                        CONSTRAINT fk_events_category
                            FOREIGN KEY (category_id) REFERENCES categories (category_id)
                                ON UPDATE CASCADE ON DELETE SET NULL
);

CREATE TABLE bookings (
                          booking_id       INT PRIMARY KEY AUTO_INCREMENT,
                          user_id          INT           NOT NULL,
                          event_id         INT           NOT NULL,
                          number_of_tickets INT          NOT NULL DEFAULT 1,
                          total_amount     DECIMAL(10,2) NOT NULL,
                          status           VARCHAR(10)   NOT NULL DEFAULT 'CONFIRMED',
                          booking_date     TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,

                          INDEX idx_bookings_user_date (user_id, booking_date),
                          INDEX idx_bookings_event (event_id),

                          CONSTRAINT fk_bookings_user
                              FOREIGN KEY (user_id) REFERENCES users (user_id)
                                  ON UPDATE CASCADE ON DELETE CASCADE,

                          CONSTRAINT fk_bookings_event
                              FOREIGN KEY (event_id) REFERENCES events (event_id)
                                  ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE payments (
                          payment_id     INT PRIMARY KEY AUTO_INCREMENT,
                          booking_id     INT           NOT NULL,
                          user_id        INT           NOT NULL,
                          amount         DECIMAL(10,2) NOT NULL,
                          payment_method VARCHAR(20)   NOT NULL,
                          status         VARCHAR(10)   NOT NULL DEFAULT 'COMPLETED',
                          payment_date   TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,

                          INDEX booking_id (booking_id),
                          INDEX idx_payments_user (user_id),

                          CONSTRAINT fk_payments_booking
                              FOREIGN KEY (booking_id) REFERENCES bookings (booking_id)
                                  ON UPDATE CASCADE ON DELETE CASCADE,

                          CONSTRAINT fk_payments_user
                              FOREIGN KEY (user_id) REFERENCES users (user_id)
                                  ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE wishlist (
                          wishlist_id INT PRIMARY KEY AUTO_INCREMENT,
                          user_id     INT       NOT NULL,
                          event_id    INT       NOT NULL,
                          added_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

                          UNIQUE INDEX uq_wishlist_user_event (user_id, event_id),
                          INDEX idx_wishlist_user (user_id),
                          INDEX fk_wishlist_event (event_id),

                          CONSTRAINT fk_wishlist_user
                              FOREIGN KEY (user_id) REFERENCES users (user_id)
                                  ON UPDATE CASCADE ON DELETE CASCADE,

                          CONSTRAINT fk_wishlist_event
                              FOREIGN KEY (event_id) REFERENCES events (event_id)
                                  ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE contact_messages (
                                  message_id INT PRIMARY KEY AUTO_INCREMENT,
                                  name       VARCHAR(100) NOT NULL,
                                  email      VARCHAR(120) NOT NULL,
                                  subject    VARCHAR(150) NOT NULL,
                                  message    TEXT         NOT NULL,
                                  status     VARCHAR(20)  NOT NULL DEFAULT 'UNREAD',
                                  created_at TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);