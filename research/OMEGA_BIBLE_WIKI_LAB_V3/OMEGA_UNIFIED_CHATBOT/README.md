# OMEGA Local Neural Language Model V5 (experimental)

## What was added
The single `index.html` includes an optional in-browser neural trainer in addition to the conversational tools. It is a word-level next-token multilayer perceptron, with a 3-token context by default; controls select context 2–4, embedding 16/24/32, hidden width 32/64/96, vocabulary up to 256/384/512, sample cap, epochs and Adam learning rate. It has a progress/loss display, stop action, local IndexedDB weight persistence and a temperature/length continuation generator. User chat is excluded from training unless explicitly opted in. Clicking export inserts trained weights into an HTML file so the model travels embedded. The build itself does not train or download a model.

## What it is not
This is a tiny n-gram-context feed-forward neural LM, **not a transformer or general-purpose LLM**. With short context and a restricted vocabulary over a small local corpus, it predicts continuations; it cannot reliably follow instructions, reason broadly, answer arbitrary questions or verify facts. Falling validation loss only reflects this limited next-word task. Do not use generated continuations as an assistant response or factual source.

## Data and privacy
The application and starter corpus are in the HTML. Training runs locally only after clicking. Saved weights stay in this browser profile's IndexedDB and are not synced. Chat context uses sessionStorage for the tab. The chat-training checkbox is unchecked by default. Wikipedia/OpenAlex remain explicit opt-in. No API or network call is made to train the local model.

Corpus: 31,100 Bible verses / 66 books (Bíblia Livre/PORBLJ, CC BY 3.0 Brasil), 880 synthetic stories and 64 phrase records. Seven earlier experiment ZIPs and three separate legacy model pages remain in the package.

## Validation status
JS syntax and embedded dataset parsing passed; archive integrity passed. **Real browser training was not run** in this environment. Therefore gradient behavior/loss improvement, CPU performance, IndexedDB, generation and exporting a working self-contained model are not runtime-certified. This remains a prototype, not a verified or production-capable LLM.
