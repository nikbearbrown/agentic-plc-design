# 01 — Getting Studio 5000 time

## Executive summary

**What this is.** The ways to get your hands on Studio 5000 and a controller emulator, what each costs, what your computer needs, how to install them, and how to avoid wasting a time-limited window.

**The short version.** Ask your employer first; a company machine with past job programs on it beats every other route and costs nothing. If that is not possible, the confirmed free route is a 30-day trial of the emulator, FactoryTalk Logix Echo, which still needs a matching copy of Studio 5000 from somewhere. A paid training subscription that includes Studio 5000 is the fallback.

**One correction to plan around.** It is widely repeated that Studio 5000 runs for about seven days without a licence. Rockwell's own text does not promise that for design software, and its download page asks for a serial number before it will give you the installer at all. **Do not build your sprint on the seven-day idea.** Details below.

**UNVERIFIED.** Nobody working on this course has installed Studio 5000 or Logix Echo. The facts here were read from Rockwell's pages on 2026-12-01, with the page named beside each. Terms change. Confirm with a Rockwell distributor before you commit time or money.

**Do not start this lesson's install section until** you have passed the [decision point](00-decision-point.md) and ticked the list at the top of [the sprint](08-the-sprint.md).

---

## The routes, best first

| Route | Cost | What you get | The catch |
|---|---|---|---|
| **1. Employer machine** | Nothing | Real Studio 5000, your shop's versions, and past job programs to read | You have to ask, and you work where the machine is |
| **2. Employer licence on your own computer** | Nothing to you | Studio 5000 at home | Licence terms and IT policy decide; many shops will say no |
| **3. Logix Echo 30-day trial, plus Studio 5000 from route 2 or 4** | Free for the emulator | A pretend controller to download to | Echo is only the controller. It needs a compatible Studio 5000 to program it |
| **4. Distributor evaluation licence** | Reported free, with a business reason | Studio 5000 for a limited time | Reported by a third party as 30 days; **not confirmed** on Rockwell's site. Call a distributor and ask |
| **5. Paid training subscription** | A monthly fee | Remote access to real Studio 5000 and an emulator | Check what the licence allows; it is for learning, not for work on a customer's job |
| **6. Grace period after install** | — | Not a plan | See below |

### About the seven-day grace period

What Rockwell's own help says: "When activation fails, the product will still operate for a seven-day grace period," followed by a warning that products used for design "may or may not provide a grace period" ([FactoryTalk Activation Manager help](https://www.rockwellautomation.com/en-us/docs/factorytalk-activation-manager/5-01-00/help-ditamap/configure-the--fta--server/network-connectivity-failure.html)). The grace period exists to keep a licensed plant running when its licence server is unreachable. It is not a free trial. And Rockwell's download centre shows Studio 5000 as "available by serial number," so without a purchased or trial serial you may not be able to get the installer in the first place. No free trial of Studio 5000 itself was found on Rockwell's product page.

### If your employer services older panels

A free edition of RSLogix 500 is reported (third party) to cover the MicroLogix 1000 and 1100 only. If your shop still looks after those, ask before spending time on it.

## Step 1: ask (no clock running)

Have this conversation before anything else. It is also the first step of [lesson 06](06-reading-existing-programs.md).

1. May I use a company machine with Studio 5000 for study, read-only, offline?
2. Which Studio 5000 versions do we use, and for which controllers?
3. Do we have Logix Echo or the older Logix Emulate?
4. Is there a spare licence, or a distributor contact who arranges evaluation licences?
5. What is the policy on company software on a personal computer?

Write the answers down. Question 2 decides which version you install, whichever route you take.

## Step 2: check your computer (no clock running)

Read from Rockwell's release notes for the versions current on 2026-12-01.

| | Studio 5000 Logix Designer | FactoryTalk Logix Echo 4.00 |
|---|---|---|
| Windows | 11 Professional or Enterprise, 64-bit. Version 39 lists Windows 10 only in its long-term enterprise editions | 11 Professional or Enterprise. **Windows 10 is not on the list** |
| Windows Home | Not listed | Not listed |
| Processor | 4 cores minimum, 8 recommended | 2.2 GHz Core i3 or faster |
| Memory | 8 GB minimum, 16 GB recommended | 8 GB |
| Free disk | Version 38: 30 GB. Version 39: 64 GB | 4 GB |
| Also needs | Installs its own supporting pieces (licence manager, FactoryTalk Linx) | .NET 8.0 |

