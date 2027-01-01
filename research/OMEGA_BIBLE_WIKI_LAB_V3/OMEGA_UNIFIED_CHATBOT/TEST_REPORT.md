# V10 verification

- JavaScript syntax parse: pass; compressed embedded datasets decoded: Bible 31,100, stories 880, phrases 64.
- Core synthetic self-test: 12/12 pass: social dialogue, calculator, procedural fiction, scripture routing, comparison, two-subject parser, external research only needed on those query types, factual question route, and cautious source comparison. Existing nine neural/context checks also passed.
- Mock compare integration: request `Compare energia solar e energia eólica` caused two distinct searches per API (4 requests total); returned and rendered side-specific quotes and citations and declined winner without shared comparative metric. The mock source values are synthetic test fixtures, not research claims.
- No network fetch happens automatically for local messages; research checkbox must be selected. Existing webLookup is invoked only inside opted-in send flow.
- No model weights downloaded/trained; no LLM added. No real browser E2E or actual external request from HTML UI. Therefore browser CORS/performance unverified. Not proof of broad reasoning/factual competence.
