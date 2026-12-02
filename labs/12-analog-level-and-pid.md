## Executive summary

Move from float switches to a level transducer. Work out by hand how a 4–20 mA signal becomes feet of water, build that scaling in a free tool with a simulated analog input, replace the four floats with setpoints compared against the level, and then watch a PID loop work on a simulated process. Analog scaling and level control are lift-station basics, and they are the last pieces of the control strategy the earlier labs do not cover. Time: 4–6 hours. Prerequisites: Lab 03. Lab 11 helps but is not required.

**Written, not run.** Nobody working on this course has installed Do-more Designer or done the tool steps of this lab. The arithmetic in Part A is checked by a script you can run. The tool steps describe what to build and check, not which menu to click. The course's own compiler path covers on/off logic, timers and counters only; it does not run analog values. Do-more Designer is Windows software.

## Part A — scaling on paper

A level transducer sends a current between 4 and 20 milliamps. 4 mA means the bottom of its range and 20 mA the top. The analog input card turns that current into a whole number called **raw counts**. Your logic turns counts into feet.

It is a straight line through two points:

```
feet = low_feet + (raw - raw_at_4mA) × (high_feet - low_feet) ÷ (raw_at_20mA - raw_at_4mA)
```

Worked example with invented numbers (check your own card's manual for its real counts): a 0 to 15 foot transducer on a card that reads 6,400 counts at 4 mA and 32,000 counts at 20 mA.

| Signal | Raw counts | Feet |
|---|---|---|
| 4 mA | 6,400 | 0.00 |
| 12 mA | 19,200 | 7.50 |
| 20 mA | 32,000 | 15.00 |
| 2 mA (broken wire?) | 3,200 | −1.875 |

Do these by hand first, then check yourself:

```sh
python3 project/tools/apd.py scale 19200 --raw 6400 32000 --eng 0 15
```

1. What level is 14,080 counts?
2. What counts should the lead-pump setpoint of 6 feet correspond to?
3. The last row gives a negative level. A wet well cannot be at minus two feet. What should the program do when the signal is below 4 mA, and who decides?

Question 3 is the important one. A signal below about 4 mA usually means a broken wire or a dead transmitter, not an empty well. That is the analog version of the contradictory floats in [SPEC R2](SPEC.md), and like R2 the right response belongs to a human who answers for the station.

## Part B — scaling in a free tool

Install Do-more Designer from AutomationDirect (free, includes the simulator), following [SETUP-FREE-SOFTWARE.md](../SETUP-FREE-SOFTWARE.md). Read the Do-more section of [free PLC software](../reference/free-plc-software.md). The simulator's analog inputs read 0 to 4095, so choose your own counts for 4 mA and 20 mA inside that range; the formula from Part A does not change.

1. Make a new project that uses the simulator.
2. Find how the simulator lets you set an analog input value by hand.
3. Build the scaling. First with plain math so you see the formula work. Then find the tool's own scaling instruction and do it again. Confirm both give the three table values above.
4. Add an out-of-range alarm for a signal below 4 mA or above 20 mA, with the response you decided in question 3.

Add to your translation log: what the scaling instruction is called here, and what its inputs are. Every platform has one and every platform names it differently.

## Part C — setpoints instead of floats

Replace the four floats with four comparisons on the scaled level:

| Was | Becomes | Example setpoint |
|---|---|---|
| `fs1_off` | level at or above pumps-off | 2.0 ft |
| `fs2_lead` | level at or above lead-on | 6.0 ft |
| `fs3_lag` | level at or above lag-on | 8.0 ft |
| `fs4_high` | level at or above high alarm | 10.0 ft |

The rest of the station logic does not change. That is worth noticing: the demand latch, alternation, lag timer and alarms from Lab 03 never knew what kind of sensor they had.

Things to find out by trying:

- With floats, contradictory inputs were possible. With one transducer and four comparisons, can they be? What new failure replaces them?
- Hold the level right at a setpoint and nudge it up and down by a hundredth of a foot. What do the pumps do? This is **chatter**. Add a small deadband or a short delay and decide which you would defend.
- Many stations keep one real high-level float as a backup to the transducer. Why?

## Part D — a first PID loop

A lift station with fixed-speed pumps does not need PID: on and off at setpoints is enough. A station with a variable-speed drive often uses it to hold a level. Do-more includes a process simulator for exactly this practice.

1. Set up a PID loop on the simulated process, following AutomationDirect's own help.
2. In manual, step the output and watch the process respond. How long before it starts to move? How long to settle?
3. In automatic, change the setpoint. Try a small gain, then a large one. Sketch what you see each time.
4. Turn off the integral term. Does the process reach the setpoint? Turn it back on.

You are not learning to tune here. You are learning three words well enough to read a program that uses them: **setpoint** (where you want it), **process variable** (where it is), **output** (what you are doing about it).

## How to use the agent here

Use it for:

- **Checking your arithmetic** in Part A after you have done it by hand.
- **Explaining a term** from the tool's help: reverse acting, bumpless transfer, anti-windup.
- **Turning your chatter observation into a requirement sentence** that you then correct.

Do not use it for:

- **Choosing what happens on a broken transducer wire.** A safety decision tied to the owner.
- **Picking PID gains for a real process.** It has never seen your process.
- **Raw-count values for your card.** It will give plausible numbers. Read the card's manual.

> I am learning analog scaling for a lift station level transducer. I have worked these by hand: [PASTE YOUR THREE ANSWERS AND WORKING]. Do not give me the answers. Tell me only which ones are wrong, and ask me one question that would help me find my own mistake.

## Assessment

Submit: your Part A working; a screenshot or written record of the three scaled values in the simulator; your out-of-range requirement sentence and who would have to approve it; your chatter notes with the fix you chose; and three sketches from Part D with one sentence each. Add an AI Use Disclosure. Record anything on this page that did not match the tool in [feedback](../feedback/README.md). Stop for the +1's review.
