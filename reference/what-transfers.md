# What transfers: the four tiers

## Executive summary

**What this is.** The map the whole course is organized around. It sorts everything a PLC programmer for water and wastewater needs into four tiers by one question: *can you learn it without paying for Rockwell software?*

**The answer.** Almost all of the concepts, and nearly all of the control strategy for a lift station, can be learned for free. What is not free is fluency in Rockwell's own environment: how Studio 5000 organizes, configures and edits a project. That part is translation, not new ideas.

**What the course does with it.** Part 1 teaches Tiers 1 and 2 on free software. Then there is a [decision point](../part-2-rockwell/00-decision-point.md). Part 2 teaches Tier 3, the Rockwell environment, and is only worth starting once you have decided to learn Rockwell specifically. Tier 4 cannot be taught by any course.

**What this is not.** Trial lengths and licence terms below come from the sources at the end, read on 2026-12-01. They change. Nobody working on this course has installed Studio 5000, Logix Echo or any of the free vendor tools. Confirm current terms with a Rockwell distributor before you plan around them.

---

## The one distinction

**Concepts transfer. Syntax does not.**

A timer is a timer everywhere. In Connected Components Workbench it is an IEC function block with IN, PT, Q and ET pins. In Studio 5000 it is a TON instruction writing to a TIMER tag with .EN, .TT and .DN bits. Same idea, different spelling. Learning the idea is free. Learning the spelling is where the money starts.

## Tier 1: fully learnable for free

| Concept | Where in this course | Free tool | Transfers to Studio 5000? |
|---|---|---|---|
| Contacts, coils, seal-in circuits, latch and unlatch | [Lab 01](../labs/01-scan-and-state.md) | Any (CCW first) | Fully |
| Timers and counters | [Lab 02](../labs/02-timers-and-edges.md) | Any | Concept fully; instruction format differs |
| Comparisons, math, data moves | [Lab 12](../labs/12-analog-level-and-pid.md) | Any | Fully |
| Sequencing and state machines | [Lab 03](../labs/03-duplex-contract.md) | Any | Fully |
| Alarm logic: latch, acknowledge, reset | [Lab 03](../labs/03-duplex-contract.md), [Lab 11](../labs/11-second-platform.md) | Any | Fully |
| Lead/lag pump alternation | [Lab 03](../labs/03-duplex-contract.md) | Any | Fully. It is logic, not vendor |
| Analog scaling (4–20 mA to feet of water) | [Lab 12](../labs/12-analog-level-and-pid.md) | Do-more, CCW, CODESYS | Concept fully; scaling instruction differs |
| PID loops | [Lab 12](../labs/12-analog-level-and-pid.md) | Do-more (built-in process simulator) | Concept fully; Logix PID instructions differ |
| Structured text | [Labs 01–06](../labs/README.md), [Module 06](../modules/06-logic-you-can-read.md) | This course's compiler, CODESYS, OpenPLC, CCW | Mostly; Logix ST is a dialect |
| Testing against a process model | [Lab 04](../labs/04-closed-loop-plant.md), [Lab 05](../labs/05-break-test-repair.md) | This course's toy plant; Python plus Modbus with Do-more, CODESYS or OpenPLC | Fully. The discipline is vendor-neutral |

For a duplex lift station, that table covers the whole control strategy: floats and transducer, pump alternation, seal-fail and overtemp trips, high-level alarm.

One honest gap: the course's own alarm logic ([SPEC R6](../labs/SPEC.md)) is plain indication with no acknowledge or reset, and it has no run-feedback check. Lab 11 has you add both on the second platform, because that is where you can see them work.

## Tier 2: learnable for free as concepts, not as Rockwell syntax

These are the ideas that make Studio 5000 feel different from older PLCs. The ideas themselves are available free; only the Rockwell way of writing them is not.

