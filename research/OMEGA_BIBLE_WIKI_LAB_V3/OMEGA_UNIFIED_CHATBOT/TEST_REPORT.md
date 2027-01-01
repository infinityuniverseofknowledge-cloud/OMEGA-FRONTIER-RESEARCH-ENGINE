# V8 test report

- JavaScript syntax parsed; corpus compressed payloads decoded and JSON parsed (31,100 / 880 / 64).
- Nine local synthetic checks passed: configured-context stride; document holdout; nonzero neural weight update; UTF-8 encode/decode input; weight round-trip; greeting route; 17*6 = 102; fiction route tagged creative; unsupported question yields no-evidence; follow-up test uses most recent response. (9 checks total; some are route assertions.)
- Repeated two-epoch synthetic neural fixture still reduces held-out loss 5.557 → 2.899 → 2.742. No natural-language competence evidence.
- A retrieval edge case motivated coverage scoring and limiting Bible search to explicit scripture queries; this is a heuristic, not semantic understanding.
- No actual corpus training, browser UI/IndexedDB/export E2E, API request or general conversation benchmark was run. No weights trained or downloaded for this package.
