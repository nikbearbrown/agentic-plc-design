# Part 2 — The Rockwell environment

## Executive summary

**What this is.** The second half of the course: eight lessons that translate what you learned on free software in Part 1 into Rockwell's Studio 5000. It covers what only Studio 5000 can teach: how a Logix project is organized, how hardware is configured, Rockwell's instruction spellings, UDTs and AOIs, downloading and online edits, reading existing programs, and HMIs tied to tags. It ends with a planned sprint that rebuilds the lift station in Studio 5000 inside one trial window.

**Who should start it.** Only someone who has passed the [decision point](00-decision-point.md) and decided to learn Rockwell specifically. If you have not decided, stay in Part 1. Nothing here is needed to understand PLC programming, and the free trial windows are wasted on basics.

**Why it is short.** Part 2 teaches no new control ideas. Every lesson starts from something you already built in Part 1 and shows the Rockwell way of writing it. It is translation.

**What this is not.** **Nobody working on this course has installed or run Studio 5000, Logix Echo or FactoryTalk View.** Every lesson here was written from general knowledge of the Rockwell environment and is marked UNVERIFIED. It tells you what to find and what to check, not which button to press. Where the software disagrees with a lesson, the software is right; record it in [feedback](../feedback/README.md). Gate G8 in [STATUS.md](../STATUS.md) stays unsigned until someone who works in Studio 5000 has corrected these pages.

---

## The lessons

| # | Lesson | Starts from (Part 1) | Hours |
|---|---|---|---:|
| 00 | [The decision point](00-decision-point.md) | Labs 10–12, Lab 08 | 1 |
| 01 | [Getting Studio 5000 time](01-getting-studio-5000-time.md) | [What transfers](../reference/what-transfers.md) | 2 + install |
| 02 | [Project anatomy](02-project-anatomy.md) | Named variables everywhere | 3 |
| 03 | [Same idea, different spelling](03-same-idea-different-spelling.md) | Labs 01, 02, 12; your translation log | 4 |
| 04 | [Pump objects in Logix](04-pump-objects-in-logix.md) | Lab 10 | 4 |
| 05 | [Download and online edits](05-download-and-online-edits.md) | Lab 05 (copy-only repair) | 3 |
| 06 | [Reading existing programs](06-reading-existing-programs.md) | Module 06 (L5X check) | 4, then ongoing |
| 07 | [HMI tied to tags](07-hmi-tied-to-tags.md) | Lab 11 Pass 5 (alarms) | 3 |
| 08 | [The sprint](08-the-sprint.md) | Everything | 20–30 in one window |

Lessons 00, 01 and the reading half of 06 need no licence clock running. Do them first. Lessons 02 to 05 and 07 can be read ahead of time and are *practiced* inside the sprint.

## The order that protects your trial window

1. Decide ([00](00-decision-point.md)).
2. Ask your employer about a company machine and past job programs ([01](01-getting-studio-5000-time.md), [06](06-reading-existing-programs.md)). If the answer is yes, you may never need a trial.
3. Read lessons 02 to 07 with no software open. Fill in the "before you open the software" sheet in each.
4. Only then install and start the clock ([08](08-the-sprint.md)).

## The rule that does not change

[AGENTS.md](../AGENTS.md) rule 1 applies to you and to any agent: nothing in this course connects to, downloads to, or forces I/O on a real controller. Every download and online edit in Part 2 is to an **emulator** on your own computer. The first time you go online with a real controller should be at work, with someone who answers for that station standing next to you.
