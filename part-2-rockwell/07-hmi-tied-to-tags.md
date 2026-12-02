# 07 — HMI tied to tags

## Executive summary

**What you learn.** How an operator screen connects to a Logix program: screens read and write the controller's tags directly. You build one small screen for the lift station, with pump status, level, an alarm banner and an acknowledge button.

**Why it matters.** Almost every panel with a PLC has a screen, and the screen is where an operator meets your logic. A tag that is badly named or scoped in the controller becomes a problem on the screen.

**Starts from.** Lab 11 Pass 5 (alarm latch, acknowledge, reset) and lesson 02 (tag scope).

**UNVERIFIED, and the least certain lesson in Part 2.** Written from general knowledge. FactoryTalk View is separate software from Studio 5000 with its own licence, and this course has not confirmed whether or how it can be tried for free. Check with a distributor or your employer before planning sprint time around it. If you cannot get it, do the paper exercise and the first half of "Done when," and leave the rest for a company machine. Time: about 3 hours.

---

## The idea

### The screen has no logic of its own

In Rockwell's world the usual screen software is FactoryTalk View. A display object (a pump symbol, a number, a button) is pointed at a tag in the controller. The pump symbol turns green because `P1.Run` is true. The button writes a 1 to `Alarm_Ack`. Decisions stay in the controller.

That gives you a rule for free: **never put control logic in the screen.** If the screen is unplugged, the station must still run correctly.

### What the screen needs from your program

- **Readable, stable tag names** at controller scope. This is why lesson 02 cared.
- **One place per pump.** If each pump is a UDT (lesson 04), the screen object for a pump points at one structure, and the same object works for pump 2 by pointing at the other one. Shops build libraries of these that match their AOIs.
- **Operator commands as requests.** A button should set a request that the logic accepts or refuses. The screen should not directly drive an output.
- **Alarm bits that mean one thing each**, with the latch and acknowledge behaviour you decided in Lab 11.

### Operator input is an input

Anything an operator can type is a field input that can be wrong. A level setpoint typed as 60 instead of 6.0 is the analog version of a contradictory float. Limits belong in the controller, not only on the screen.

---

## Before you open the software

On paper:

1. Sketch one screen for the duplex station. What does an operator need at 2 AM (Module 09)? What do they not need?
2. List every tag the screen reads and every tag it writes. For each written tag: what happens if the operator presses it at the worst moment?
3. Write limits for every number an operator can enter.

## In the software

If you have FactoryTalk View and an emulated controller:

1. Create a small application and point it at your emulated controller.
2. Put one number on a screen showing a tag. Change the tag in Studio 5000. Watch the screen.
3. Build your sketch: two pump indicators, level, lead selection, alarm banner, acknowledge.
4. Test the acknowledge behaviour against your Lab 11 requirement sentence.
5. Stop the screen software. Confirm the station logic keeps running correctly in the emulator.

## Using the agent

- **Use it** to critique your screen sketch against your 2 AM list, and to find written tags with no limit or no refusal path.
- **Do not use it** to decide what an operator is allowed to change. That is the owner's decision.

## Done when

- A screen sketch, a read/write tag list, and a limit for every entry. (Achievable without the software.)
- If you had the software: the screen running against the emulator, the acknowledge test recorded, and proof the logic runs with the screen closed.
- You noted how your employer's screens are built when you see one, for lesson 06's question list.
