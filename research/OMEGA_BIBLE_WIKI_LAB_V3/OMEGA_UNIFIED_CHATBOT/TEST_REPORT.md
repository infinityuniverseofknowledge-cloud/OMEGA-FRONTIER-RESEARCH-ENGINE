# Verification report — OMEGA conversational core V3

- Added an embedded Portuguese conversation layer for common greetings, thanks, farewells, identity/capabilities and apology/repair turns. These are answered directly without lexical search; the web opt-in is suppressed for smalltalk.
- No-evidence responses now plainly state the local sources did not support an answer, avoiding synthetic filler.
- Substantive queries still use the procedural local evidence pipeline; optional Wikipedia/OpenAlex remains explicit opt-in.
- This embedded layer is a transparent rule-based conversational component, not a home-trained LLM. Universal topic recognition cannot be claimed. Existing tiny models remain isolated experimental continuers.
- Arithmetic uses JS Number, not exact rational math.
- Seven original ZIPs and the three model pages retained. No model download, training or weight fusion.
- JS syntax parse and embedded-data decompression checked. Browser E2E is not run; live UI and external APIs are not certified.
- Published only to experimental branch; main untouched.
