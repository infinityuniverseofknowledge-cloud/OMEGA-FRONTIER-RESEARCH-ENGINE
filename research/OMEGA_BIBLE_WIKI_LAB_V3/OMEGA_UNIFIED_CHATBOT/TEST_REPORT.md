# V12 test report

- JavaScript syntax parsed; embedded data decoded: 31,100 / 880 / 64.
- 13 structured reasoner cases passed: query routes and evidence-card fields, compare coverage and lexical caveats.
- Task-conditioned network: synthetic test updates task vectors, produces different logits for mode 1 vs 2, serializes/restores the four-vector matrix; legacy v2 model restores with neutral zero vectors.
- Parameter count max: 674,820 actual equals estimator; ~2.58 MiB float32 weights, ~7.72 MiB with first+second Adam moments.
- Synthetic per-mode holdout loss after 4 epochs: 5.563→2.925 (Bible-style), 5.569→3.118 (fiction), 5.554→2.958 (phrase). Tiny synthetic fixture; only numerical optimization proof.
- The task IDs label corpus type, not request semantics. User chooses generation mode manually. No inference of task from arbitrary prompt yet. No pretrained knowledge; no LLM-level reasoning.
- Not run: browser UI end-to-end, IndexedDB/export, actual corpus training, live API/CORS; no broad qualitative benchmark.
