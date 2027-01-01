# OMEGA Local Unified Chat — one interface

## Open and run
Open `index.html` in a recent desktop/mobile browser. All corpus records and three existing model experiments are inside this ZIP. The chat first handles common greetings, thanks, farewells, identity/help and apologies conversationally. For other messages, it uses one procedural pipeline per message: lexical evidence retrieval across Bible/stories/phrases, weighted related-word associations drawn from matching results, transparent synthesis, calculator when the input is an arithmetic expression, and a procedural story when requested. The optional checkbox explicitly opts the current prompt into Wikipedia/OpenAlex queries; otherwise no network calls are made. The separate API panel also remains available. No network request is triggered by page load.

If the browser blocks `DecompressionStream` for a file URL, use a local static file viewer/server that serves the same directory; that is not a model download. Browser/API behavior can also depend on CORS/network.

## Included prior versions
`original-experiments/` contains byte-for-byte copies of the available relevant chatbot research ZIPs in the workspace: Bible/Wikipedia/OpenAlex Lab v3; Microstory Research v2; Story SQL Lab; Fusion Lab; NEXO Native v1/v2; original Microstory Lab HTML/model archive. `models/` contains local wrappers with the model payloads already embedded in those project files. Nothing was downloaded and no model weights were combined or retrained.

## Unified functions
- 31,100 licensed PORBLJ verses / 66 books, with book/chapter/verse citation.
- 880 synthetic story examples and 64 short phrases from prior experiments, searchable with an in-memory inverted lexical index and IDF-style score. This is SQL/FTS-inspired, not SQLite executing in the browser.
- Related terms are weighted by corpus rarity and passage match; stochastic selection samples only from the retrieved related set. Bible excerpts remain literal and cited; a synthesis is labeled and is not a new verse or theological interpretation.
- Safe-surface arithmetic parser with a strict operator/number whitelist; not `eval`. It uses JavaScript `Number`, so decimal results are not exact rational arithmetic.
- Procedural 8-beat story builder.
- Explicit user-triggered Wikipedia PT / OpenAlex search with result links and separate source/license notices.
- Optional local NEXO v1, NEXO v2, TinyStories continuation. These are tiny next-token continuation models, not instruction-following chatbots. Prior tests found incoherence, so outputs are explicitly labeled experimental and should not be used for facts.
- Short-lived chat context is in page memory only; clear the session to erase it.

## Limits and rights
Bíblia Livre / PORBLJ Textus Receptus is attributed to Diego Santos, Mario Sérgio and Marco Teles, CC BY 3.0 Brasil. Preserve attribution/license when reusing its text. Wikipedia pages carry page-specific terms; attribution/ShareAlike may apply. OpenAlex CC0 covers metadata, not full texts. NEXO literary source rights were assessed for Project Gutenberg US; that is not an automatic Brazil public-domain determination. Do not redistribute all corpus/model contents commercially without a separate rights review.

This is a functional browser prototype with distinct rule-based tools. It is not a complete LLM and does not merge the incompatible neural weights. No E2E browser test was possible in the previous capped browser session; APIs and model iframe flows therefore require a real-browser smoke test before treating them as certified.
