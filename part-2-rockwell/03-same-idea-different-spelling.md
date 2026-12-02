# 03 — Same idea, different spelling

## Executive summary

**What you learn.** The Rockwell names for instructions you already understand: contacts and coils, latches, one-shots, timers, counters, compares, math, scaling and PID. Plus the handful of places where Logix does not just spell it differently but *behaves* differently.

**Why it matters.** This is the heart of the claim the course is built on: concepts transfer, syntax does not. Here you test that claim against your own translation log.

**Starts from.** Labs 01, 02 and 12, and the translation log from Lab 11.

**UNVERIFIED.** Written from general knowledge, not checked in Studio 5000. The table is a study aid, not a reference. Rockwell's own instruction help is the reference. Time: about 4 hours.

---

## The idea

### The spelling table

| Idea | Part 1 (IEC) | Logix ladder | What to watch |
|---|---|---|---|
| Normally-open contact | `a` | XIC (examine if closed) | |
| Normally-closed contact | `NOT a` | XIO (examine if open) | |
| Coil | `out := ...` | OTE (output energize) | Two OTEs on one tag fight each other: the double coil from Module 06 |
| Latch and unlatch | set and reset a variable | OTL and OTU | A latched bit stays latched through a power cycle |
| Rising edge | `R_TRIG` | ONS (one-shot), with a storage bit you supply | You must give each one-shot its own storage bit |
| On-delay timer | `TON` block: `IN`, `PT`, `Q`, `ET` | TON instruction on a tag of type TIMER: `.PRE`, `.ACC`, `.EN`, `.TT`, `.DN` | Preset is in milliseconds. `.DN` is the "done" bit you used as `Q` |
| Up counter | `CTU` block | CTU on a COUNTER tag: `.PRE`, `.ACC`, `.DN`; RES resets it | |
| Compare | `>=`, `<`, `=` | GEQ, LES, EQU and relatives | |
| Math | an expression | ADD, SUB, MUL, DIV, or CPT for a whole expression | |
| Move a value | `:=` | MOV | |
| Analog scaling | your formula from Lab 12 | Often set up on the analog card itself in the I/O tree; otherwise math or a shop-standard block | Ask what your employer does. There may be no single scaling instruction in ladder |
| PID | the loop from Lab 12 | PID in ladder, PIDE in function block | Usually belongs in a periodic task |
| Structured Text | IEC ST | Logix ST: similar statements, different timer and block calls | A dialect. Your `.st` files will not paste in unchanged |

The timer row is the one to study. In Part 1 the timer was a block with pins. In Logix the timer *is a tag*, and its bits are members of that tag: `Lag_Delay.DN`, `Lag_Delay.ACC`. Once that clicks, counters and most other Rockwell structures read the same way.

### Three places where the behaviour differs

These are the ones worth a test each in the emulator. Do not take this page's word for them.

1. **What survives a restart.** In the course's contract, [SPEC R7](../labs/SPEC.md) says a cold reset clears everything. Logix tags generally keep their values through a power cycle; ordinary coils and timers are cleared by a start-up pass, latched bits and plain stored values are not. So "which pump is lead after a power failure" and "is the lag latch still set" have different answers in Logix than in the Part 1 test bench, unless you write logic to make them the same. Decide what the station *should* do, then test what yours does.
2. **When outputs change.** Part 1's test bench read all inputs, ran the logic once, then showed outputs. A Logix controller updates I/O on its own schedule, not strictly at the ends of the scan. An input can change partway through your logic. That is why mapping inputs to internal tags once, at the top, is a common habit.
3. **Timers time by the clock, but act by the scan.** As in Lab 02, a timer can only be *noticed* done when its rung is scanned. If a routine is not called, its timers stop being updated.

---

## Before you open the software

Take your Lab 11 translation log. Add a fourth column, "Logix", and fill it from the table above for every row. Mark each row:

- **Same**: only the name changed.
- **Different shape**: the idea is the same but you would build it differently (the timer as a tag is the main one).
- **Do not know**: this page does not tell you. These are your questions for the sprint.

Then write your prediction for each of the three behaviour differences: for *your* lift station, what will happen to the lead selection and the lag latch after a power cycle?

## In the software

1. Rebuild the Lab 01 seal-in rung. One rung.
2. Rebuild the Lab 02 timer. Watch `.ACC` count and `.TT` and `.DN` change. Find the boundary: is `.DN` off just before the preset and on at it?
3. Build a one-shot and a counter. Reset the counter.
4. Build the Lab 12 scaling with math. Then find out how the emulator's analog card can be set to scale for you.
5. Test difference 1: latch a bit with OTL, set a plain coil, start a timer. Switch the emulated controller to program mode and back to run, and separately restart the emulator. Record what each of the three did. Compare with your prediction.

## Using the agent

- **Use it** to turn one of your Structured Text files into a *draft* ladder description you then check rung by rung, and to explain any instruction name you meet in Rockwell's help.
- **Do not use it** as the authority on what a Logix instruction does at a boundary or on a restart. It will answer fluently and may be wrong. The emulator is the authority.

> Here is a Structured Text function block I wrote and tested: [PASTE labs/plc/station.st]. I am learning to rebuild it in Logix ladder. Do not write a program. For each statement, name the Logix ladder instructions I would most likely use and say whether the idea is the same or shaped differently. Where you are not certain how Logix behaves, say "check in the emulator" instead of guessing.

## Done when

- Your translation log has a Logix column with every row marked.
- You ran the restart test and wrote down what happened to the latched bit, the coil and the timer.
- You can explain what `.EN`, `.TT` and `.DN` mean using your own lag timer as the example.
- Corrections to the table are in [feedback](../feedback/README.md).
