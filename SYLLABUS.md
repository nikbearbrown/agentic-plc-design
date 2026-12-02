# Syllabus

## Executive summary

**Two halves, one decision between them.** Part 1 teaches PLC concepts and the agent-directed design workflow entirely on free software. Part 2 teaches the specifics of Rockwell's Studio 5000 environment. Between them is a [decision point](part-2-rockwell/00-decision-point.md): you start Part 2 only once you have the concepts and have decided to learn Rockwell specifically.

**Why it is split this way.** Concepts transfer between PLC brands; syntax does not. Almost all of the concepts, and nearly all of the control strategy for a lift station, can be learned for free. What costs money is fluency in one vendor's environment, and that part is translation, not new ideas. See [what transfers](reference/what-transfers.md) for the four tiers behind this split.

**Size.** Part 1 is about 75 to 95 hours: the thirteen design modules, thirteen labs and four case studies. Part 2 is about 45 to 55 hours, of which 20 to 30 are one planned sprint inside a Studio 5000 trial or subscription window. These are teaching estimates, not measured completion times.

**You build one thing throughout:** a duplex lift station. The course assumes you can read a ladder schematic and know what a panel is for. It assumes no programming.

**What has and has not been run.** Labs 00 to 10 execute on the course's own compiler and were run by the author. Labs 11 and 12 use free vendor software that nobody on this course has installed. Nothing in Part 2 has been run in Studio 5000. Each page says which it is.

## Prerequisites

- You can read an electrical ladder schematic and a panel layout.
- You are comfortable with a spreadsheet.
- A computer where you may install software. Labs 00 to 10 run on Windows, Mac or Linux. Labs 11 and 12 and all of Part 2 need Windows. See [SETUP.md](SETUP.md) and [SETUP-FREE-SOFTWARE.md](SETUP-FREE-SOFTWARE.md).
- A habit of checking things. That is the actual prerequisite.

---

## Part 1 — Concepts on free software (Tiers 1 and 2)

Everything here costs nothing but time. Work the stages in order; inside a stage, follow the table.

### Stage A — How a controller thinks

| Step | Hours | Depends on | Evidence you finished |
|---|---|---|---|
| [Module 00 Orientation](modules/00-orientation.md) | 2 | none | `./check.sh` passes; first agent session logged |
| [Lab 00 Setup](labs/00-setup.md) | 1 | Module 00 | Compiler built; build receipt |
| [Lab 01 Scan and state](labs/01-scan-and-state.md) | 1–1.5 | Lab 00 | Truth table and seal-in trace |
| [Lab 02 Timers and edges](labs/02-timers-and-edges.md) | 1.5 | Lab 01 | Timer boundary evidence |
| [Module 01 Teach the agent your trade](modules/01-teach-the-agent-your-trade.md) | 3 | Module 00 | Your corrected control narrative |
| [Module 05 The oracle](modules/05-the-oracle.md) | 3 | Module 01 | A test table you wrote yourself |
| [Lab 03 Duplex contract](labs/03-duplex-contract.md) | 2–3 | Lab 02, Module 01 | Requirement-to-test matrix |
| [Module 06 Logic you can read](modules/06-logic-you-can-read.md) | 5 | Module 05 | A verdict for every vector row; export check explained |
| [Lab 06 Two oracles](labs/06-two-oracles.md) | 1.5 | Lab 03 | Discrepancy report |

### Stage B — Break it, test it, prove it

| Step | Hours | Depends on | Evidence you finished |
|---|---|---|---|
| [Lab 04 Closed-loop plant](labs/04-closed-loop-plant.md) | 2–3 | Lab 03 | Plant traces and failure experiments |
| [Lab 05 Break, test, repair](labs/05-break-test-repair.md) | 2–3 | Lab 03 | Three rejected faults, one repair |
| [Module 09 The 2 AM call](modules/09-the-2am-call.md) | 3 | Module 05 | A field runbook and a log triage |

### Stage C — The design work around the logic

| Step | Hours | Depends on | Evidence you finished |
|---|---|---|---|
| [Module 02 The 10 percent](modules/02-the-ten-percent.md) | 3 | Module 01 | A new variant file that passes `apd.py check`, and one rule you added |
| [Module 03 Lists that cannot drift](modules/03-lists-that-cannot-drift.md) | 4 | Module 02 | I/O list, BOM and cross-check report |
| [Module 04 Drawing edits by script](modules/04-drawing-edits-by-script.md) and [Lab 09](labs/09-drawing-edits-ezdxf.md) | 4 + 2 | Module 03 | A dry-run log from a copy of a drawing |
| [Module 07 Check the math](modules/07-check-the-math.md) | 3 | Module 02 | `nec-extracts.toml` verified and signed, or a list of corrections |
| [Module 08 Read the spec](modules/08-read-the-spec.md) | 3 | none | A checklist where every row survives `apd.py spec` |
| [Module 10 Build your own agent kit](modules/10-build-your-agent-kit.md) and [Lab 07](labs/07-agent-evidence.md) | 4 + 2 | Modules 00–09 | Your own skill, hook and reviewer; a review packet |

