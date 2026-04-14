-- Bảng khách hàng
CREATE TABLE USERS (
    user_id   INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL
);

-- Bảng ví điện tử
CREATE TABLE WALLETS (
    wallet_id INT PRIMARY KEY,
    user_id   INT NOT NULL UNIQUE,
    balance   DECIMAL(18,2) NOT NULL DEFAULT 0.00 CHECK (balance >= 0),
    FOREIGN KEY (user_id) REFERENCES USERS(user_id)
);

-- Bảng giao dịch
CREATE TABLE TRANSACTIONS (
    txn_id     INT PRIMARY KEY,
    wallet_id  INT NOT NULL,
    txn_type   VARCHAR(20) NOT NULL,
    amount     DECIMAL(18,2) NOT NULL CHECK (amount > 0),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status     VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    FOREIGN KEY (wallet_id) REFERENCES WALLETS(wallet_id)
);