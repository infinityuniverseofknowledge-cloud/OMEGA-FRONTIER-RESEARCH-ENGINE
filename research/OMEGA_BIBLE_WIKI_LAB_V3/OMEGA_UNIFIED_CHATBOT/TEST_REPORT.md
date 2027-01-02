# V13 test report

- Node syntax check pass; embedded corpus parse 31,100 verses, 880 stories, 64 phrases.
- OMEGA-R + prior neural synthetic assertions: 13/13 pass.
- Generic depth 4: actual 4-layer weight gradient updates and round-trip; V2/V3 legacy restore supported as one/two layers (synthetic fixture).
- Counts: default D32/H128/C32/depth4 = 223,108; D64/H512/C32/depth4 = 1,989,124; depth5 = 2,251,780; depth8 max = 3,039,748. Max model params ~11.6 MiB float32; Adam weights+m/v ~34.8 MiB; training temporary buffers and JSON storage add more.
- Trainer risk gate: >1m requires checkbox; >2.3m blocked, though initialization/parameter-count calculation up to 3.04m tested.
- Small artificial 2-epoch training fixture completed: loss 3.024→2.897, depth4, 20,164 params. Not actual corpus/model quality evidence.
- Not run: web browser end-to-end, actual user-corpus training, IndexedDB/export/real device resource profiling, broad benchmark. No downloaded or release trained weights.
