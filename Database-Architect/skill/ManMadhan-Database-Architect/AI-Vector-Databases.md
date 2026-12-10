---
name: ai-vector-databases
version: 1.0
---

# AI-Native & Vector Database Design

Apply this file only when the system has a genuine vector-search/RAG
component — don't reach for a vector database when the actual need is
regular full-text search (Elasticsearch/OpenSearch/Meilisearch or the
relational engine's native full-text search fit better and cheaper).

## Choosing a Vector Store

- **pgvector** — default recommendation when the system is already
  Postgres-based: keeps vectors alongside relational data, one engine
  to operate, transactional consistency with the rest of the schema.
  Right choice unless scale (tens of millions+ vectors, very high QPS)
  genuinely exceeds what it handles well.
- **Pinecone / Weaviate / Milvus / Qdrant** — purpose-built,
  managed-or-self-hosted vector engines; justified when vector search
  is the primary workload at real scale, or when the team wants a
  managed service over operating pgvector at scale.
- **ChromaDB** — fits prototyping and small-scale local RAG, not
  typically a production recommendation at scale without stating why.

## Embeddings & Chunking

- Chunk size and overlap should be decided from the actual content
  and retrieval granularity needed (a full document vs. a paragraph
  vs. a sentence) — don't default to an arbitrary fixed size without
  reasoning about it.
- Store the embedding model/version alongside the vector — re-
  embedding after a model change requires knowing which rows used
  which model.

## Hybrid & Semantic Search

Combine vector similarity with metadata filtering (tenant, date,
category) pushed down at the query level, not filtered post-retrieval
in application code — post-filtering after a top-k vector query
silently shrinks your actual result set. For best-of-both-worlds
retrieval, combine vector similarity with keyword/full-text scoring
(hybrid search) when recall on exact terms (names, IDs, codes) matters,
since pure embedding similarity often under-ranks exact matches.

## Indexing for Vector Search

Name the index type and its trade-off: HNSW (higher recall, higher
memory/build cost, good default for most production RAG) vs. IVFFlat
(cheaper to build, needs a trained list count, lower recall at the
same speed) — state which fits the stated scale and recall
requirement rather than defaulting silently.

## RAG-Specific Data Modeling

Model the document → chunk → embedding relationship explicitly as a
real schema (source document metadata, chunk text, chunk embedding,
chunk position/order) so retrieval results can be traced back to
source and re-chunked/re-embedded without losing provenance.
