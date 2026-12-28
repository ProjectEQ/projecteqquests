# ProjectEQ quest standards

Apply these rules to quest work throughout this repository. Start with the
affected zone, its load path and the helpers it already uses.

## Scope of changes

- Keep refactors and quest rewrites narrow. Change only the handlers and
  dependencies needed for the requested behavior. Preserve unrelated dialogue,
  rewards, progression and timing.
- Apply these standards to new or changed logic. Avoid whole-file rewrites,
  bulk language conversions and formatting changes outside the affected code.
- Review every changed block against the request. Report unrelated issues
  separately. Split broader work into small, independently reviewable changes.
  Keep each pull request focused on one issue.

## Quest accuracy

- Verify existing behavior against relevant game data, related scripts and
  reliable sources for the target expansion. Preserve instance versions,
  content flags, prerequisites and progression unless the task changes them.
- Never invent missing mechanics, dialogue, rewards or IDs. Cite evidence for
  disputed behavior and flag uncertainty in the submission.
- Check unfamiliar events, method signatures and return values against the
  [EQEmu Quest API](https://docs.eqemu.dev/quest-api/introduction/) or the
  target server's bindings. Check the
  [script load order](https://docs.eqemu.dev/quest-api/quest-loading/).

## Language and style

- Use Lua 5.1 for quest logic. Use Perl only when a missing Lua binding or
  capability prevents the feature from working. Identify the gap and explain
  why the available Lua helpers cannot cover it.
- Follow `.editorconfig` with tabs (width 4), LF and a final newline.
- Write `if ready then` and `while active do`. Omit redundant parentheses and
  trailing semicolons. Keep parentheses needed for calls, grouping or Lua's
  multiple return values.
- Prefer one `if` / `elseif` chain with a single `end` when only one branch
  should run, such as when matching `e.timer` against several timer names.
  Use `else` only for a fallback. Keep separate `if` blocks when more than one
  action should be able to run in the same callback.
- Wherever practical, define variables and magic numbers as named `local`
  values at the top of each Lua file, especially in encounters. Group IDs,
  signals, timers, thresholds and coordinates before the first function.
  Use those names throughout the handlers.
- Keep temporary values local to the handler. Reserve mutable file-level
  variables for deliberately shared state and separate them from constants.
  Use entity variables for per-spawn state and character data for player progress.
- Annotate each numeric ID at its definition or inline use with
  `-- Type: Verified Name`. Explain the purpose and units of other non-obvious
  numbers.
- When item IDs change, update only the affected script's item index. The
  [indexer](utility/itemcomment/README.md) misses `eq.handin`, `QuestReward`
  and named constants. Use `-- !items:` for manual Lua lists. Preserve existing
  `!items:` markers and unrelated IDs. Avoid bulk regeneration.

```lua
local gem_bag = 4767 -- Item: Bag of Assorted Gems
local shiflor = 342054 -- NPC: #Mystic_Shiflor
local rumbling_stone = 5715 -- Spell: Rumbling Stone
local eldritch_collective = 245 -- Faction: Eldritch Collective

local aoe_interval_ms = 60000 -- Time between casts of Rumbling Stone
```

## Where the code belongs

- **NPC scripts.** Use `<zone>/<NPC_name>.lua` in the applicable zone or version
  directory. Match `npc_types.name`, preserving case, underscores and leading
  `#`. Replace backticks with hyphens as the loader does. Use `<npc_type_id>.lua`
  only when NPCs with the exact same name need distinct behavior in that scope.
  Within each scope, an ID file takes precedence. Check version, zone and global
  scripts in that order, including any existing Perl handler.
- **Encounters.** When three or more NPCs in one area share a task, quest or
  event, create or extend an encounter if it simplifies coordination. Put
  shared state, sequencing and resets in `<zone>/encounters/<name>.lua`.
  Load it with `eq.load_encounter` from `script_init.lua` or the existing trigger.
  Preserve instance checks and register handlers in `event_encounter_load(e)`.
  Keep independent NPC behavior local.
- **Helpers.** Search `lua_modules/` first. Keep one-off functions local. If
  multiple NPCs, events or encounters can reuse a helper, add the function or
  its stub to the appropriate existing module, such as `npc_ext.lua` for NPC
  methods. Preserve existing signatures and behavior. Test a caller outside
  the changed zone when the helper is shared across zones.
- **New modules.** Create a module only if **six or more zones** will use it
  or a specific need rules out a local helper or existing module. Name the
  zones or explain the exception in the submission.

## Encounter lifecycle

- Trace NPC, global and encounter callbacks for each affected event. Verify
  registrations and give one handler responsibility for each reward, spawn
  or progression change. Repeated callbacks must not repeat the same payout.
- **Timed sequences.** Prefer [`thread_manager`](lua_modules/thread_manager.lua)
  when dialogue, wave announcements or phase transitions would otherwise
  require a chain of timer callbacks. Keep the steps in one function with
  `ThreadManager:Wait(seconds)` between them. Use native timers for one-off
  delays and independent recurring actions.
- Use one repeating timer to call `ThreadManager:Resume(name)` for the
  sequence. `eq.set_timer` takes milliseconds. Scope names to the owner and
  guard against duplicate starts. After each wait, confirm the same run is
  still active. Collect finished threads and stop idle timers. Avoid
  `ThreadManager:Clear()` on a shared manager because it clears every thread.
- For delayed actions, look up the target again by ID. Check `.valid` and
  confirm its identity before acting. Handle a missing target safely.
- Cover completion, wipes, timeouts, despawns and reloads. Stop only timers
  owned by the encounter and clean up its temporary spawns and state. Preserve
  earned progress and lockouts. Verify a second attempt in the same zone
  works without leftover timers, spawns or duplicate rewards.

## Lua hand-ins

- Use [EQEmu's native hand-in API](https://docs.eqemu.dev/quest-api/npc-item-handin/)
  for all new or revised item and coin hand-ins. In `event_trade(e)`, check
  eligibility before calling `eq.handin`. A successful call consumes the
  matched requirements. Grant rewards and progress only on success.
- Pass one table, for example `eq.handin({ [item_id] = quantity, gold = cost })`.
  Include only required items and coins, with one total quantity per item ID.
  For ordinary trades, match exact denominations in `e.trade` before calling
  `eq.handin`. Probing alternate payments can change the remaining item counts.
- Do not use `require("items")`, `item_lib.check_turn_in` or
  `item_lib.return_items` for hand-ins. Verify `Items:AlwaysReturnHandins`
  before relying on automatic returns. Use one native return path for unused
  items and coin. Preserve intended multiquest contributions across players.
- Test eligible and ineligible players, wrong or excess items and coins,
  partial trades, stacked and split quantities, and multiquest completion
  where enabled. Check for lost items, duplicate refunds and extra rewards.

## Database and factions

- Keep raw SQL files outside this repository. Never stage or commit them here.
  When database changes are required, link directly to the externally hosted
  `.sql` file in the PR and summarize which records change, why and how this
  affects players. Verify reviewers can access the link. Never paste SQL into
  the PR description or comments.
- Target only verified rows and columns. Preserve unrelated data. Make SQL
  safe to rerun where practical. On disposable data, check the affected rows
  and verify a rerun leaves the expected result.
- For faction changes, include splash effects (`faction_association`) in the
  separate SQL file whenever possible. Label primary and related factions.
  Verify IDs and signed modifiers. Preserve unrelated associations.
- Use `e.other:RewardFaction(faction_id, amount)` for splash rewards.
  `e.other:Faction(...)` changes one faction directly. Verify the zone loads
  the association and each gain or loss occurs once. Never add manual hits
  for effects already applied by a native reward.

## Coordination and verification

- When agents work in parallel, assign one owner per file. Agree on shared
  IDs, signals and helper signatures before editing. Have one agent review
  the combined diff and verify the complete quest flow.
- Run relevant automated tests whenever practical. Use existing checks,
  run tests in memory or use a temporary directory outside this repository.
  Keep test files, fixtures, logs and generated reports out of the repository.
  Check `git status` and the staged diff before submitting.
- Syntax-check changed scripts with `luac -p <file.lua>` (Lua 5.1) or
  `perl -c <file.pl>`. Run `bash ci.sh` from the repository root for the full
  syntax check when dependencies are available.
- Exercise success, failure and retry paths. Check a second player or spawn
  for shared state leaks and test missing targets, resets and reloads where
  relevant. Distinguish syntax checks from in-game tests.
- In the PR, summarize the change and affected files. List the checks run,
  their results and any failures. Note skipped checks, reasons and remaining
  limitations. Include the external SQL link when applicable.

## Maintaining these instructions

Edit `AGENTS.md` first. Keep the checklists in `.github/copilot-instructions.md`
and `rules/quests.md` under `.aiassistant/`, `.amazonq/` and `.continue/` in sync.
Preserve their headers and links. Verify that `CLAUDE.md`, `GEMINI.md` and
`.aider.conf.yml` still load this guide.
