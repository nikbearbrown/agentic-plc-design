# 04 — Pump objects in Logix

## Executive summary

**What you learn.** How to build the pump object from Lab 10 the Rockwell way: a User-Defined Type (UDT) for the pump's data and an Add-On Instruction (AOI) for the pump's logic, used once per pump.

**Why it matters.** UDTs and AOIs are how modern Logix programs are organized, and reading them is most of reading a current program. If you already think in pump objects, the Rockwell versions take days to pick up, not months.

**Starts from.** [Lab 10](../labs/10-pump-objects.md) and the pump record you sketched there.

**UNVERIFIED.** Written from general knowledge, not built in Studio 5000. Time: about 4 hours.

---

## The idea

| Lab 10 | Logix | Same? |
|---|---|---|
| `PumpStatus` struct | UDT | Same idea. A named list of members, each with a type |
| `p1, p2 : PumpStatus` | two tags of that UDT | Same |
| `Pump` function block | AOI | Same idea, more ceremony |
| `pump1, pump2 : Pump` | two tags of the AOI's type, one per use | Same. Each use needs its own tag, for the same reason each pump needed its own instance |
| `PumpAvailable` function | no direct equivalent | Fold it into the AOI |

### What an AOI adds

An AOI has **parameters** and **local tags**. Parameters are the pins: Input, Output, or InOut (a whole tag passed in, such as a UDT). Local tags are the block's private memory. Once made, the AOI shows up in ladder as a single box, like a built-in instruction.

Two properties matter in practice:

- **An AOI is written once and trusted everywhere.** A mistake inside it is a mistake in every pump. That is the argument for testing it hard, and you already know how.
- **AOIs and UDTs are awkward to change on a running controller.** Changing the definition generally means a download, which stops the process. So shops design them carefully up front and change them rarely. Check what your version allows before you rely on this either way.

### Your shop probably already has one

Most integrators have a standard motor or pump AOI with far more in it than this lesson: hand/off/auto, run feedback, fail to start, run hours, start counts, alarm bits, HMI interface. Building a small one teaches you to read the big one. It does not replace it.

---

## Before you open the software

From your Lab 10 sketch of the bigger pump record, write the UDT on paper. For each member: name, type, and who writes it (field, logic, or operator screen).

Then write the AOI on paper as a box: pins on the left, pins on the right, and inside it the rules in plain sentences. Include from Lab 11 Pass 5:

- available = auto and no seal fail and no overtemp and no fail-to-start
- run = run request and available
- fail to start = commanded, and no feedback after a set time, until reset

Mark which pieces need memory (the timer does; the availability rule does not).

## In the software

1. Create the UDT. Make two tags of it, one per pump.
2. Create the AOI with your parameters. Write its logic in ladder.
3. Use it twice in a routine, each with its own tag.
4. Test it the way Lab 10 did: the cases you hand-checked, then deliberately swap one pump's data into the other's call and confirm a test catches it.
5. Try to edit the AOI while online with the emulator. Record exactly what the software lets you do and what it refuses.
6. Rebuild the station's selection logic (demand, lead, lag) around the two AOI calls.

## Using the agent

- **Use it** to review your paper AOI against your requirement sentences before you build it, and to generate test cases for the fail-to-start rule that you then prune.
- **Do not use it** to design your employer's pump AOI, or to decide what resets a fail-to-start alarm. The first already exists; the second is an operating decision.

> Here are my requirement sentences for a pump block: [PASTE]. Here is my design as inputs, outputs, internal memory and rules: [PASTE]. Do not rewrite it. List any requirement sentence with no rule, any rule with no requirement sentence, and three input sequences where two things change at once that I should test.

## Done when

- One UDT, one AOI, two uses, and the station logic running on them in the emulator.
- Your Lab 03 test cases pass by hand against it, and you wrote down any that needed changing because Logix behaves differently (see lesson 03, restart).
- You recorded what the software allowed and refused when editing the AOI online.
- You can open the AOI's logic from a rung where it is used.
