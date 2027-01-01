# V7 verification report

- JavaScript syntax parsed; embedded corpora decompressed and parsed (31,100 verses; 880 stories; 64 phrases).
- Synthetic Node 22 runtime self-test passed configured context/holdout strides, actual weight updates, UTF-8 encoding and weight serialization/restore.
- Synthetic fixture training, 2 epochs: held-out next-byte loss 5.557 initial → 2.899 → 2.742; saved best checkpoint was epoch 2. This is a toy synthetic fixture, not a real language-quality result. Actual embedded corpus training was not run.
- Archive integrity was verified. Seven original experiment ZIPs remain inside package.
- No trained weights shipped; no downloads/training during release assembly.
- Browser UI, browser CPU training, IndexedDB persistence, stop button and HTML export are not E2E verified.
- Model is a tiny byte-level MLP next-token predictor, not a general LLM or competent unrestricted chatbot.
