## Executive summary

Rebuild the duplex lift station by hand, in ladder, in a second free tool: Rockwell's Connected Components Workbench (CCW) with its Micro800 simulator. Keep a translation log of what carried over unchanged and what you had to rewrite. What carries over is concept. What you rewrite is vendor quirk. That log is the most useful thing you will take into Part 2, and how the work feels is the best evidence you will get about whether you want this job. Time: 6–10 hours over several sittings. Prerequisites: Labs 03 and 10.

**Written, not run.** Nobody working on this course has installed CCW or done this lab. The steps describe what to build and what to check, not which menu to click, because menus change and the author could not verify them. Where the tool behaves differently from this page, the tool is right; record it in [feedback](../feedback/README.md). CCW is Windows software.

## Why a second platform, and why by hand

Up to now the agent could run everything for you. This lab is different on purpose. A ladder editor is a drawing program, and you learn it with your own hands. The agent's job here is to explain, quiz and review. It does not build.

You already know what the station must do: [SPEC.md](SPEC.md) R1 to R7. You already have a correct version to compare against. So every difficulty in this lab is about the tool, which is the thing you are here to learn.

## Before you start

1. Read [free PLC software](../reference/free-plc-software.md), the CCW section.
2. Install Connected Components Workbench Standard Edition from Rockwell, following [SETUP-FREE-SOFTWARE.md](../SETUP-FREE-SOFTWARE.md). It is free. Do not pay for the Developer Edition for this lab. The free simulator stops running after a short time; restart it and download again when it does.
3. Find Rockwell's own CCW getting-started tutorial and do the first one. Budget an hour. Stop when you can make one rung turn a simulated output on.
4. Start your translation log: a copy of [the template below](#translation-log) in `scratch/translation-log.md`.

## Build in five passes

Each pass ends with something you can see working in the simulator. Do not start the next pass until the current one does what the SPEC says.

### Pass 1 — one pump, start and stop

Rebuild the Lab 01 starter: a seal-in rung. Name every variable; do not use bare addresses. Check it against the truth table you wrote in Lab 01.

Log: how does CCW spell a contact, a coil, a latch? Where do variable names live?

### Pass 2 — the timer

Rebuild the Lab 02 on-delay timer. Find the timer's pins (the paper said IN, PT, Q and ET). Check the boundary: is the output still off just before the preset and on at it?

Log: where does the timer keep its elapsed time? Can you watch it count?

### Pass 3 — demand and alternation

Four float inputs, the demand latch (R3), and the lead selection that swaps after each valid drained cycle. Run the eight scans of [cycle.json](scenarios/cycle.json) by toggling inputs in the simulator and compare with `build/reference/cycle.csv` from Lab 03.

Log: how did you detect "demand just ended"? In Structured Text it was `previous_demand AND NOT demand`. What is the ladder way in this tool?

### Pass 4 — two pumps, faults, lag

Availability (R2), fallback (R4), the five-second lag timer and latch (R5), and the three alarms (R6). If CCW lets you make your own function block, build the `Pump` block from Lab 10 and use it twice. If you cannot work out how, build it flat and write down what stopped you.

Check every row of your Lab 03 requirement-to-test matrix by hand in the simulator.

### Pass 5 — the two things the SPEC left out

The course's own contract has no alarm acknowledgement and no run feedback. Both are normal in a real station, and both need a human decision first. Decide, write the sentence, then build:

- **Alarm latch, acknowledge, reset.** A high-level alarm that stays on after the level drops until someone acknowledges it. Decide: does acknowledge clear it while the level is still high?
- **Run-feedback check.** Add one input per pump meaning "the starter pulled in." If a pump is commanded and feedback has not arrived after a time you choose, raise a fail-to-start alarm and treat that pump as unavailable. Decide: what clears it?

These are your requirements now. Write them in the same quoted style as the SPEC before you draw a rung.

## The test you write yourself

Before Pass 4, write a list of at least twelve test cases in plain words: starting state, what you change, what should happen. Include at least three you expect might break your program. After Pass 5, run all of them. A test list you wrote yourself, used to break your own program, is one of the four checks at the [decision point](../part-2-rockwell/00-decision-point.md).

## Translation log

Copy this table. Fill a row every time something makes you stop and look it up.

| What I wanted | How Structured Text said it | How CCW says it | Concept or quirk? |
|---|---|---|---|
| A pump runs while demand is on | `p1_run := demand AND ...` | | |
| Remember demand between scans | a variable that keeps its value | | |
| Five-second delay | `TON` with `IN`, `PT`, `Q` | | |
| Detect the end of a cycle | `previous_demand AND NOT demand` | | |
| Group one pump's signals | `PumpStatus` struct | | |
| Reuse the pump rule | `Pump` function block, two instances | | |

"Concept" means the idea was the same and only the spelling changed. "Quirk" means the tool forced a different approach.

## How to use the agent here

Use it for:

- **Explaining a term or an error message** you paste in. You can check the explanation against what the tool does.
- **Quizzing you.** "Ask me five questions about my timer rung and do not tell me the answers until I reply."
- **Reviewing your test list** for missing cases against the SPEC.

Do not use it for:

- **Telling you where a menu is.** It will answer confidently from an older version. Use Rockwell's own help.
- **Writing your Pass 5 requirements.** What clears a fail-to-start alarm is a decision about a real station.
- **Deciding whether you enjoyed this.** Only you know.

> I am rebuilding a duplex lift station controller in ladder in Connected Components Workbench as a learning exercise. Here is the specification I am working from: [PASTE labs/SPEC.md R2 to R6]. Here are my twelve test cases: [PASTE]. Do not write any ladder. Tell me which requirement sentences have no test case, and which of my cases test the same thing twice. Then ask me three questions about cases where two things change in the same scan.

## Optional second rebuild

If you want one more comparison, do Passes 1 to 4 again in CODESYS, which has full structs and function blocks. The second translation log will be shorter than the first. That shrinking is the point.

## Assessment

Submit: your translation log with at least fifteen rows; your Pass 5 requirement sentences; your test list with a result for every case and the cases that found a fault; and one paragraph answering honestly, "Did I want to keep going at the end of a session?" Add an AI Use Disclosure: two sentences on what the AI did and one thing it could not determine.

Record anything on this page that did not match the tool in [feedback](../feedback/README.md). Stop for the +1's review.
