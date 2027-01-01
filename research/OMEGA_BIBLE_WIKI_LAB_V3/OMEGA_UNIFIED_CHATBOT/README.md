# OMEGA local conversational core + ByteLM V8 (experimental)

This version improves the *deterministic conversation layer around the neural model* rather than claiming a breakthrough in its weights. In the same single-file app it adds:

- explicit intent separation for simple math, fictional writing, Bible lookup, web research and local retrieval; short procedural fiction is labeled as fiction and carries the user's requested theme;
- lexical retrieval that requires query-term coverage, penalizes partial matches, defaults to story/phrase corpora, and only consults Bible passages on an explicit Bible/verse request; matched excerpts are identified as textual matches rather than inferred answers;
- no-evidence labeling for unsupported factual questions, greetings/context follow-ups, and restoration of the last eight chat turns/topic after refresh from the browser's own sessionStorage;
- visible Top-K control for byte generation; without trained weights it cannot generate, and the byte MLP is still a short-context continuation model, not an instruction-following chatbot.

The trainer remains a compact UTF-8 next-byte MLP: 256 byte values + 4 controls, context 8/16/32, embeddings 16/24/32, hidden units 32/64/96. Manual local training includes document-level holdout, a best observed validation checkpoint, stop-with-prior-weights, IndexedDB and standalone HTML export. Training is opt-in; user turns enter only if the checkbox is selected. No model was downloaded or trained in the released file.

The corpus remains 31,100 Bible verses, 880 synthetic stories and 64 phrases. Original project ZIPs and local older model pages are retained. External Wikipedia/OpenAlex calls stay explicit opt-in.

Tests: script syntax, corpora decoding, and nine synthetic internal checks (variable context and document holdout, real weight updates, UTF-8, weight serialization, greeting, math, labeled fiction, abstention without source, short follow-up context). These tests establish selected code paths, not broad conversation skill. Browser E2E, actual-corpus neural training, IndexedDB and self-contained exported HTML have not been verified. The model is nowhere near a general competent ChatGPT.