Sources: [Logix Designer 39 release notes](https://compatibility.rockwellautomation.com/GeneratedReleaseNote.aspx?v1=66857), [38.02 system requirements](https://www.rockwellautomation.com/en-us/docs/studio-5000-logix-designer/38-02/releasenotesmainenu-ditamap/system/system-requirements.html), [Logix Echo 4.00 release notes](https://compatibility.rockwellautomation.com/GeneratedReleaseNote.aspx?v1=66077).

Plainly: this wants a recent Windows 11 Pro laptop with 16 GB of memory and a lot of free disk. If yours is Windows Home or Windows 10, sort that out before any trial starts. A work laptop needs IT's agreement.

## Step 3: choose versions that match (no clock running)

Two rules.

**The emulator and Studio 5000 must agree on a version.** Echo pretends to be a specific controller at a specific firmware revision, and Studio 5000 must be the same major version.

| Echo emulates | Firmware revisions listed on 2026-12-01 |
|---|---|
| ControlLogix 5580 | 33 through 38 |
| CompactLogix 5380 | 36 through 38 |
| ControlLogix 5590 | 38 only (needs Echo 4) |

No version 39 emulated controller was listed on that date. So for the sprint, **pair Echo 4.00 with Studio 5000 version 38** (or 36 or 37), not 39, unless that has changed. This pairing is read from Rockwell's firmware list, not from a Rockwell sentence saying so; confirm it when you request the trial. Version 39 also brought a new licensing scheme, which is one more reason to avoid it for a first sprint.

**Match your employer if you can.** If your shop builds on version 36, learn on 36.

For the sprint project, choose a **CompactLogix 5380** or **ControlLogix 5580** controller, since those are what Echo can pretend to be.

## Step 4: install (the clock starts here)

Go back to the checklist at the top of [the sprint](08-the-sprint.md). Every line ticked? Then:

1. **Get your serial numbers or trial.** For Echo, use the "Try it now" request on [Rockwell's Logix Echo page](https://www.rockwellautomation.com/en-us/products/software/factorytalk/designsuite/logix-echo.html). For Studio 5000, use whichever route you settled in Step 1.
2. **Download from Rockwell's download centre**, the [Product Compatibility and Download Center](https://compatibility.rockwellautomation.com/Pages/home.aspx), using the serial number. Download sizes were not visible without a serial; expect many gigabytes and start the download the day before.
3. **Install Studio 5000 Logix Designer first.** Accept the supporting pieces it offers. Restart when asked.
4. **Install Logix Echo second.** Rockwell's notes say that if you do it the other way round you must run a repair script (`LogixEchoSystemConfigurationUtility.ps1`, as administrator) and restart. Installing Studio 5000 first avoids that.
5. **Install the emulated controller firmware** for the controller family and revision you chose in Step 3. It is a separate, small download on the same site.
6. **Activate** using the licence manager the installer added, following the instructions that came with your trial or licence.

The exact screens are **NOT CONFIRMED**. Follow Rockwell's installer and write down where it differs from this list.

### Known trouble, from Rockwell's Echo 4.00 release notes

| What you see | What to do |
|---|---|
| Antivirus removes `nats-server.exe` during the Echo install | It is part of Echo. Ask whoever manages your antivirus to allow it; do not switch protection off |
| Echo will not start or cannot be reached | Echo and FactoryTalk Linx both want the same network port (44818). In FactoryTalk Linx, turn off "Listen on EtherNet/IP encapsulation ports" |
| Adding or starting an emulated controller hangs | It is checking out a licence. Rockwell says the licence server can take several minutes |
| Echo was installed before Studio 5000 | Run the repair script named in step 4 as administrator, then restart |
| You want to uninstall | Remove the emulated firmware packages first, then Echo |

## Step 5: prove it works

This is session 1 of [the sprint](08-the-sprint.md).

1. Start Logix Echo. Add one emulated controller of the family and revision you chose. Switch it on.
2. Start Studio 5000. Make a new project for the same controller and revision.
3. Add one rung: one contact, one coil.
4. Find the emulated controller in the communication browser, download to it, and put it in run.
5. Toggle the contact's tag and watch the coil.

When that works, you are set up, and [lesson 02](02-project-anatomy.md) is next.

## Using the agent

- **Use it** to keep your place through the install and to help you read an error message you paste in.
- **Do not let it** run installers, change Windows settings, enter a serial number or handle a password. Do not ask it which versions are compatible: it will answer from memory, and the table above was already out of date the day after it was written. Rockwell's download centre is the authority.

## Done when

- You know which route you are using, how long it lasts, and the date it ends.
- You know your employer's Studio 5000 versions.
- Your computer meets the table in Step 2.
- A one-rung project runs on an emulated controller.
- Everything on this page that turned out wrong is in [feedback](../feedback/README.md).
