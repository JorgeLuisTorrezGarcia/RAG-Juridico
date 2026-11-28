-- Especificación de diseño aprobada; no es una migración ejecutada.
-- VECTOR(1024) corresponde al modelo BGE-M3 seleccionado; verificar salida local antes de migrar.
CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE documents (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source_key TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    type TEXT NOT NULL,
    official_url TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE articles (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    document_id BIGINT NOT NULL REFERENCES documents(id) ON DELETE RESTRICT,
    number TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_articles_document_number UNIQUE (document_id, number)
);

CREATE TABLE article_versions (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    article_id BIGINT NOT NULL REFERENCES articles(id) ON DELETE RESTRICT,
    version INTEGER NOT NULL CHECK (version > 0),
    title TEXT,
    content TEXT NOT NULL,
    source_url TEXT NOT NULL,
    content_hash TEXT NOT NULL CHECK (content_hash ~ '^[0-9a-f]{64}$'),
    embedding VECTOR(1024) NOT NULL,
    embedding_model TEXT NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT FALSE,
    search_vector TSVECTOR GENERATED ALWAYS AS (
        to_tsvector('spanish', COALESCE(title, '') || ' ' || content)
    ) STORED,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_article_versions UNIQUE (article_id, version)
);

CREATE UNIQUE INDEX uq_article_active_version
ON article_versions (article_id) WHERE is_active = TRUE;

CREATE TABLE queries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    question TEXT NOT NULL CHECK (length(trim(question)) > 0),
    answer TEXT,
    generation_model TEXT,
    prompt_version TEXT,
    status TEXT NOT NULL CHECK (status IN ('COMPLETED', 'FAILED')),
    embedding_ms INTEGER CHECK (embedding_ms >= 0),
    generation_ms INTEGER CHECK (generation_ms >= 0),
    total_ms INTEGER NOT NULL CHECK (total_ms >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT ck_completed_query CHECK (status <> 'COMPLETED' OR answer IS NOT NULL)
);

CREATE TABLE retrieval_runs (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    query_id UUID NOT NULL REFERENCES queries(id) ON DELETE CASCADE,
    strategy TEXT NOT NULL CHECK (strategy IN ('SEMANTIC', 'HYBRID')),
    embedding_model TEXT NOT NULL,
    top_k INTEGER NOT NULL DEFAULT 10 CHECK (top_k > 0),
    duration_ms INTEGER NOT NULL CHECK (duration_ms >= 0),
    configuration JSONB NOT NULL CHECK (jsonb_typeof(configuration) = 'object'),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_query_strategy UNIQUE (query_id, strategy)
);

CREATE TABLE retrieval_results (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    retrieval_run_id BIGINT NOT NULL REFERENCES retrieval_runs(id) ON DELETE CASCADE,
    article_version_id BIGINT NOT NULL REFERENCES article_versions(id) ON DELETE RESTRICT,
    rank INTEGER NOT NULL CHECK (rank > 0),
    semantic_score DOUBLE PRECISION,
    lexical_score DOUBLE PRECISION,
    final_score DOUBLE PRECISION NOT NULL,
    used_as_context BOOLEAN NOT NULL DEFAULT FALSE,
    displayed_at TIMESTAMPTZ,
    CONSTRAINT uq_retrieval_rank UNIQUE (retrieval_run_id, rank),
    CONSTRAINT uq_retrieval_article UNIQUE (retrieval_run_id, article_version_id)
);

CREATE TABLE answer_feedback (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    query_id UUID NOT NULL UNIQUE REFERENCES queries(id) ON DELETE CASCADE,
    is_useful BOOLEAN NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE article_feedback (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    retrieval_result_id BIGINT NOT NULL UNIQUE REFERENCES retrieval_results(id) ON DELETE CASCADE,
    is_relevant BOOLEAN NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX ix_queries_created_at ON queries (created_at);
CREATE INDEX ix_retrieval_results_article_version ON retrieval_results (article_version_id);
CREATE INDEX ix_article_versions_search ON article_versions USING GIN (search_vector) WHERE is_active = TRUE;
