# Free PLC software for Part 1

## Executive summary

**What this is.** The free tools Part 1 of the course uses, what each is good for, and the catch with each. Five options: the course's own compiler and test bench, plus four vendor or community programs you can install.

**Why read it.** "Open source" is the wrong filter. The useful question is how close to Rockwell the practice needs to be. Ladder concepts transfer across every platform. Studio 5000 specifics do not. So Part 1 uses whatever is free and teaches the concept well, and Part 2 is where Rockwell specifics live.

**What to do.** Do not tour all of these. Labs 00 to 10 run on the course's own compiler. For Lab 11 install Connected Components Workbench. For Lab 12 install Do-more Designer. CODESYS and OpenPLC are optional. Install steps are in [SETUP-FREE-SOFTWARE.md](../SETUP-FREE-SOFTWARE.md).

**What this is not.** "Free" and "open source" are different things; only OpenPLC and the course's compiler are open source. Nobody working on this course has installed or run the four programs below. Every claim about them is from the sources at the end, read 2026-12-01. The vendor programs are Windows software (OpenPLC also runs on macOS and Linux).

---

## At a glance

| Tool | Cost | Open source | Closest to Rockwell? | Simulator | Used in |
|---|---|---|---|---|---|
| This course's compiler (MatIEC) and test bench | Free | Yes | No | Scan-by-scan test bench with a toy wet well | Labs 00–10 |
| Connected Components Workbench (Rockwell) | Free | No | Yes (Rockwell, but Micro800) | Demo Micro800 Simulator | Lab 11 |
| Do-more Designer (AutomationDirect) | Free | No | No | Full, built in | Lab 12 |
| CODESYS | Free (2-hour runtime sessions) | No | No | SoftPLC, unlimited restarts | Optional second platform |
| OpenPLC Editor v4 | Free | Yes | No | Built in, in-editor | Optional |

A paid option exists for learning Studio 5000 itself (a training subscription that includes Studio 5000 and an emulator). That belongs to Part 2; see [getting Studio 5000 time](../part-2-rockwell/01-getting-studio-5000-time.md).

## The course's own compiler and test bench

Already set up in [Lab 00](../labs/00-setup.md). It compiles real Structured Text and runs it one scan at a time against test tables and a simulated wet well. It has no ladder editor and no screens. It is the best tool here for one thing: proving what a program does, with tests that fail loudly. Details and licences are in [open-source-toolchain.md](open-source-toolchain.md).

## 1. Connected Components Workbench: free Rockwell

Start here for hands-on ladder. The Standard Edition is free, needs no activation, and includes a demo version of the Micro800 Simulator. It is Rockwell's own software, so the look, the terminology and the documentation style match what a Rockwell shop uses.

The catch: CCW programs Micro800 controllers, not ControlLogix or CompactLogix. Micro800 is closer to the IEC 61131-3 standard than Logix 5000 is, so the addressing and some instructions differ from Studio 5000. CCW has a "Logix theme" option that makes the editor look more like Studio 5000, which helps.

The full Micro800 Simulator is in the paid Developer Edition. In the free edition Rockwell says the simulator "can only stay in run mode for a limited time"; other sites report about ten minutes before you restart it. Try the free demo first and see whether that gets in the way.

## 2. Do-more Designer: the best free simulator

AutomationDirect gives away the complete programming package, not a demo. The built-in simulator runs the same code as the CPU firmware, so simulated behavior matches the real controller closely. It simulates discrete and analog I/O plus timers, counters and PID, and it includes a built-in PID process simulator.

That analog and PID support matters for water and wastewater: transducer scaling and level control are lift-station basics. The program's help says the simulator drops back to program mode after an hour in run; you put it back in run and carry on.

The catch: Do-more uses its own addressing (Y0, DM100), and its logic has to be rewritten for any other platform. Good for concepts, nothing Rockwell-specific.

## 3. CODESYS: the industry-standard IEC environment

The CODESYS Development System is a free download. The Control Win SoftPLC runs with full functionality without a licence, but it shuts down after two hours. It can be restarted as often as you like, so the limit does not matter for learning.

