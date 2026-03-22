# Risks and Mitigations

| Risk | Impact | Mitigation |
|---|---|---|
| Copilot output appears similar after toggles | Medium | Start a new chat and reload window after enabling/disabling files |
| Agent/chat mode not visible immediately | Medium | Ensure file is under `.github/chatmodes` and reload window |
| Live network latency | Medium | Keep fallback screenshots and expected snippets ready |
| Demo drift from prompt wording | High | Use exact prompt text from runbook |
| PR flow cannot reach GitHub | Low | Use local simulation script in this repo |
