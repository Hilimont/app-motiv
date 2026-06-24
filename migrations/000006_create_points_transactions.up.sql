CREATE TABLE points_transactions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_uuid UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    task_uuid UUID REFERENCES tasks(id) ON DELETE CASCADE,
    purchase_uuid UUID REFERENCES purchases(id) ON DELETE SET NULL,
    sender_user_uuid UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    amount INTEGER NOT NULL DEFAULT 0,
    type TEXT NOT NULL,
    expires_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_points_transactions_user_uuid ON points_transactions (user_uuid);
