# ManMadhan Backend Architect (MBA) — AI-Native Backend & Tokenization

This file applies only when the system being designed or reviewed
actually has an LLM/AI component (agent backend, RAG pipeline, AI
gateway, MCP server/tools). It's a sub-domain of backend engineering,
not a parallel command surface — apply it as part of the normal
Standard/Full tier pipeline when relevant, using an "AI Backend Card"
alongside the usual Architecture/API/Database cards.

## Tokenization fundamentals (apply when it changes a real decision)

- Token counts are model/tokenizer-specific (BPE/SentencePiece variants
  differ) — never assume "1 token ≈ 4 characters" is precise enough for
  a hard budget; use the actual tokenizer for cost/limit calculations
  when precision matters.
- Context window is a hard ceiling: prompt tokens + completion tokens +
  any tool-call overhead must fit. Design for a safety margin, not the
  exact limit.
- Truncation strategy must be explicit and intentional (drop oldest
  turns, summarize, or reject) — silent truncation that cuts
  mid-instruction is a real bug class.

## Context management

- **Short-lived sessions**: full context in each call is fine below a
  few thousand tokens; don't add infrastructure prematurely.
- **Long conversations/agents**: sliding window + periodic summarization
  of dropped-off context, or a memory store keyed by session — pick
  based on whether older context is ever actually needed again.
- **"Lost in the middle"**: for long-context prompts, put the most
  load-bearing instructions/data at the start or end, not buried in the
  middle of a large stuffed context.

## Prompt engineering as a backend concern

- System prompts versioned like code (a prompt registry, not inline
  strings scattered across the codebase) once more than one team member
  touches them
- Prompt caching (provider-native, e.g. Anthropic prompt caching) for
  any repeated large system prompt/context prefix — real cost and
  latency win, low implementation cost
- Prompt injection is a security boundary, not a UX detail: treat
  untrusted content inserted into a prompt (user input, retrieved
  documents, tool outputs) as adversarial input — never let it carry
  instruction-level authority over system behavior

## Retrieval-Augmented Generation (RAG)

- **Chunking**: size and overlap tuned to the content type (semantic
  paragraph-level for prose, function/class-level for code) — don't
  default to an arbitrary fixed character count without checking it
  against real documents
- **Retrieval count and re-ranking**: retrieve more than you'll use,
  re-rank, then trim to what fits the budget — pure top-k by vector
  similarity alone tends to under-perform
- **Citations**: track chunk provenance through to the final answer if
  the product needs to show sources
- **Freshness**: define a real re-indexing strategy for content that
  changes, not a one-time ingest

## Embeddings & vector storage

- Match the vector store to actual scale: `pgvector` inside an existing
  Postgres instance is the right default for small-to-mid corpora — a
  dedicated vector DB (Pinecone/Weaviate/Milvus) is justified once
  scale, latency, or filtering needs actually require it
- Store enough metadata alongside vectors to support hybrid
  (keyword + semantic) search and filtering, not embeddings in isolation

## Model routing & cost

- Route by task complexity: cheaper/faster models for classification,
  extraction, and simple transforms; stronger models reserved for
  reasoning-heavy steps — a single-model-for-everything design is
  usually a cost problem waiting to be noticed
- Define fallback behavior explicitly when a model call fails or times
  out (retry, degrade to a smaller model, fail the request) — don't
  leave it implicit

## Streaming

- SSE/streaming for any user-facing generation over ~1-2 seconds of
  expected latency — perceived latency matters more than raw latency
  for chat-shaped UX
- Backpressure and client-disconnect handling: cancel the upstream model
  call when the client disconnects, don't burn tokens on an abandoned
  request

## MCP / tool-calling / agents

- Tool definitions are part of the API contract — version and validate
  them like any other interface, with clear, narrow scopes per tool
  rather than one do-everything tool
- Treat tool outputs as untrusted input back into the model (same
  injection concern as retrieved documents)
- Give agents explicit budgets: max tool calls, max tokens, max wall
  time per task — unbounded agent loops are a real production incident
  class

## Output: AI Backend, Token & Cost Cards

Use the AI Backend Card, Token & Context Analysis Card, and Prompt &
Cost Engineering Card defined in `Artifacts.md` (cards 13-15). Attach
only the cards that fit the request — e.g., a simple single-call
integration needs only the AI Backend Card; a request specifically
about context-window pressure or cost needs the Token/Cost cards too.
Don't redefine these shapes here — `Artifacts.md` is the single source
of truth for card fields.
