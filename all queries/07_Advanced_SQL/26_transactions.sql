USE company_training;

CREATE TABLE IF NOT EXISTS account_demo (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100) NOT NULL,
    balance DECIMAL(12,2) NOT NULL
);

INSERT INTO account_demo (account_id, account_holder, balance)
VALUES (1, 'Asha', 10000.00), (2, 'Bala', 8000.00)
ON DUPLICATE KEY UPDATE account_holder = VALUES(account_holder);

START TRANSACTION;

UPDATE account_demo SET balance = balance - 1000 WHERE account_id = 1;
UPDATE account_demo SET balance = balance + 1000 WHERE account_id = 2;

COMMIT;

SELECT * FROM account_demo;

START TRANSACTION;
UPDATE account_demo SET balance = balance - 500 WHERE account_id = 1;
SAVEPOINT after_debit;
UPDATE account_demo SET balance = balance + 500 WHERE account_id = 2;
ROLLBACK TO SAVEPOINT after_debit;
ROLLBACK;

SELECT * FROM account_demo;
