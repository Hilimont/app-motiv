CREATE TABLE purchases (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_uuid UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    shop_item_uuid UUID NOT NULL REFERENCES shop_items(id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_purchases_user_uuid ON purchases (user_uuid);
CREATE INDEX idx_purchases_shop_item_uuid ON purchases (shop_item_uuid);
