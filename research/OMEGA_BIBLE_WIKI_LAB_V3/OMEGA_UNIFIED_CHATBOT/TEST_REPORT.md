# OMEGA Local Conversational Core V4 — verification

- The UI's default local prompt path invokes a conversation-intent layer first, then short context/subject resolution, then tool selection and grounded retrieval. Common social messages do not query the corpora or call web APIs.
- Covered direct-response classes in static inspection: greetings, thanks, farewells, identity/capabilities, apology/repair, previous-user-message / previous-answer reference, “explain more”, simple acknowledgments.
- Math extraction is restricted to numeric/operator expressions before the existing parser. The parser is explicitly labeled as JS Number, not exact rational math.
- Procedural story generation is fiction-labeled; local retrieval returns literal excerpts/citations; no local evidence leads to an honest limitation and optional external-search suggestion.
- Short context stored in tab `sessionStorage` (latest 8 exchanges and topic); Clear session removes it.
- External scripts: none. Wikipedia/OpenAlex only on explicit checkbox plus send, with no load-time API calls.
- JS parsed successfully with an ES2017 parser after substituting two optional-chain expressions for that parser's compatibility. 31,100 verses, 880 story records and 64 phrase records all decompressed and JSON-parsed.
- Seven original experiment ZIPs and three model wrapper pages are retained in the release archive; weights remain separate.
- ZIP integrity verification: `ZipFile.testzip() == None`.
- **Not verified:** live browser end-to-end rendering, arithmetic behavior in-browser, actual web API CORS calls and local model iframe generation. This is a prototype, not a full LLM.
