# OMEGA evidence-and-reasoning workflow V9 (experimental)

V9 strengthens the same HTML app's *auditable reasoning procedure*, not its small neural weights or any hidden “thoughts.” If the user explicitly checks the external research box, the system labels the request type, extracts focused terms, queries Wikipedia and OpenAlex in parallel, retrieves page abstracts/extracts (OpenAlex is restricted to records that report abstracts), ranks by term overlap, removes low-evidence/no-text results, and returns attributable matching sentences with URLs, retained/rejected counts, API errors and license limits. Cross-source claims are carefully limited to shared search words—not scientific agreement. The app exposes its plan and evidence, not chain-of-thought. API requests do not run until user opt-in.

This improves tool orchestration and evidence reporting; it does not turn the byte MLP into an instruction-following model. The neural component remains a short-context next-byte MLP, not a general LLM. Local retrieval is still lexical. The interface must not be sold or described as ChatGPT.

Corpus: 31,100 PORBLJ Bible verses, 880 synthetic stories, 64 phrases. Original experiment ZIPs and legacy model pages remain in the package. No model weights downloaded or trained for this version.

Static JS syntax and embedded-data decode passed. Live API endpoint probes confirmed the Wikipedia and OpenAlex schema/abstract path from the build client; a deterministic mock-API integration test verified scoring, quotes and synthesis structure. Browser CORS, real in-app fetch, UI, IndexedDB, model training and HTML export remain unverified. This is not a factual accuracy/scientific benchmark.
