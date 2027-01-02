# V11 test report

- JS syntax parses; embedded data payloads decode/parse (31,100 verses, 880 stories, 64 phrases).
- Synthetic self-test passes: 12 core assertions; current neural checks include variable context/holdout, nonzero embedding update, UTF-8, old one-layer serialization, two-layer matrix update + serialization, one-layer compatibility, high-dimensional parameter count/seed, greeting, math, fiction, abstention, context.
- Max config D64/H256/C32/depth2: 673,796 actual and estimated trainable floats; ~2.57 MiB weights float32, ~7.71 MiB including Adam first+second moment arrays, excluding JS object/activation/temp overhead. JSON-array persistence expands values; measured one round-trip around 13.5 MB JSON in Node.
- V2 one-layer fixture restores under V3 format with no second-layer arrays.
- Two-epoch toy fixture held-out loss 5.563 → 3.392. Not evidence of language competence.
- No model weights downloaded or trained in package, no real corpus training, no browser E2E, IndexedDB or exported HTML test. No broad quality benchmark.
