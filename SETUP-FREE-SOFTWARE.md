# Install the free PLC software (Labs 11 and 12)

## Executive summary

**What this is.** How to install and first-run the free vendor programs Part 1 uses after Lab 10: Connected Components Workbench for [Lab 11](labs/11-second-platform.md) and Do-more Designer for [Lab 12](labs/12-analog-level-and-pid.md). CODESYS and OpenPLC Editor are covered too, as optional extras.

**When to do it.** Not on day one. Labs 00 to 10 need only [SETUP.md](SETUP.md). Come here when you reach Lab 11.

**What you need.** A Windows 10 or 11 computer, administrator rights, about 25 GB of free disk for the two required programs, and an evening. These are ordinary Windows programs: install them in Windows itself, not inside the Ubuntu window you use for the labs.

**What has been tested: nothing.** Nobody working on this course has installed any of these programs. Every fact below was read from the vendor's own pages on 2026-12-01, and the page is named next to it. Facts from other websites are marked *third party*. Steps the vendor's pages did not confirm are marked **NOT CONFIRMED**; expect the screen to differ. When it does, the screen is right. Write down what you saw in [feedback](feedback/README.md); you will be the first person to have run this page.

**Studio 5000 is not here.** It belongs to Part 2 and has a clock on it. See [part-2-rockwell/01-getting-studio-5000-time.md](part-2-rockwell/01-getting-studio-5000-time.md).

---

## Before you install anything

| Check | Why |
|---|---|
| Windows 10 or 11, 64-bit, **Pro or Enterprise if you can** | Rockwell lists Professional and Enterprise as tested for CCW. Windows Home is not on the list. It may still work; nobody here has tried |
| You are an administrator on the computer | Every installer needs it |
| A work laptop? Ask IT first | These installers add drivers and background services. Do not work around a company policy |
| 25 GB free on drive C | CCW asks for 20 GB and wants at least 2 GB on C even if installed elsewhere |
| 8 GB of memory | CCW's stated requirement |
| Antivirus stays on | If it blocks an installer, stop and ask; do not switch it off |

Download only from the vendor addresses on this page. Do not use a download site that offers these programs "free" from somewhere else.

**Order:** install CCW first (it is the big one), then Do-more. Install the optional two only if you want them.

---

## 1. Connected Components Workbench (Rockwell) — needed for Lab 11

| | |
|---|---|
| Cost | Free (Standard Edition). No activation, no serial number |
| Version read | 23.00.00, released May 2025. Use 23 or newer on Windows 11: it fixed a simulator download fault on Windows 11 |
| Download size | 4.11 GB |
| Needs | Core i5 or similar, 8 GB memory, 20 GB disk; Windows 10 or 11 Pro/Enterprise 64-bit |
| Account | A free Rockwell account may be asked for when you press download. **NOT CONFIRMED** |
| Run limit | In the free edition the simulator "can only stay in run mode for a limited time." Third-party guides say about 10 minutes, after which you restart it |