CODESYS supports all the IEC 61131-3 languages, and many PLC vendors build their programming tools on it, so the skills transfer broadly. It is the most "real" industrial environment on this list that costs nothing. It is also the best free place to practice structs and function blocks after Lab 10.

The catch: CODESYS is the furthest from Rockwell's way of doing things. It is best for someone who wants transferable skills, not one shop's.

## 4. OpenPLC Editor v4: open source

OpenPLC is the only fully open-source installable editor here. The current generation, OpenPLC Editor v4 and Runtime v4, is maintained by Autonomy Logic and runs on Windows, macOS and Linux. Programs can be written in Ladder Diagram, Structured Text, Function Block Diagram or Instruction List.

The built-in simulator needs no hardware and no server. Wires light up green as logic executes, and a debugger graphs variables over time. Under the hood it emulates an Arduino Mega with about 8 KB of RAM, which is plenty for learning exercises but too small for large projects. Bigger programs go to Runtime v4, which runs on Linux or in Docker.

The catch: it is the least like what you will use at work. Its strengths are openness and scriptability, which make it a natural free test bench for your own tools, but that is a different goal from learning the job.

## Making the free stage count

Pick one exercise and build it in two tools. The duplex lift station is the exercise: lead/lag pump alternation, float and transducer inputs, high-level alarm, seal-fail and overtemp trips. You build it in Structured Text in Labs 03 and 10, then in CCW ladder in [Lab 11](../labs/11-second-platform.md). What carries over from one to the other is concept. What has to be rewritten is vendor quirk. That comparison teaches more than either tool alone, and it tells you whether you enjoy the work.

For a process model, Do-more, CODESYS and the OpenPLC Runtime can all talk Modbus TCP. That means a Python script simulating the wet well (level rises with inflow, falls when pumps run) can work against any of them for free. Use the OpenPLC Runtime for this, not its in-editor simulator. The course's own toy plant in [Lab 04](../labs/04-closed-loop-plant.md) does the same job with no network at all; the Modbus version is **written about, not built or run** here.

## Sources

Read 2026-12-01. Not re-checked by a human.

- Rockwell Automation, Connected Components Workbench editions (Standard free, demo Micro800 Simulator): https://commerce.rockwellautomation.com/rockwell/en/JPY/p/9328C-CCW/bundleBrand
- Rockwell Automation, CCW Developer Edition (full simulator): https://commerce.rockwellautomation.com/rockwell/en/CHF/p/9328C-CCW/bundleBrand
- Rockwell Automation, CCW Micro800 Simulator and Logix theme press release: https://www.rockwellautomation.com/en-fi/company/news/press-releases/Updated-Connected-Components-Workbench-Software-Simplifies-Machine-Development-without-Hardware.html
- AutomationDirect, Do-more Designer software (free, built-in simulator): https://www.automationdirect.com/do-more/brx/software
- AutomationDirect, Do-more simulator uses CPU firmware code: https://automationdirect.com/do-more/h2/software/simulator
- AutomationDirect Library, Do-more Designer is the full package, not a demo: https://library.automationdirect.com/?p=2241
- Design World, Do-more simulator analog I/O and PID: https://www.designworldonline.com/?p=16067
- CODESYS Store, free Development System and 2-hour SoftPLC demo: https://store.codesys.com/en/
- CODESYS, Control SL free demo with full functionality and unlimited restarts: https://us.codesys.com/products/runtime/control-sl/
- Autonomy Logic, OpenPLC Simulator overview: https://old.autonomylogic.com/plc-simulator
- Autonomy Logic, OpenPLC Simulator documentation (avr8js ATmega2560, memory limits): https://edge.autonomylogic.com/docs/openplc-editor/building-deploying/simulator
- Industrial Shields, OpenPLC Editor v4 and Runtime v4 overview: https://www.industrialshields.com/plc-solution-library/openplc
- OpenPLC Editor on GitHub: https://github.com/Autonomy-Logic/openplc-editor
