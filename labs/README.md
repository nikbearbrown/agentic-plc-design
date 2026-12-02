## Executive summary

These are the thirteen labs of Part 1, the free-software half of Agentic PLC Design. Labs 00 to 10 are executable on the course's own open-source compiler: real Structured Text compilation, native scan execution, deterministic plant traces, deliberately faulty programs, repairs, assessments, a capstone, and the station rebuilt around a pump object. Labs 11 and 12 are done by hand in free vendor software (Connected Components Workbench and Do-more Designer) and have **not** been run by the author. All equipment is simulated. No lab needs a paid service. After the labs comes the [decision point](../part-2-rockwell/00-decision-point.md), and only then [Part 2](../part-2-rockwell/README.md), the Rockwell environment.

## Start and pace

Begin with [00 Setup](00-setup.md). [SYLLABUS.md](../SYLLABUS.md) gives the order that interleaves these labs with the design modules; the table below is in lab-number order. Read the [synthetic specification](SPEC.md) before interpreting station behavior. The agent can execute the commands for you. A learner stops at each module's review point; an author or instructor may run the full regression suite without pretending to sign engineering gates.

| Lab | What you produce | Approximate hours | Original module connection |
|---|---|---:|---|
| [00 Setup](00-setup.md) | Official source build, tool versions, native executable receipt | 1 | 00, 12 |
| [01 Scan and state](01-scan-and-state.md) | Truth table and start/stop latch trace | 1–1.5 | 05, 06 |
| [02 Timers and edges](02-timers-and-edges.md) | R_TRIG, CTU, TON boundary evidence | 1.5 | 05, 06 |
| [03 Duplex contract](03-duplex-contract.md) | Requirement-to-test matrix, fault and restart cases | 2–3 | 01, 05, 06 |
| [04 Closed-loop plant](04-closed-loop-plant.md) | Offline trace viewer and failure experiments | 2–3 | 09 |
| [05 Break, test, repair](05-break-test-repair.md) | Three rejected compiled mutations, one repaired copy | 2–3 | 10 |
| [06 Two oracles](06-two-oracles.md) | Actual legacy Python/ST discrepancy report | 1.5 | 05, 06 |
| [07 Agent evidence](07-agent-evidence.md) | Review packet and independent learner handoff | 2 | 08, 10 |
| [08 Capstone](08-capstone.md) | Synthetic end-to-end submission, rubric | 4–6 | 11 |
| [09 Drawing edits (ezdxf)](09-drawing-edits-ezdxf.md) | Plan, copy-only apply and verification of title-block, rating and wire-label edits on a synthetic DXF; device extract cross-checked against the design | 2 | 03, 04 |
| [10 Pump objects](10-pump-objects.md) | The station rebuilt around a custom data type and a reusable block; same tests pass; equivalence runs against the original | 2–3 | 06; Part 2 lesson 04 |
| [11 Second platform](11-second-platform.md) | The station rebuilt by hand in ladder in Connected Components Workbench; translation log; your own test list. **Written, not run** | 6–10 | 06; decision point |
| [12 Analog level and PID](12-analog-level-and-pid.md) | 4–20 mA scaling by hand and in Do-more's simulator; setpoints replace floats; a first PID loop. **Written, not run** (the arithmetic check is tested) | 4–6 | 02, 06 |

## What actually executes

```text
ST source --MatIEC--> generated C --LLVM/host C compiler--> native executable
Python test driver --stdin scan images--> native C harness --stdout--> actual output CSV
Python toy plant <--> that same native controller
```

MatIEC is a real IEC language compiler. The course harness invokes compiled function blocks with simulated time. It is **not** the OpenPLC or Beremiz runtime and has no fieldbus, device drivers, hard-real-time scheduler, watchdog, retained memory or certified safety functions. The Python plant and old Python oracle are pedagogical simulations. The browser viewer only replays CSV evidence.

## Navigation and evidence

- [What transfers: the four tiers](../reference/what-transfers.md) and [free PLC software](../reference/free-plc-software.md)
- [Installing the free vendor software for Labs 11 and 12](../SETUP-FREE-SOFTWARE.md)
- [Toolchain sources and licenses](../reference/open-source-toolchain.md)
- [Verification ledger](VERIFICATION.md): actual execution, known warnings, platform limits
- [Independent learner report](LEARNER-REPORT.md): fresh-reader findings and repairs
- [Solutions and reference answers](solutions/README.md): read after predictions
- [BearBrown PLC workflow inventory](../reference/bearbrown-plc-inventory.md)
- [Machine-readable manifest](manifest.json): content IDs, paths, prerequisites, execution kind and status

The reference implementations are `labs/plc/foundations.st`, `labs/plc/station.st`, `labs/plc/station_objects.st` (Lab 10), `labs/runtime/harness.c` and `scripts/lab.py` at repository root. `scenarios/` contains hand-specified JSON expected values. `evidence/` stores selected real outputs; complete generated builds stay in ignored `build/`.

Labs 11 and 12 run in vendor software outside this repository; the course cannot check them for you, which is why each has a test list you write and run yourself. No commercial CAD tool is required for this spine. The original DraftSight exercise remains an optional, written-not-run branch of the wider course. No electrical-code adoption or verification is implied by executing software tests.
