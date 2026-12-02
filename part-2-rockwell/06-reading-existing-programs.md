# 06 — Reading existing programs

## Executive summary

**What you learn.** How to open a real Logix program someone else wrote and find your way around it: its structure, its tag standard, its reusable blocks, and how one pump is controlled from input to output.

**Why it matters.** This is the most valuable thing on the whole Tier 3 list. Most of the job is changing and troubleshooting programs that already exist, written to your employer's standard. And it may cost nothing: only Studio 5000 opens Rockwell project files, but your employer already owns Studio 5000.

**Starts from.** [Module 06](../modules/06-logic-you-can-read.md), where you ran a read-only checker against a made-up export, and every "explain this to me" exercise in Part 1.

**The first step is a question, not a lesson.** Ask your employer whether you may study past job programs on a company machine. Ask before buying anything.

**UNVERIFIED.** Written from general knowledge. Time: about 4 hours to start, then as much as you can get.

---

## The ask

Something like: *"I'm working through a PLC course on my own time. Could I sit at a machine with Studio 5000 for an afternoon and read through a couple of our finished lift station programs? Read only. I won't connect to anything."*

What to settle before you start:

- **Which programs.** Finished, typical, ideally two stations of the same kind built a few years apart.
- **Where they stay.** On the company machine unless you are told otherwise.
- **What may leave.** Assume nothing. Customer programs are company and customer property. Do not copy files home, do not paste rungs into a chat model, and do not export anything for an AI tool unless company policy says in writing that you may ([AGENTS.md](../AGENTS.md) rule 7).
- **Offline only.** You are opening files. You are not connecting to a controller.

If the answer is no, this lesson waits. Use the sample projects that install with Studio 5000 during your sprint instead, and ask again later.

---

## How to read a program you did not write

Work in this order. Take notes on paper.

### 1. The map (30 minutes)

Using lesson 02, list: the controller type and software version; the tasks and what kind each is; the programs; the routines in each, and which one calls which. Draw it as a tree. Do not read a single rung yet.

### 2. The standard (30 minutes)

- How are tags named? Find the pattern for a pump, a float, an alarm.
- How does field I/O reach the logic: aliases, or mapping routines?
- Which reusable blocks (AOIs) and custom types (UDTs) exist? Just the list and a guess at what each is for.

You are reverse-engineering the house style. Lesson 03's "do not know" rows and lesson 04's "your shop probably already has one" get answered here.

### 3. One pump, end to end (1–2 hours)

Pick pump 1's run output. Use cross-reference (the feature that lists everywhere a tag is used) and walk backwards: what turns it on, what can block it, where each of those comes from, until you reach field inputs. Write it as sentences, the way you wrote a control narrative in Module 01.

Then compare your sentences with [SPEC.md](../labs/SPEC.md) R2 to R6. What does the real program do that the course's contract does not? That list is the gap between a teaching example and a station.

### 4. One alarm, end to end (30 minutes)

Same walk for the high-level alarm: what sets it, what holds it, what clears it, and where it leaves for the screen or the dialer.

### 5. Compare two jobs (1 hour)

Open the second station. What is identical? That is the template, the 90 percent from Module 02. What differs? That is the 10 percent.

---

## Using the agent, within policy

On a **company machine with company files**, the default is no AI unless your employer says otherwise.

Where policy does allow it, or on the made-up sample in this course:

- **Use it** to explain a rung you have copied out by hand with tag names changed, or to explain a Rockwell instruction you have not met.
- **Use the course's read-only checker** on an export *if* you are allowed to export: `python3 project/tools/apd.py l5x <variant> <file.L5X>`. It runs on your computer, sends nothing anywhere, and cannot write to a controller. Module 06 covers what its findings do and do not mean.
- **Do not** paste customer logic into a chat window, and do not ask an agent what a program "should" do. Your narrative from step 3 is the test of understanding; the agent's summary is not.

## Done when

- You asked, and you know the answer and the conditions.
- For one real program (or a Rockwell sample): a structure tree, the naming pattern, the list of AOIs and UDTs, and a written narrative for one pump and one alarm.
- A list of at least five things the real program does that the course's contract does not.
- A list of questions for someone senior. Bring it to them. That conversation is Tier 4 starting.