Sources: [Rockwell design software page](https://www.rockwellautomation.com/en-us/capabilities/industrial-automation-control/design-and-configuration-software.html), [version 23 release notes](https://compatibility.rockwellautomation.com/GeneratedReleaseNote.aspx?v1=64476).

### Install

1. **Turn on .NET Framework 3.5 first.** Rockwell says you must do this yourself on Windows 10 and 11. Open the Start menu, type `Turn Windows features on or off`, open it, tick **.NET Framework 3.5 (includes .NET 2.0 and 3.0)**, press OK, and let Windows download it. (The Windows steps are standard Windows, not from Rockwell's page.)
2. Go to Rockwell's download centre: [Connected Components Workbench downloads](https://compatibility.rockwellautomation.com/Pages/MultiProductFindDownloads.aspx?crumb=112&refSoft=1&versions=64476). Choose **Connected Components Workbench Standard Multiple Languages Edition**, the newest version. Sign in or make a free account if asked.
3. Unpack the download and run **Setup.exe**.
4. On the setup screen, **leave every product ticked**. Do not untick anything to save space.
5. It asks for a serial number only for the paid Developer Edition. You are installing Standard; you should not need one.
6. Accept the licence agreements.
7. If it asks you to pick a network adapter, pick the one you normally use.
8. If it asks to restart, choose **Restart now**. The install carries on by itself afterwards.

The installer also adds RSLinx Classic (Rockwell's communication program) and a few other pieces. That is expected.

### First run: prove the simulator works

1. Start Connected Components Workbench. Make a new project.
2. When it asks for a controller, pick catalog number **2080-LC50-48QWB-SIM**. That is the simulated Micro850.
3. Add one ladder rung: one contact, one coil. Give both a name.
4. Start the simulator. Third-party guides describe two ways, depending on version: a simulator button on the toolbar, or **Tools > Micro800 Simulator**. Then switch the simulated controller's power on, download your project to it, and answer **Yes** when asked to go to Remote Run. **NOT CONFIRMED** against Rockwell's own text.
5. Turn the input on and watch the output follow.

Then do Rockwell's own first tutorial: [CCW training videos](https://www.rockwellautomation.com/en-us/capabilities/industrial-automation-control/design-and-configuration-software/ccw-software-training-videos.html).

**The Logix theme.** Rockwell says CCW can switch between its default look and a "Logix theme" with a Controller Organizer view like Studio 5000. Where the switch is in the menus is **NOT CONFIRMED**; look in the options or view settings. Turn it on if you plan to do Part 2.

### If it goes wrong

| What you see | What to try | Source |
|---|---|---|
| Simulator faults at power-on with **0xF002** | In RSLinx Classic, turn off "Accept UDP Message on Ethernet ports." If FactoryTalk Linx is installed, turn off "Listen on EtherNet/IP encapsulation ports" | Rockwell release notes (v12) |
| Fault **0xD011** downloading to the simulator on Windows 11 | You have an older version. Install 23 or newer | Rockwell release notes (v23) |
| Simulator drops out of run after a few minutes | That is the free edition's limit. Restart it and download again | Rockwell (limit), third party (10 minutes) |
| Watchdog fault on a slow computer | Third-party advice: raise the watchdog setting `_SYSVA_TCYWDG` | Third party (RealPars) |
| Install fails early | Check .NET 3.5 is on, 2 GB is free on C, and you ran Setup as the same kind of account you will use | Rockwell release notes (v23) |

---

## 2. Do-more Designer (AutomationDirect) — needed for Lab 12

| | |
|---|---|
| Cost | Free. The whole program, with the simulator built in |
| Version read | 2.11.2, released 3 December 2025 |
| Download size | 311 MB (`SetupDmD_v2_11_2.zip`) |
| Needs | Windows 10 or 11; 1 GB memory (3 GB recommended); 320 MB disk |
| Account | Whether the download asks you to register is **NOT CONFIRMED** |
| Run limit | The simulator returns to program mode after one hour in run. Put it back in run and carry on. (From the program's help for an older version; not re-checked for 2.11) |

Source: [AutomationDirect Do-more Designer download page](https://www.automationdirect.com/support/software-downloads?itemcode=Do-more%20Designer).

### Install

AutomationDirect's step-by-step install text was not found, so this is the general shape. **NOT CONFIRMED.**

1. Download the zip from the page above.
2. Unpack it and run the setup program inside.
3. Accept the licence and the defaults.

There is no activation and the simulator is not a separate download.

### First run: prove the simulator works

From the program's own help topic, "The Do-more Simulator":

1. Start Do-more Designer.
2. On the Online toolbar, press the **Do-more/Sim** button. A box titled "Launch and Connect to Do-more Simulator" opens. Press OK. It starts the simulator and opens a new project already connected to it, on a link called **MySim**.
3. The simulator is a pretend controller with 16 on/off inputs (X0 to X15), 16 on/off outputs (Y0 to Y15), 8 analog inputs (WX0 to WX7, reading 0 to 4095) and 8 analog outputs (WY0 to WY7).
4. Add one rung: contact X0, coil Y0. Send it to the simulator, put it in run, and switch X0 in the simulator window.

Note the analog range: **0 to 4095**. Lab 12's worked example uses different invented counts. For the simulator, 4 mA and 20 mA are whatever you decide they are inside 0 to 4095; the straight-line formula is the same. Check your numbers with `python3 project/tools/apd.py scale <raw> --raw <low> <high> --eng 0 15`.

**The PID practice process (Lab 12 Part D).** In the simulator window: **Sim** menu > **Setup PID Process Simulator**. It uses WX0 as the process value, WX1 as a manual setpoint and WY0 as the output, and it needs a PID instruction and a SCALE instruction in your ladder. An example project called `PID1.dmd` comes with the program; open that first.

### If it goes wrong

| What you see | What to try |
|---|---|
| Pumps stop responding after an hour | The simulator went back to program mode. Put it in run |
| PID or SCALE gives odd numbers | Type ranges with a decimal point: `0.0` and `100.0`, not `0` and `100` |
| "Communication timeout" messages | You closed the simulator window. That is the same as pulling the power on a controller. Start it again |

---

## 3. CODESYS — optional second platform

Install this only if you want the optional second rebuild at the end of Lab 11, or more practice with custom types and reusable blocks after Lab 10.

| | |
|---|---|
| Cost | Free. "No license is required" for the development system |
| Version read | 3.5.22.50, released 30 November 2026 |
| Needs | Windows 10 or 11, 64-bit recommended; 8 GB memory; 12 GB disk |
| Account | A free CODESYS Store account, to download |
| Run limit | The built-in pretend controller runs two hours, then needs a manual restart |
| Not for | Virtual machines. CODESYS says the Windows controller is not released for use in a VM |

Sources: [CODESYS Store](https://store.codesys.com/en/codesys.html), [Control Win data sheet](https://store.codesys.com/media/n98_media_assets/files/2302000003/4/CODESYS%20Control%20Win%20SL_en.pdf).

### Install

1. Make a free account at the CODESYS Store and sign in.
2. On the [CODESYS Development System page](https://store.codesys.com/en/codesys.html), press **Download 64 Bit**.
3. Run the installer and accept the defaults. One setup installs the programming software, the Gateway (the piece that connects them) and the pretend controller, CODESYS Control Win. What the installer's option screen looks like is **NOT CONFIRMED**.

### First run

Follow the vendor's own tutorial, ["Your First CODESYS Program"](https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_tutorial_refrigerator_control.html). The steps that trip people up:

1. **File > New Project > Standard Project**, and for the device choose **CODESYS Control Win**.
2. Look in the Windows taskbar corner for two small icons. The **Gateway** starts with Windows. The **controller does not**: click its icon and choose **Start PLC**. You do this every time, and again after the two-hour limit.
3. Double-click **Device**, open **Communication Settings**, press **Scan Network**, and pick the entry with your computer's name. (First time only, you may need Gateway > Add New Gateway, with the address `localhost`.)
4. It will say the device needs user management. Say **Yes** and make a name and password. **Write them down.** They are stored in the pretend controller, and you need them every time you connect.
5. **Online > Login**, say Yes to the download, then right-click **Application** and choose **Start**.

---

## 4. OpenPLC Editor — optional, open source

Optional. It is the least like what you will use at work. Its advantage is that it also runs on Mac and Linux.

| | |
|---|---|
| Cost | Free and open source. No account |
| Version read | 4.4.0, released 26 November 2026. New versions come every week or two |
| Download size | 188 MB for Windows |
| Runs on | Windows, Mac, Linux |
| Limit | The built-in simulator pretends to be a small Arduino board with about 8 KB of memory. Big projects may not fit. Version 4.4.0 changed the simulator and this limit may no longer hold: **NOT CONFIRMED** |

Sources: [OpenPLC Editor releases](https://github.com/Autonomy-Logic/openplc-editor/releases), [simulator documentation](https://edge.autonomylogic.com/docs/openplc-editor/building-deploying/simulator).

### Install and first run

1. From the [releases page](https://github.com/Autonomy-Logic/openplc-editor/releases), download `OpenPLC.Editor_<version>.exe` for Windows (or the `.dmg` for Mac). Run it. Windows may warn about an unrecognised program; how this installer behaves is **NOT CONFIRMED**.
2. Make a project and open a program.
3. The simulator is already the chosen target (bottom-left of the window). Press the **Play** button. It builds for 5 to 10 seconds, then the debugger opens.
4. Tick a variable's **Debug** box to watch the ladder light up.
5. To change the program: stop, edit, start again.

---

## Let an agent walk you through it

An agent cannot click the installers for you, and it should not: these need your administrator password and your decisions. It can keep your place and help you read error messages. Paste this into Claude Code or Codex started in the course folder:

> Read AGENTS.md and SETUP-FREE-SOFTWARE.md. I am installing Connected Components Workbench and then Do-more Designer on Windows for Labs 11 and 12. Walk me through one step at a time and wait for me to say what I saw before giving the next step. Do not run any installer, do not download anything, and do not change any Windows setting yourself. If what I see differs from the page, do not guess a fix: tell me the page said NOT CONFIRMED or was wrong, and help me write a feedback entry with scripts/feedback.py recording exactly what I saw. Never ask me for a password.

## When you are done

You are set up when:

- In CCW, a one-rung program runs on the simulated controller and the output follows the input.
- In Do-more Designer, the same one rung runs in the simulator.

Then start [Lab 11](labs/11-second-platform.md).

Record what really happened, including the steps that worked exactly as written:

```bash
python3 scripts/feedback.py new --lab lab-11 --section setup --reporter JP --kind wrong --severity major
```

## Removing everything

Uninstall each program from Windows **Settings > Apps**. CCW installs several Rockwell pieces alongside itself (RSLinx Classic, FactoryTalk Activation Manager); remove those the same way if you do not plan to install other Rockwell software. If you are going on to Part 2, leave them.
