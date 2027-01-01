# OMEGA Local Conversational Core V4

## What it is
A self-contained browser prototype for conversational interaction over the already bundled corpora. It adds a transparent Portuguese rule-based conversation layer, short session context, intent-aware tool selection and source-aware local retrieval. It is **not a newly trained LLM and does not claim universal recognition or knowledge**. A full general-purpose LLM requires a substantially larger, legally reviewed training corpus, model architecture/training pipeline, compute and model evaluation; this HTML does not fabricate one.

## Run
Extract the ZIP and open `index.html` in a modern browser. The local chat/corpora need no external model download. Wikipedia/OpenAlex are queried only when the explicit external-source checkbox is checked and a message is sent. A separate API panel remains. Network/CORS behavior depends on browser and connectivity. Browser E2E has not yet been completed.

## Behavior
- Direct responses for common greetings, thanks, farewells, help/capabilities, identity, apologies/repair and a small set of references to the previous turn.
- Maintains recent turns/topic in `sessionStorage` for this browser tab/session; Clear session removes them. No server or account sync.
- For factual content it searches the local Bible/stories/phrases, cites Bible references, distinguishes local evidence from lexical association, and admits when the local material has no answer.
- Detects and evaluates an arithmetic expression embedded in ordinary text with a restricted parser. It uses JS `Number`, not exact rational arithmetic.
- Creates a small procedural fictional story when requested. It does not present fiction as evidence.
- Opt-in external Wikipedia PT / OpenAlex queries add public-source links; summaries/metadata still require source/context checks and are not proof.
- Existing NEXO/TinyStories continuers remain isolated experimental tools. Their output is not a grounded assistant response.

## Included data and original projects
- Bible Livre/PORBLJ: 31,100 verses / 66 books, with citation; CC BY 3.0 Brasil. Attribute Diego Santos, Mario Sérgio and Marco Teles.
- 880 synthetic story records and 64 phrase records, preserved from prior experiments.
- Original experiment ZIPs retained under `original-experiments/` (seven archives); prior model HTMLs under `models/`.
- No new weights downloaded, no training and no weight fusion.

## Limitations
- Recognition is finite, rule-based intent detection, not “all topics.” Retrieval is lexical, not semantic entailment.
- No-match means these bundled local sources do not support an answer; optional external search is the next tool.
- No browser-end-to-end test in this release. Static syntax/data/package validation does not certify UI behavior, API CORS or neural iframe execution.
- OpenAlex CC0 applies to metadata, not article full text. Wikipedia rights are page-specific. Gutenberg being public domain in the US does not settle Brazilian rights for derivative model contents.
- Experimental/public release only. No main branch, Pages, production or deployment changes.
