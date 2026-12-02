# 05 — Download and online edits

## Executive summary

**What you learn.** How a program gets from your computer into a controller (download), how it comes back (upload), what "going online" means, and how Studio 5000 lets you change logic while the controller is running. All of it against an emulator on your own computer.

**Why it matters.** This is the workflow of the job, and it is the part with physical consequences. A download stops the controller. An online edit changes a running process. You learn the motions here where nothing is connected to a pump.

**Starts from.** [Lab 05](../labs/05-break-test-repair.md): work on a copy, change one thing, prove it, keep the record.

**UNVERIFIED.** Written from general knowledge, not run. Time: about 3 hours.

**The rule.** Emulator only. Nothing in this course downloads to or edits a real controller ([AGENTS.md](../AGENTS.md) rule 1). The first time you do either on a real station should be at work, beside the person who answers for it.

---

## The idea

### Four words

| Word | Direction | What it does |
|---|---|---|
| **Download** | computer → controller | Replaces the controller's program with yours. The controller stops running logic while it happens |
| **Upload** | controller → computer | Copies the controller's program to your computer |
| **Go online** | both | Your screen now shows the live controller: rungs light up, values change |
| **Offline** | neither | You are editing a file. Nothing you do reaches the controller |

The question to ask before every download: *is the file on my computer the same as what is running, plus only the change I intend?* If you are not sure, you are about to overwrite someone's work. Shops handle this with a rule about where the master copy lives. Learn your employer's rule before you learn the button.

### Controller modes

A controller is in **Run** (logic executing, outputs live) or **Program** (logic stopped, outputs off or held), with remote versions of each that let software switch between them. On real hardware a key switch on the controller can forbid the change. The emulator has the same modes without the key.

### Online edits

Studio 5000 lets you change ladder while the controller runs. The general shape is: start an edit on a rung, which makes a pending copy; accept it into the controller alongside the original; test it, so the controller runs the new version while keeping the old; then either finalize it or back it out. The exact names of the steps are in the software.

What that means in practice:

- You can try a change and undo it without stopping the process. That is powerful, and it is how a wrong rung reaches a running pump.
- Not everything can be edited online. Reusable blocks and data types are restricted (lesson 04).
- An online edit that is tested and never finalized or cancelled leaves the program in an in-between state for the next person.

### What Part 1 already taught you about this

Lab 05 made you change a *copy*, run the tests, and keep the diff. An online edit is the same discipline with less safety net: say what you will change, change one thing, check it, record it, and know how you would undo it.

---

## Before you open the software

Write a one-page procedure for yourself, in your own words, titled "Before I download." It should answer:

1. How do I know which file is the master?
2. How do I know what is in the controller right now?
3. What will stop when I download, and who needs to know?
4. What is my way back if the new program is wrong?

Then write a second, shorter one: "Before I test an online edit."

These pages are the done-when for this lesson. Take them to work and ask someone senior to mark them up.

## In the software

Using the emulator from lesson 01:

1. Download your lesson 04 project. Note what the software warned you about.
2. Go online. Find the mode. Switch between program and run.
3. Change a value from your computer (a timer preset is a good one) and watch the effect.
4. Make an online edit: add a harmless rung. Go through every stage. Then do it again and cancel instead of finalizing.
5. Go offline, change the file, and go online again. Read what the software says about the mismatch. Do not click through it; write down the choices it offers and what each would do.
6. Upload into a new file. Compare it with your original. What came back, and what did not (comments, descriptions)?

## Using the agent

- **Use it** to review your two procedures for missing steps, and to explain a warning dialog whose text you paste in.
- **Do not use it** to decide whether a download is safe, and never let an agent operate the software that is online with a controller. An agent cannot see the station.

## Done when

- You have downloaded, gone online, edited online and finalized, edited online and cancelled, and uploaded, all against the emulator.
- You wrote down the choices the software offers on a mismatch and what each does.
- Your two procedures exist on paper.
- Anything on this page that did not match the software is in [feedback](../feedback/README.md).
