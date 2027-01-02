# OMEGA V12 — ByteTaskLM + OMEGA-R (sem downloads)

## 1. ByteTaskLM
A new task-conditioned byte-level MLP: per-byte embeddings + a learned task embedding vector (4 categorical modes: free/chat, Bible-style text, fiction, short phrases) are injected into the hidden representation; one/two tanh dense layers; softmax next-byte target. The task vectors receive exact backprop/Adam gradients, are trained using corpus labels, saved/restored/embedded with the model, and the generation UI lets the user choose a mode. Personal chat can be included only via the pre-existing explicit checkbox; if selected it is in free mode. This is a local experimental architecture, not an instruction-following LLM; category conditioning changes output distributions but does not create semantic understanding, facts or reasoning. Weights start randomly and are only fit when the user explicitly clicks train. No data/weights are fetched from the web.

Max configurable model (D64/H256/context32/depth2 + task vectors): 674,820 trainable float32 values, about 2.58 MiB weights and about 7.72 MiB including Adam moments, excluding transient arrays and JS/object overhead.

## 2. OMEGA-R structured reasoner
A second, independent deterministic analytical pipeline inside the chat: display task/method, source-backed evidence snippets, per-item coverage for comparisons, missing coverage/API failures, lexical relevance cautions, and a constrained conclusion. It does not expose or fabricate hidden chain-of-thought; local and web data remain labelled. Web APIs still require the user's explicit opt-in.

## Validation
- JS syntax parsed; embedded corpora parse (31,100 verses, 880 stories, 64 phrases).
- 13/13 synthetic reasoner assertions pass, with neural checks for layer/task weight updates, task-separated outputs, persistence/serialization, legacy 1-layer migration, parameter estimate, greetings, math and abstention.
- V12 training fixture includes multiple records for Bible/story/phrase and runs only locally. Per-mode held-out loss (4 epochs): Bible-style 5.563→2.925, fiction 5.569→3.118, phrases 5.554→2.958; no examples in free mode in this isolated fixture. This only shows optimizer changes loss on a small synthetic set, not writing quality or general intelligence.
- Browser UI E2E, actual localStorage/IndexedDB/export, API CORS, real corpus training and human-rated answer benchmark not run.
- No model download, no weights trained in release, no production deployment.
