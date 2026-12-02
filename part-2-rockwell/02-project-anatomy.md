# 02 — Project anatomy

## Executive summary

**What you learn.** How a Studio 5000 project is laid out: the controller, its tasks, programs and routines; where tags live and who can see them; and the I/O tree where hardware is configured. This is the part of Rockwell that has no free equivalent, because it is about Rockwell's own filing system.

**Why it matters.** When you open someone else's program, you are lost until you know where things are kept. An hour with this map saves days.

**Starts from.** Part 1 gave you named variables and one block of logic per job. Logix adds a filing cabinet around them.

**UNVERIFIED.** Written from general knowledge, not from a running copy of Studio 5000. Names of windows and menus change between versions. Time: about 3 hours.

---

## The idea

### One project, one controller, one file

A Logix project is a single file (extension `.ACD`) for one controller. Open it and the left-hand tree, the **Controller Organizer**, shows everything in it. Roughly, top to bottom:

| In the tree | What it holds | Part 1 equivalent |
|---|---|---|
| Controller, with **Controller Tags** | Tags every program can see | Global variables |
| **Tasks** | When logic runs | The scan |
| Programs inside tasks | A group of routines with its own tags | One `.st` file |
| Routines inside programs | The logic itself: ladder, Structured Text, function block | One function block body |
| **Add-On Instructions** | Your reusable blocks | `Pump` function block |
| **Data Types** | Your custom types, plus Rockwell's | `PumpStatus` struct |
| **I/O Configuration** | The hardware: chassis, cards, network devices | Nothing. Part 1 had no hardware |

### Tasks, programs, routines

A **task** decides *when*. The common kinds are continuous (runs over and over as fast as it can), periodic (runs every so many milliseconds) and event (runs when something happens). A small lift station panel often has one continuous task and perhaps one periodic task for anything that depends on steady timing, such as a PID loop.

A **program** is a folder of routines with its own private tags. A **routine** is where the rungs are. One routine in each program is the main routine. **Other routines run only if something calls them** (the instruction is JSR, jump to subroutine). A routine nobody calls never runs. This catches everyone once.

### Tag scope

- **Controller-scoped** tags are visible to every program and to the HMI.
- **Program-scoped** tags are visible only inside their program.

A reasonable habit: I/O and anything an HMI reads goes at controller scope; working bits stay in the program. Your employer's standard may say otherwise, and the standard wins.

### Hardware tags and aliases

Adding a card in the I/O tree creates tags for it automatically, with names built from where the card sits, along the lines of `Local:1:I.Data.3` (local chassis, slot 1, input, point 3). Nobody wants to read rungs full of those. Two common fixes:

- An **alias tag**: a readable name such as `P1_Seal_Fail` that points at the hardware tag.
- **Mapping routines**: one routine copies every input into a readable tag at the top of the scan, and one copies outputs at the bottom.

Shops pick one and stick to it. Which one your employer uses is among the first things to look for in lesson 06.

### Version matching

The major version of Studio 5000 must match the major firmware revision of the controller. A shop that services panels built over fifteen years has many versions installed side by side. Before you open a file, find out which version it was made in.

---

## Before you open the software

Fill this in on paper, from your Lab 10 and Lab 11 work:

1. List every variable in your lift station. Mark each: read from the field, written to the field, shown on a screen, or internal.
2. Sort them into "controller scope" and "program scope" using the habit above. Which ones were you unsure about?
3. Sketch the routines you would make. One big one? One per pump? One for alarms? Which one calls the others?
4. Write the card list for the station: how many digital inputs, digital outputs, analog inputs. Your I/O list from Module 03 already has this.

## In the software

1. Make a new project for a CompactLogix or ControlLogix controller that your emulator supports (lesson 01).
2. Find every row of the table above in the tree.
3. Add one digital input card and one digital output card in the I/O tree. Find the tags it created.
4. Make an alias for one input and one output.
5. Make a second routine. Put one rung in it. Confirm it does **not** run. Add the call from the main routine. Confirm it does.
6. Make one tag at controller scope and one at program scope. From a second program, try to use each.

## Using the agent

- **Use it** to explain a term in Rockwell's help that you paste in, and to check your scope sorting from the paper exercise against a rule you give it.
- **Do not use it** to tell you where a menu is in your version, or what your employer's tag standard is. It will invent both.

## Done when

- You can point to where tags, logic, reusable blocks, types and hardware live, without hunting.
- You made a routine that did not run and then made it run.
- You can say in one sentence each what controller scope and program scope mean, and which your alarm tags should be.
- Anything on this page that did not match the software is written in [feedback](../feedback/README.md).