- **Named tags instead of memory addresses.** CCW and CODESYS both use named variables, and so does every Structured Text file in this course. The habit of designing a clean tag structure transfers directly.
- **Custom data types (Rockwell's UDTs).** An IEC struct is the same idea. [Lab 10](../labs/10-pump-objects.md) builds a pump type and uses it twice for the duplex station.
- **Reusable logic blocks (Rockwell's AOIs).** An IEC function block is the same idea. Lab 10 writes the pump logic once and makes two instances of it.

If you arrive at Studio 5000 already thinking in pump objects instead of individual bits, the Rockwell versions take days to pick up, not months.

## Tier 3: needs Studio 5000

This is Part 2 of the course.

| What | Part 2 lesson |
|---|---|
| Reading your employer's existing programs | [06 Reading existing programs](../part-2-rockwell/06-reading-existing-programs.md) |
| Controller-scoped versus program-scoped tags, and the task, program, routine structure | [02 Project anatomy](../part-2-rockwell/02-project-anatomy.md) |
| Configuring ControlLogix and CompactLogix hardware in the I/O tree | [02 Project anatomy](../part-2-rockwell/02-project-anatomy.md) |
| Rockwell instruction spellings | [03 Same idea, different spelling](../part-2-rockwell/03-same-idea-different-spelling.md) |
| Writing UDTs and AOIs in Studio 5000 itself | [04 Pump objects in Logix](../part-2-rockwell/04-pump-objects-in-logix.md) |
| The download and online-edit workflow | [05 Download and online edits](../part-2-rockwell/05-download-and-online-edits.md) |
| FactoryTalk View HMIs tied to Logix tags | [07 HMI tied to tags](../part-2-rockwell/07-hmi-tied-to-tags.md) |

**Reading existing programs is the most valuable item on the list**, and only Studio 5000 opens Rockwell project files. If your employer will let you study past job programs on a company machine, it costs you nothing. Ask for that before buying anything.

### Free windows into real Rockwell software

There are short ways in, and their value depends on timing. What Rockwell's own pages supported on 2026-12-01:

- **Confirmed:** FactoryTalk Logix Echo (the controller emulator) has a 30-day trial. It needs a compatible version of Studio 5000 to program it.
- **Reported by a third party, not confirmed:** a 30-day Studio 5000 evaluation licence through a Rockwell distributor, typically with a business justification. Call a distributor and ask.
- **Do not plan on it:** the often-repeated idea that Studio 5000 runs for about 7 days without a licence. Rockwell's help describes a seven-day grace period for when a licence check fails, and says design products "may or may not" get one. Its download page also asks for a serial number before giving out the installer.

[Part 2, lesson 01](../part-2-rockwell/01-getting-studio-5000-time.md) has the routes, the computer you need and the install steps.

**Do not burn these while learning basics.** Save them for one planned sprint at the end: rebuild the lift station in Studio 5000 and test it in Logix Echo during the same window. By then the sprint is translation work you can finish. [Part 2, lesson 08](../part-2-rockwell/08-the-sprint.md) is that sprint.

If your employer still services older MicroLogix panels (common in water and wastewater), a free version of RSLogix 500 is reported to cover the MicroLogix 1000 and 1100 only. Confirm with your employer before spending time on it.

## Tier 4: cannot be bought at all

Real field wiring, float chatter in turbulent water, transducer drift, commissioning a station that is pumping, and your employer's own standards and templates. These come from the floor and the site.

If you already build and test panels, you have the floor half. That is your advantage over someone who learns PLCs entirely from courses, and it is the reason the free stage is enough to make the decision.

## Free learning material outside this course

- AutomationDirect's free *Practical Guide to Programmable Logic Controllers* ebook
- Rockwell's self-paced Connected Components Workbench tutorials
- Shane Welcher's free YouTube channel, focused on Allen-Bradley and Studio 5000

## Sources

Read 2026-12-01. Not re-checked by a human.

- Rockwell Automation, Connected Components Workbench Standard Edition (free): https://commerce.rockwellautomation.com/rockwell/en/JPY/p/9328C-CCW/bundleBrand
- Rockwell Automation, CCW tutorials and design software page: https://www.rockwellautomation.com/en-au/capabilities/industrial-automation-control/design-and-configuration-software.html
- Rockwell Automation, FactoryTalk Activation Manager help (grace period wording): https://www.rockwellautomation.com/en-us/docs/factorytalk-activation-manager/5-01-00/help-ditamap/configure-the--fta--server/network-connectivity-failure.html
- Rockwell Automation, FactoryTalk Logix Echo 30-day trial: https://www.rockwellautomation.com/en-au/company/news/blogs/factorytalk-logix-echo-30.html
- AutomationDirect, Do-more Designer free software and simulator: https://www.automationdirect.com/do-more/brx/software
- Design World, Do-more simulator analog I/O and PID: https://www.designworldonline.com/?p=16067
- AutomationDirect, free PLC handbook ebook: https://www.automationdirect.com/ebooks/plc-handbook
- Industrial Monitor Direct, Studio 5000 7-day grace period: https://industrialmonitordirect.com/blogs/knowledgebase/downloading-studio-5000-design-software-from-rockwell-pcdc
- Industrial Monitor Direct, distributor 30-day trial and free RSLogix 500 scope: https://industrialmonitordirect.com/blogs/knowledgebase/allen-bradley-software-packages-overview-versions-and-licensing-for-engineers
- plcprogramming.io, myPLCtraining review (Studio 5000 7-day trial): https://plcprogramming.io/blog/myplctraining-review
- Shane Welcher, free Allen-Bradley training: https://allen-bradley-plc-training.teachable.com/courses/439483

Industrial Monitor Direct is a vendor knowledge base and contradicts itself in places about Rockwell trial lengths. Confirm current trial terms with a Rockwell distributor.
