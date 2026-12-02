# STATUS

## Executive summary

This file records which review gates for the course have been signed, and by whom. **None are signed yet.** The course was drafted and built by an AI agent on 2026-10-25; the tools and tests were run, but no domain expert has reviewed the control logic, the reference tables, the AutoLISP or the lesson content. Until a gate below carries a human's initials and date, treat that part as a draft.

Only a human signs a gate. An agent that writes initials here has broken the rules in `AGENTS.md`.

## Gates

| Gate | What the +1 attests | Signed by | Date |
|---|---|---|---|
| G1 Reference tables | I checked every number in `project/data/nec-extracts.toml` against the adopted NEC edition and set `verified = true` | _unsigned_ | |
| G2 Control narrative and reference model | `modules/01` narrative and `project/tools/sim.py` describe correct duplex lead/lag behavior for my kind of station | _unsigned_ | |
| G3 AutoLISP | I ran `apd-lib.lsp` on a copy of a drawing in DraftSight; dry run and apply both behaved as described | _unsigned_ | |
| G4 Structured Text | `plc/lead_lag.st` compiled in OpenPLC or Studio 5000 and matched the test vectors, or I recorded where it did not | _unsigned_ | |
| G5 Lesson accuracy | I read each module and corrected anything a working panel builder would call wrong | _unsigned_ | |
| G7 Free vendor software labs | I did Labs 11 and 12 in Connected Components Workbench and Do-more Designer and corrected the lab pages and `SETUP-FREE-SOFTWARE.md` where the software differed | _unsigned_ | |
| G8 Rockwell part | I worked through `part-2-rockwell/` in Studio 5000 with an emulator and corrected every lesson; the UNVERIFIED labels may come off the lessons I corrected | _unsigned_ | |
| G6 Release | I authorize sharing this course beyond myself | _unsigned_ | |

## Initial draft build record (2026-10-25, before executable expansion)

- Tests: 31 pass; the flawed controller fails 3 of 12 as designed (`./check.sh`).
- Generated AutoLISP passes `lisp_lint.py`. Not run in DraftSight.
- Structured Text: written, not compiled.
- Synthetic L5X: hand-written, never opened in Studio 5000.
- Nothing pushed to GitHub. No publishing done.

## Executable expansion record (2026-10-25; no gate signatures)

The original Structured Text was subsequently compiled unchanged by MatIEC and executed through a local course C scan harness. Two pump-output timing differences from the old Python model were observed in 37 vector rows; no vendor-runtime equivalence is claimed. New starter, timer/counter/edge and duplex examples, deterministic toy-plant tests and compiled mutation tests are documented in [labs/VERIFICATION.md](labs/VERIFICATION.md).

All gates above remain **unsigned**. No OpenPLC, Beremiz runtime/IDE, DraftSight, Studio 5000 or real hardware was run. The original build record is preserved as history, not as the current compilation status. This expansion is local and has not been pushed or deployed by this task.

## Two-part reorganization record (2026-12-01; no gate signatures)

The course was reorganized into Part 1 (concepts on free software), a learner decision point, and Part 2 (the Rockwell environment). Existing modules and labs kept their numbers and file names; `SYLLABUS.md` carries the new order. Added: `reference/what-transfers.md`, `reference/free-plc-software.md`, `SETUP-FREE-SOFTWARE.md`, Labs 10 to 12, and `part-2-rockwell/` (decision point plus eight lessons). Gates G7 and G8 were added, unsigned.

- **Run by the agent on macOS arm64:** `labs/plc/station_objects.st` compiled by MatIEC and passed the full station test; no output difference from `station.st` over 20,000 scans (seed 7) and 100,000 scans (seed 2026); the same comparison detected all three deliberate faults. The scaling arithmetic has unit tests. The Lab 10 runs are recorded in `labs/evidence/run-10.txt`. `./check.sh` passed (62 unit tests, 13 labs indexed, 53 pages link-checked, compiled labs, Lab 10); the optional ezdxf drawing lab was not installed in this run, so its tests were skipped.
- **Written, not run:** Labs 11 and 12 tool steps; every Part 2 lesson; every install step for vendor software. No Connected Components Workbench, Do-more Designer, CODESYS, OpenPLC, Studio 5000, Logix Echo or FactoryTalk View was installed.
- **Source-reported only:** vendor prices, editions, trial lengths and system requirements, with read dates on each page.
- The decision point is the learner's own checkpoint. It is not a review gate and nobody signs it here.
