# 08 — The sprint

## Executive summary

**What this is.** The planned end of the course: rebuild the duplex lift station in Studio 5000 and test it in an emulator, inside one trial or subscription window. Everything in lessons 02 to 07 gets practiced here.

**Why a sprint.** The free ways into real Rockwell software are short and they do not come back. Used for learning basics, they are wasted. Used once, at the end, for work that is pure translation, a week or a month is enough.

**What you end with.** A Studio 5000 project you built and tested yourself, a finished translation log, and a short list of what you still cannot do. That list is what you take to work.

**UNVERIFIED.** Nobody working on this course has run this sprint. The day plan is an estimate. Adjust it and record what really happened in [feedback](../feedback/README.md).

---

## Before the clock starts

Do not install anything until every line is ticked.

- [ ] Passed the four checks at the [decision point](00-decision-point.md) and decided.
- [ ] Asked your employer about a company machine and past programs ([lesson 06](06-reading-existing-programs.md)). If yes, you may not need a trial at all.
- [ ] Read lessons 02 to 07 and filled in every "before you open the software" sheet.
- [ ] Translation log has a Logix column ([lesson 03](03-same-idea-different-spelling.md)).
- [ ] Paper UDT and AOI ([lesson 04](04-pump-objects-in-logix.md)).
- [ ] Your test list from the decision point, printed.
- [ ] Which window you are using, how long it is, and that Studio 5000 and the emulator versions match ([lesson 01](01-getting-studio-5000-time.md)).
- [ ] Time blocked on a calendar. Evenings for a week, or two weekends. A window that runs out while you are busy is gone.
- [ ] A computer that meets the requirements, with the installers already downloaded where that is allowed.

## The plan

Sized for the shortest window, about seven days. With thirty days, keep the order and slow down.

| Session | Do | Lesson | Proof |
|---|---|---|---|
| 1 | Install. New project. Find everything in the tree. Emulator running and reachable | 01, 02 | A blank project downloaded to the emulator |
| 2 | Seal-in, timer, one-shot, counter. The restart test | 03 | Your restart observations written down |
| 3 | UDT and AOI for one pump. Test the AOI alone | 04 | Two pump tags, one AOI, hand-checked cases |
| 4 | Station logic around the AOIs: demand, alternation, lag, alarms | 03, 04 | Lab 03's eight-scan cycle matches by hand |
| 5 | Run your whole test list. Fix what breaks. One fix as an online edit | 05 | Test list with a result on every line |
| 6 | Analog level and setpoints, or the screen, whichever your job needs more | 03, 07 | Scaled level matches your Lab 12 table |
| 7 | Upload and compare. Open a Rockwell sample or a past job and read it. Write up | 05, 06 | The write-up below |

If you fall behind, drop session 6 before anything else. Sessions 1 to 5 and 7 are the course.

## Rules for the sprint

- **Emulator only.** No real controller, at any point.
- **Build by hand.** An agent can explain, quiz and review. It does not build your project, and it does not operate software that is online.
- **Test list first.** Use the list you wrote before you started. Add to it; do not delete from it.
- **Write down every surprise** the moment it happens: what you expected, what the software did.

## The write-up

Two pages, in your own words:

1. **What transferred.** Rows in your log marked "same." Roughly what share?
2. **What did not.** Rows marked "different shape," and what you had to relearn.
3. **What surprised you.** At least three, with what you expected.
4. **What you still cannot do.** Honest and specific.
5. **AI Use Disclosure.** Two sentences on what the AI did, and one thing it could not determine that needed your judgment.

## After the sprint: what no course can sell you

Real field wiring. Float chatter in turbulent water. Transducer drift. Commissioning a station that is pumping. Your employer's own standards and templates. These come from the floor and the site, and you already have the floor half.

Take item 4 of your write-up and the question list from lesson 06 to someone senior. Ask to shadow one start-up. That is where the rest is.

## Done when

- The lift station runs in the emulator from a project you built, and every line of your test list has a result.
- Your translation log is complete.
- The write-up exists.
- Your corrections to Part 2 are in [feedback](../feedback/README.md). You are now the first person to have run it.
