-- Donnée utilisée pour le POC
INSERT INTO customer_requests
(
    user_id,
    subject,
    status,
    channel,
    created_at,
    updated_at
)
SELECT
    1,
    'Question concernant ma réservation',
    'OPEN',
    'CHAT',
    NOW(),
    NOW()
WHERE NOT EXISTS (
    SELECT 1
    FROM customer_requests
    WHERE id = 1
);