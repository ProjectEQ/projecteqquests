---
name: ProjectEQ quests
alwaysApply: true
---

Read and follow [AGENTS.md](../../AGENTS.md) before writing or reviewing quests.

- Keep refactors and quest rewrites narrow. Preserve unrelated behavior and formatting. Avoid bulk conversions and whole-file rewrites.
- Verify quest details and IDs against game data and sources for the target expansion. Preserve instance versions, content flags and progression. Flag gaps instead of guessing.
- Use Lua 5.1. Only use Perl for a documented gap that blocks the feature. Check unfamiliar APIs against EQEmu docs or server bindings.
- Omit redundant parentheses and semicolons. Use one `if` / `elseif` chain for exclusive branches and `else` only for a fallback. Keep separate `if` blocks for independent actions.
- Group named locals and magic numbers at the top of Lua files where practical, especially in encounters. Label IDs with `-- Type: Name`. Maintain manual `-- !items:` lists when the indexer misses IDs.
- Name scripts after the NPC. Use NPC type IDs only for identical names requiring different behavior. Use entity variables for per-spawn state.
- Prefer an encounter when three or more NPCs in one area coordinate a quest, task or event. Check NPC, global and encounter callbacks for duplicate rewards and progress.
- Prefer `thread_manager` for multi-step dialogue and encounter sequences that would otherwise chain timer callbacks. Keep simple delays and independent recurring actions on native timers. Prevent stale sequences from resuming after a reset.
- Clean up only owned timers, state and temporary spawns on completion, wipe, timeout or despawn. Test retries and reloads.
- Guard against null pointers and verify types before casting. Never retain native handles across waits or callbacks. Reacquire clients by character ID and check `.valid`, `Connected()`, instance and eligibility.
- Test link loss, client crashes, zoning, reconnects and restarts. Expire stale actions, preserve progress and prevent lost items, duplicate rewards or repeated charges.
- Keep cross-zone signals one-way. Never wait for replies or echo signals. Handle missed or repeated delivery. Target the smallest audience and announce rare server-wide milestones only once.
- Use `eq.handin` in `event_trade(e)`. Check eligibility first and match exact coin denominations for ordinary trades. Reward only on success. Never use `item_lib` for hand-ins or returns. Verify stacks, multiquest behavior and `Items:AlwaysReturnHandins`.
- Add reusable helpers or stubs to existing `lua_modules/` files. Preserve compatibility and test other zones that use the helper. New modules need six or more zones or a specific justification.
- Scope SQL to affected rows and make reruns safe where practical. Keep raw SQL files outside this repository. Link the externally hosted `.sql` file in the PR and summarize its impact. Never commit or paste SQL.
- Include verified splash associations (`faction_association`) in that file where possible. Use `RewardFaction` for splash. Verify the zone loads the associations and each change applies once.
- Run relevant automated tests whenever practical. Keep test files, fixtures, logs and generated reports outside this repository. Check the diff before submitting.
- In the PR, summarize changes, affected files, checks run, results, failures, skipped checks and limitations. When standards change, update `AGENTS.md` first and keep all four editor checklists in sync.
