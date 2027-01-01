# V9 evidence workflow test report

- Embedded HTML JavaScript parsed (78 statements after compatibility transformations for syntax-checker limitations); data payloads decode and parse (31,100 / 880 / 64).
- Live API probes: Wikipedia MediaWiki API and OpenAlex responded to an external build client; OpenAlex `has_abstract:true` returns abstract-bearing work records. This does not prove browser CORS or actual in-app calls.
- Deterministic mock-API integration exercised query planning, term scoring, title/extract matching, rejection of low-match results, sentence extraction and source-attributed synthesis. Exact API text is never treated as instructions.
- Source ranking is lexical; it may miss paraphrases and is not a truth verifier. Cross-source shared terms are not agreement. No expert review or factual benchmark.
- No real browser E2E, actual in-app API fetch, actual-corpus neural training, IndexedDB or HTML export test. No weights downloaded/trained for this version.
