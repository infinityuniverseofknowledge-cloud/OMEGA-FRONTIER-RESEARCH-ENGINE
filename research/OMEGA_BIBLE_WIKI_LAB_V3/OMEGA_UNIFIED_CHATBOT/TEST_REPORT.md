# V14 validation report

- Node syntax check passed; embedded corpus decode 31,100 verses, 880 stories, 64 phrases.
- Existing deterministic/neural tests passed 13/13; augmented deep-depth test exercises 8-layer/attention architecture count, task weights and seed.
- D16/H32/context8/depth3 attention synthetic gradient step changed learned position P, Q, K, V and all three dense layers; actual and estimated count = 16,420; serialize/restore retained attention and finite logits. Legacy synthetic V3 single-layer model restored to MLP (attention false).
- Max attention profile D64/H512/context32/depth8 = 2,038,276 params (~7.8 MiB weights, ~23.3 MiB plus Adam). Max MLP profile same size = 3,039,748 and is blocked from browser training. >1m prompts heavy-training checkbox; >2.3m blocked.
- Tiny synthetic attention run, 2 epochs, depth3/D16/H32/C8, 16,420 parameters: held-out byte loss 3.450→3.290. This is only a mechanics check, not language competence.
- Not run: real corpus training, browser UI E2E, actual IndexedDB save/restore/export, real-device performance/RAM, API/CORS, external benchmark. No pretrained/downloaded or release trained weights.
