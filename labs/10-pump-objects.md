## Executive summary

Rebuild the duplex station around a **pump object**: one custom data type that holds a pump's status, and one reusable block of pump logic used twice. Then prove the rebuilt program behaves exactly like the original by running the same tests against both. This is the free version of the two ideas that make Studio 5000 feel different from older PLCs: Rockwell calls the data type a **UDT** and the reusable block an **AOI**. You learn the ideas here; [Part 2](../part-2-rockwell/04-pump-objects-in-logix.md) is only the Rockwell spelling. Time: 2–3 hours. Prerequisites: Labs 03 and 05.

What this lab does not do: it does not touch Studio 5000, and an IEC struct and function block are not identical to a Rockwell UDT and AOI. The differences are listed at the end.

## The idea

`labs/plc/station.st` handles ten loose bits: `p1_auto`, `p1_seal_fail`, `p1_overtemp`, and the same three again for pump 2. The rule "a pump is available when it is in Auto and has no seal failure and no overtemperature" is written twice, once per pump. That is fine for two pumps. It is how mistakes get in at four pumps, or when a third trip is added to one pump and forgotten on the other. The `ignore-health` fault you rejected in Lab 05 was exactly this kind of mistake.

Three tools fix it. Each has a plain meaning:

| Idea | In this lab (IEC) | Rockwell name | Plain meaning |
|---|---|---|---|
| Named tag | every variable in the file | tag | A name, not a memory address |
| Custom data type | `PumpStatus` struct | UDT (user-defined type) | A form with labelled blanks; every pump gets the same form |
| Reusable logic | `Pump` function block | AOI (add-on instruction) | The pump rule written once; each pump is a separate copy with its own memory |

Open `labs/plc/station_objects.st` and read it in this order:

1. `PumpStatus`: the form. Three blanks.
2. `PumpAvailable`: the availability rule from [SPEC R2](SPEC.md), written once.
3. `Pump`: takes a filled-in form and a run request, gives back `available` and `run`. It will never command a pump that is not available.
4. `Station`: gathers the ten wired bits into two forms, decides demand, lead and lag exactly as before, then asks each pump to run through its own `Pump` instance.

Notice that `Station` has the same inputs and outputs as before. The wiring did not change. Only the inside did. That is what lets the same tests judge both.

## Predict before you run

Write your answers in your notes first.

1. The rule for when pump 2 runs used to be two branches (`IF lead = 1 ... ELSE ...`). Now it is one line: run when there is demand **and** (it is the lead **or** pump 1 cannot run **or** the lag pump has been called). Check that line against [SPEC R4 and R5](SPEC.md) by hand for these four cases: lead 1 and both healthy; lead 1 and pump 1 tripped; lead 2; lead 1 with lag latched.
2. If someone deleted `AND available` from the `Pump` block, which test from Lab 03 would catch it?

## Run it

The agent can run these for you. Nothing here edits a source file.

```sh
python3 scripts/lab.py build --source labs/plc/station_objects.st --build-dir build/objects
python3 scripts/lab.py build --source labs/plc/station_objects.st --build-dir build/objects --apply
python3 scripts/lab.py station --build-dir build/objects
python3 scripts/lab.py equivalence --other build/objects
```

The first line is the dry run. The third runs the full Lab 03 station test against the rebuilt program and should end with the same `PASS station: ...` line. The fourth feeds one long random history of inputs to both compiled programs, scan by scan, and stops at the first scan where any output differs. It prints how many scans it ran and how often each output was on, so you can see the comparison was not empty.

Then give the comparison something to catch:

```sh
python3 scripts/lab.py build --mutant no-alternation --build-dir build/mutants/no-alternation --apply
python3 scripts/lab.py equivalence --other build/mutants/no-alternation
```

This should **fail** and show you the first differing scan. A comparison that cannot fail proves nothing.

## What the comparison does and does not mean

Two programs that agree on 20,000 random scans, the 1024 input images and every Lab 03 sequence are very likely the same program for this contract. It is not a proof. Random histories can miss a rare sequence, and both programs share one specification: if the specification is wrong, they are wrong together. Say "no difference found in the cases run," not "identical."

## Deliberate investigations

Work on copies in `scratch/`. Ask the agent to make the copy and build it with `--source`; you decide what the change should be.

1. **Add a blank to the form.** Add `low_oil : BOOL` to `PumpStatus` and make it block availability. How many lines changed? How many would have changed in `station.st`? (You cannot wire it to an input without changing the test bench, so leave it FALSE and confirm the tests still pass.)
2. **Break one instance.** In your copy, call `pump2` with `status := p1` by mistake. Predict which test fails first, then run it.
3. **Count the copies.** `pump1` and `pump2` are two instances of one block. What would go wrong if both pumps shared a single instance? (Think about what a block with memory, such as a timer, remembers.)
4. **Design the bigger form.** On paper only: a real pump record usually has run command, run feedback, fault, run hours and alarm. Sketch that type for your kind of station. Which blanks are inputs from the field, which are outputs to the field, and which are worked out by the logic? Keep this sheet; Part 2 lesson 04 starts from it.

## Agent prompt

> Read AGENTS.md and labs/SPEC.md. Compare labs/plc/station.st with labs/plc/station_objects.st. For each requirement R2 to R7, quote the sentence, then point to the lines in each file that implement it. Tell me any place where the two files could behave differently, with a concrete input sequence I can run, or say you found none. Run scripts/lab.py equivalence --other build/objects and report the counts it prints. Do not edit either file. Say what you ran and what you only read.

## How this differs from the Rockwell versions

Hold these loosely until Part 2; nobody on this course has checked them in Studio 5000.

- An IEC file can also define a plain **function** (`PumpAvailable`), which has no memory. Logix has no user functions in the same sense; an AOI does both jobs.
- An AOI's logic can be ladder, function block or Structured Text. Here it is Structured Text only.
- Studio 5000 limits what you can change while connected to a running controller, and AOIs and UDTs are among the stricter cases. An IEC text file has no such idea.
- A Rockwell tag keeps its value in the controller in ways that differ from an IEC variable. [SPEC R7](SPEC.md) (cold restart) is the requirement to re-read when you get there.

## Assessment

Submit: your four hand-checked cases from "Predict"; the output of the station test and both equivalence runs; one investigation with its diff and result; and your pump record sketch. Explain in two sentences why agreeing outputs are evidence and not proof. Stop for the +1's review. Passing software tests does not sign G2 or G4.
