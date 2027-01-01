# OMEGA Bible & Sources — Offline HTML v4

## Interface
Single-file HTML app, with 31,100 verse records / 66 books embedded as gzip+base64 JSON. Search works locally without external script/CDN, with filters for book, all terms / any term / continuous phrase, a local relevance ranking, citations, and copyable reference list. Separate panels: local Bible search, lexical passage organization with explicit non-interpretive language, a rule-based 8-beat story planner, on-demand live APIs, and model/license limitations.

The “Sources online” tab calls Portuguese Wikipedia’s public API and OpenAlex only when the user presses the button. HTTP/CORS errors are displayed per provider; local functions remain available. Calls send the user's typed query to the two services. No API is called on page load. OpenAlex keyless use shares a free daily budget; avoid repeated queries if that matters.

## How to build/rebuild
Use the licensed provider ZIP (`https://ebible.org/Scriptures/porbr2018_usfm.zip`), run:

```text
python3 build_offline_omega_v4.py porbr2018_usfm.zip OMEGA_BIBLE_WIKI_LAB_V3.html
```

The generated HTML contains the full Bible data and styling/JS locally. At build time it records a SHA-256 of the source archive and the serialized dataset.

## Validation status
- Generated file size: 1,890,684 bytes.
- Dataset decompressed and parsed offline: 31,100 rows, 66 unique book codes.
- Dataset SHA-256: `ae69ea5b74ff63f946932cc1828f03b24b6a5cb935c8f90560b5904aa67bdc18`.
- Source archive SHA-256: `60ebfc322853fcef27aa5d747bf523950f2c2ecebd8067718563af92bbc3e819`.
- Static check: one inline script, no external script tag or API call on load; source APIs called only from explicit-button handler.
- Browser end-to-end testing was not available here. Do not say UI/API browser behavior is fully proven until opened in a regular browser and tested.

## Attribution
Bíblia Livre / PORBLJ Textus Receptus; © 2018 Diego Santos, Mario Sérgio, Marco Teles; CC BY 3.0 Brasil. Source: https://ebible.org/details.php?id=porbr2018. License: https://ebible.org/porbr2018/copyright.htm.
Wikipedia results have page-specific license; attribute and indicate modifications, observe ShareAlike where applicable. OpenAlex metadata is CC0 per OpenAlex, but it does not license underlying papers.

## Model limits
The tiny CPU model trained in this project produced incoherent text; it is not powering this HTML, not a chatbot, and not a theological authority. The story panel is template/rule-based. Bible search finds matching text but does not interpret it.
