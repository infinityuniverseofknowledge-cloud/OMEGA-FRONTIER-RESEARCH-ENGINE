# OMEGA Local Conversational Core + ByteLM V7

The single `index.html` combines the existing local tools/conversation and an optional, on-device neural trainer. The model is a real but very small UTF-8 byte-level next-byte MLP: 256 byte values + 4 control symbols; configurable context 8/16/32 bytes, embeddings 16/24/32 and hidden units 32/64/96. It includes manual training, sample/epoch/Adam-rate controls, train and held-out validation loss, a document split, stop with previous weights preserved, best validation checkpoint, IndexedDB storage, synthetic self-test, temperature/top-K continuation, and HTML export with learned weights embedded. User chat is omitted from training unless its checkbox is explicitly selected. Nothing auto-trains; no model was downloaded.

This is a short-context continuation model, **not a Transformer or general LLM**. Byte coverage can represent UTF-8 characters; that does not mean every word or meaning is known. It is not reliable for instructions, broad reasoning or facts, and must not be presented as ChatGPT.

Bundled data: 31,100 Bible verses, 880 synthetic story records and 64 phrases. Seven earlier experiment archives and legacy model pages remain included. Bible Livre/PORBLJ attribution remains in About. External Wikipedia/OpenAlex search is explicit opt-in.

A Node 22 synthetic-corpus run of two epochs updated weights and reduced held-out loss 5.557 → 2.899 → 2.742 on the small artificial fixture. This only validates the training loop and tiny next-byte target; it says nothing about natural-language ability or performance on the actual project corpus. No actual corpus training was run. Browser end-to-end behavior, IndexedDB and exported HTML were not tested.
