CREATE TABLE property (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    address TEXT NOT NULL,
    postcode TEXT NOT NULL,
    tenure TEXT CHECK (tenure IN ('freehold', 'leasehold')),
    auction_house TEXT,
    lot_number TEXT,
    auction_date DATE,
    guide_price INTEGER CHECK (guide_price >= 0),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE document (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    property_id UUID REFERENCES property(id) ON DELETE SET NULL,
    filename TEXT NOT NULL,
    doc_type TEXT NOT NULL CHECK (doc_type IN ('legal_pack', 'regulation', 'planning_policy', 'quote','other')),
    file_path TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'queued' CHECK (status IN ('queued', 'processing', 'indexed', 'failed')),
    pages INTEGER,
    chunk_count INTEGER,
    error TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX document_property_idx ON document (property_id);