### Stage D — Think in objects, then do it by hand on a second platform

This stage is what makes Part 2 short. It teaches the ideas behind Rockwell's tags, UDTs and AOIs for free, and it is where you find out whether you like the work.

| Step | Hours | Depends on | Free software | Evidence you finished |
|---|---|---|---|---|
| [Lab 10 Pump objects](labs/10-pump-objects.md) | 2–3 | Labs 03, 05 | Course compiler | Same tests pass on the rebuilt program; equivalence runs |
| [Lab 11 Second platform](labs/11-second-platform.md) | 6–10 | Lab 10 | Connected Components Workbench | Translation log; your own test list, run |
| [Lab 12 Analog level and PID](labs/12-analog-level-and-pid.md) | 4–6 | Lab 03 | Do-more Designer | Scaling worked by hand and in the simulator |

### Finishing Part 1

| Step | Hours | Depends on | Evidence you finished |
|---|---|---|---|
| [Lab 08 Capstone](labs/08-capstone.md) | 4–6 | Labs 00–07 | Synthetic end-to-end submission, scored on the rubric |
| [Module 11 Capstone: a new job](modules/11-capstone-a-new-job.md) (optional; needs company permission) | 6 | all | A review packet for a real job, gates signed by you |
| [Module 12 Staying current](modules/12-staying-current.md) | 2 | all | A tool-intake sheet for one new tool |
| [Case studies](case-studies/README.md) | 3–4 | Module 12 | Intake comparisons |

---

## The decision point

[part-2-rockwell/00-decision-point.md](part-2-rockwell/00-decision-point.md). Four checks:

1. Build the duplex lift station from a blank project, without following a tutorial.
2. Explain every rung out loud, including why it is there.
3. Write a list of test cases and use it to break your own program.
4. Rebuild it on a second platform and say what changed and why.

Pass them and want the job: Part 2 is translation, and a short window covers it. Cannot pass yet: more time in Part 1, which is free. Find you dread the first check: that is the career question answered, for free.

Part 1 is a complete course on its own. Someone who stops here can still direct an agent through a panel design and check what it produces.

---

## Part 2 — The Rockwell environment (Tier 3)

Only after the decision. See [part-2-rockwell/README.md](part-2-rockwell/README.md). **All of Part 2 is UNVERIFIED: written, not run in Studio 5000.**

| Lesson | Hours | Starts from | Evidence you finished |
|---|---|---|---|
| [01 Getting Studio 5000 time](part-2-rockwell/01-getting-studio-5000-time.md) | 2 + install | Decision point | You know which route you are using and how long it lasts |
| [02 Project anatomy](part-2-rockwell/02-project-anatomy.md) | 3 | Named variables | A routine that did not run, then did |
| [03 Same idea, different spelling](part-2-rockwell/03-same-idea-different-spelling.md) | 4 | Labs 01, 02, 12 | Translation log with a Logix column; restart test |
| [04 Pump objects in Logix](part-2-rockwell/04-pump-objects-in-logix.md) | 4 | Lab 10 | One UDT, one AOI, two uses |
| [05 Download and online edits](part-2-rockwell/05-download-and-online-edits.md) | 3 | Lab 05 | Your "before I download" procedure; emulator only |
| [06 Reading existing programs](part-2-rockwell/06-reading-existing-programs.md) | 4, then ongoing | Module 06 | A narrative for one real pump and one alarm |
| [07 HMI tied to tags](part-2-rockwell/07-hmi-tied-to-tags.md) | 3 | Lab 11 | Screen sketch and tag list; running screen if software is available |
| [08 The sprint](part-2-rockwell/08-the-sprint.md) | 20–30 in one window | all of the above | The station running in the emulator; the write-up |

Read lessons 02 to 07 and fill in their paper sheets **before** any licence clock starts. The sprint is where they are practiced.

## Tier 4 — What no course teaches

Real field wiring, float chatter, transducer drift, commissioning a station that is pumping, and your employer's own standards and templates. These come from the floor and the site. The course ends by sending you to someone senior with a list of questions.

---

## How you are assessed

There are no grades in this repo. The assessment is the work product and the **AI Use Disclosure** at the end of each module: two sentences saying what the AI produced and one thing it could not determine that needed your judgment. If an instructor runs this as a course, the instructor reads the disclosures and the signed gates; those carry the grade. Use the [100-point rubric](labs/08-capstone.md) for a classroom assessment of Part 1.

A passing grade does not sign the review gates in `STATUS.md`. Those record whether an expert has checked the course itself. The decision point is the learner's own and is signed by nobody else.

## Pace

Designed to be done alongside a full-time job: Part 1 over roughly four to six months at five hours a week, then the Part 2 sprint as one blocked-out week or month. If you only have an hour a night, do one lab step a night and stop at the "Done when." Never skip the validation exercise to save time: it is the part that prepares you for the day the tools change.

The electrical-table and CAD branches (Modules 04 and 07) remain unverified until reviewed or run by the appropriate human; they do not block the rest.
