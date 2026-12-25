# YuanoAI · Photoshop Plugin

[中文](README.md) · **English**

Generate, outpaint, cut out, slice, find icons and slim files with Dreamina (Seedream) and ChatGPT right inside a Photoshop panel — no hopping between apps and copy-pasting. Works on Windows and macOS (UXP plugin).

**Free and open source. No API key, no separate metered billing.** You scan a QR code to log into your own Dreamina account and log into ChatGPT, so it spends the credits and subscription quota already sitting in your accounts — nothing is billed per token, and there is no developer key to apply for.

**[Download latest](https://github.com/Panghooo/YuanoAI/releases/latest)** · **[All versions and release notes](https://github.com/Panghooo/YuanoAI/releases)**

> The version number, release date and what changed in each build live in Releases only. The README never hard-codes a version, so you will not read a stale one. The line at the bottom of the panel's About page checks for updates too.

---

## Why there is no API

| | A typical API-based setup | YuanoAI |
|---|---|---|
| Credentials | Apply for an API key, add a card | QR code or account login, no key |
| Billing | Metered per token or per image | Spends the credits in your Dreamina account and your ChatGPT subscription quota |
| Membership perks | Not carried over | Carried over (e.g. a 0-credit tier included with an annual membership still applies) |
| What you can use | Only what the public API exposes | The same models and parameters you get in the web app / desktop client |

---

## Features at a glance

| Feature | What it does |
|---|---|
| [AI Edit](#ai-edit) | Select a region to change only that region, or change the whole image; reference images (5–9 depending on model) |
| [HD Restore](#hd-restore) | Free HD at roughly 2x, HD+ up to 2K / 4K / 8K, five detail-strength levels |
| [AI Outpaint](#ai-outpaint) | Extend one selected block, or fill all four edges at once across 6 aspect ratios |
| [AI Cutout](#ai-cutout) | One-click cutout on the current layer or selection, filled back automatically |
| [Icon Library](#icon-library) | Search three sources and place icons straight onto the canvas, with favourites |
| [Detail Page Slicing](#detail-page-slicing) | Slice into long detail-page images by guides, fixed height or layer groups |
| [File Slimming](#file-slimming) | Remove hidden and empty layers, rasterize smart objects, purge redundant data |

---

## AI Edit

<img src="docs/panel-main.png" width="420" alt="AI Edit page: model, size, three background modes and the cost of this run">

**How it works: with a selection it edits only that area, without one it edits the whole image**

1. **Option 1 · Change part of the image**: make a selection with the marquee, lasso or quick selection tool → describe the change in the prompt box (for example "swap in a light wood tabletop") → click Start. The result is blended back along a feathered edge and every pixel outside the selection stays untouched.
2. **Option 2 · Change the whole image**: make no selection at all, just write a prompt and click Start. The plugin treats the entire canvas as the target.

There is no mode switch to flip — having a selection or not is the only difference. The line above the button shows, live, whether this run is a local selection or the whole canvas, together with the canvas size, so you know exactly how much is about to change before you click.

- Five Dreamina models: 4.7 / 5.0 Lite / 5.0 Flash / 5.0 Pro / 5.5, working on either a selection or the full image
- 5.5 offers three background modes: auto / keep background / transparent. Transparent output is a bare asset placed at the centre of the canvas — drag it wherever you need it
- The reference area accepts a canvas selection, a local file or an image from the clipboard (5 with 4.7 and 5.0 Lite, 9 with 5.0 Flash / 5.0 Pro / 5.5), and you can reference any of them with @ in the prompt
- Feathering and a count of 1 to 4 images are supported
- You can also switch to ChatGPT, which uses your subscription quota

---

## HD Restore

<img src="docs/panel-hd.png" width="420" alt="HD Restore page: four upscale tiers, five detail-strength levels and restore history">

- Four tiers: HD basic upscale (free, roughly 2x), HD+ smart upscale at 2K / 4K / 8K, charged 1 / 2 / 4 credits per image
- Five detail-strength levels, from Faithful (fills in pixels only) to Rebuild (full re-render); the higher the level, the more it redraws
- Restores the whole canvas by default, or make a selection first to restore only that area; the result goes straight back onto the canvas
- Has its own restore history, kept separate from edit and cutout history

---

## AI Outpaint

<img src="docs/panel-expand.png" width="420" alt="AI Outpaint page: aspect ratios, model size and outpaint history">

- Select a block on the canvas to extend only that block, or leave nothing selected and all four edges get filled
- One-click canvas ratios: original / 1:1 / 3:4 / 9:16 / 4:3 / 16:9
- Two-step flow: when the canvas does not match the target ratio, the button first asks you to change the ratio, and only the next click starts the outpaint; if the result comes back smaller than the canvas, you are told the scale factor
- Progress is shown stage by stage (queued / generating / downloading / placing) and can be cancelled at any point

---

## AI Cutout

<img src="docs/panel-cutout.png" width="420" alt="AI Cutout page: one-click cutout for the current layer and cutout history">

- One-click cutout on the current layer or within a selection, filled back automatically when it finishes
- Charged per image (the example run is 1 credit); the unit price follows your account just like everywhere else
- Has its own cutout history, separate from edit history, so reviews never mix up

---

## Icon Library

<img src="docs/panel-icons.png" width="420" alt="Icon Library: Haier official, Iconify and iconfont as three sources">

- Three switchable sources: Haier official (1,120 icons), Iconify (200,000+) and iconfont (paste an SVG)
- Place any result straight onto the canvas, with size and colour following your current settings
- Favourite icons you use often and reuse them

---

## Detail Page Slicing

<img src="docs/panel-slice.png" width="420" alt="Detail Page Slicing: method, size, output and estimated slice count">

- Three slicing methods: by guides, by fixed height, by layer group
- Width presets of 750 / 790 / 1080 / 1500, JPG or PNG, adjustable quality
- Output either straight into a folder or into a new folder named from a prefix
- Shows the estimated slice count before it starts

---

## File Slimming

<img src="docs/panel-slim.png" width="420" alt="File Slimming: remove hidden layers, remove empty layers, rasterize smart objects, purge redundant data">

- Remove hidden layers / remove empty layers / rasterize smart objects / purge redundant data, with a per-item count of how many it would hit
- Save by overwriting the original or creating a copy, and the last choice is remembered

---

## Other

- Cards under More Features can be dragged into the order you want
- The line at the bottom of the About page is the update entry point: it reads "new version x.x.x · update now" when one exists, and "check for updates" otherwise

---

## Credits and quota

### How much this run costs

On the AI Edit page each model tier shows directly how many credits the run will cost (unit price × image count); HD Restore and AI Cutout print their cost on the respective cards and main button. On submit the figure is checked against the server-side quote, and if the quote is higher it stops before spending anything rather than charging first and explaining later.

Those unit prices are obtained by asking Dreamina for a quote: the plugin creates a scratch canvas named 「袁宇宙AI 报价缓存」 in your Dreamina account, submits a quote request for each tier (without running anything, spending credits or producing an image) and uses the replies only to fill in the ✦ number on the button. You can delete that canvas in Dreamina whenever you like; it is recreated the next time a price is missing.

### Account quota

<img src="docs/panel-accounts.png" width="420" alt="Settings page: Dreamina credit pools and ChatGPT subscription quota">

The Settings page lists the two accounts separately: Dreamina as two pools ("9 today + 493 expiring 2027-01-11") and ChatGPT as "96% of the 5-hour window / 77% weekly". There is no API key here and no billing page — everything spent comes out of what your accounts already have.

---

## Install

Windows and macOS follow the exact same steps; only the installer's file extension differs.

1. Requires Photoshop 2025 (26.0) or newer. Fully quit Photoshop before installing — if it is still running, the installer stops at the first step and does nothing. On Windows you never install Node.js yourself — if it is missing the installer downloads and sets it up (about 100 MB, 1 to 3 minutes, needs a network connection); macOS needs Node.js 22 or newer
2. Download the package for your platform from [Releases](https://github.com/Panghooo/YuanoAI/releases/latest): `yuanyuzhou-ai-<version>-win.zip` for Windows, `yuanyuzhou-ai-<version>-mac.zip` for macOS
3. **Unzip anywhere you like** (desktop, Downloads, drive D — all fine) and double-click the installer inside it:
   - macOS: 「一键安装.command」
   - Windows: 「一键安装.cmd」
4. Approve the single admin prompt (the panel is written into Program Files); once you see "installed", you are done
5. Restart Photoshop and open 「袁宇宙AI」 under Plugins; on first open the panel creates the working folder and starts the helper by itself. Scan the QR code to log into Dreamina; for the ChatGPT side just sign in from the panel — the helper installs and wires up the Codex CLI by itself

**Where things land — two places, the script sorts them out, you never pick a path.**

- **The panel** → Photoshop's own plugin folder:
  - Windows: `<Photoshop install dir>\Plug-ins\com.localstudio.smartedit`
  - macOS: `/Applications/Adobe Photoshop <version>/Plug-ins/com.localstudio.smartedit`

  This is the plugin location Photoshop has scanned since the CS days, so 2025 (26.0) and newer all pick it up, with no registry or manifest file needed. If several Photoshop versions are installed, the panel goes into each of them in one go.
- **The helper** → `Documents/袁宇宙AI-Win` (`Documents/袁宇宙AI-Mac` on macOS). The helper writes logs, stores its engines and updates itself; living inside `Program Files` would leave it fighting permissions and file locks, so it does not share a home with the panel. The script creates this folder for you.

**So the folder you unzipped can be deleted.** The installer tells you once it is done: removing that desktop/Downloads copy does not affect anything, and from then on you start the helper or uninstall from `Documents/袁宇宙AI-Win`.

> If you would rather not use the script, you can place the panel by hand: copy the `runtime\panel` folder into `<Photoshop install dir>\Plug-ins\`, rename it to `com.localstudio.smartedit`, and restart Photoshop (the panel works, but the helper will not be set up — not recommended).
> Do not drop the whole package into `Plug-ins` — that makes Photoshop load a second copy.

### Install from the terminal (optional)

If you would rather not double-click anything, one command does it all: fetch the latest build, verify size and SHA256, unzip to the default location, place the panel in Photoshop's `Plug-ins` and start the helper.

Windows (PowerShell):

```powershell
irm https://raw.githubusercontent.com/Panghooo/YuanoAI/main/install.ps1 | iex
```

macOS (Terminal):

```bash
curl -fsSL https://raw.githubusercontent.com/Panghooo/YuanoAI/main/install.sh | bash
```

Both default to `Documents/袁宇宙AI-Win` and `Documents/袁宇宙AI-Mac`. To change the location, add `-Dir "D:\Apps"` on Windows (`pwsh -File install.ps1 -Dir "D:\Apps"`) or use `YJ_DIR=~/Apps bash install.sh` on macOS. If `raw.githubusercontent` is unreachable the script falls back to jsDelivr by itself, and you can add a proxy if that still fails (Windows `-Proxy http://127.0.0.1:7899`). On Windows the installer takes care of Node.js too, so nothing has to be installed in advance; macOS needs Node.js 22 or newer.

---

## Upgrade

- **Update from the panel (recommended)**: click the line at the bottom of the About page and it compares version numbers; a newer build downloads immediately, is verified by both size and SHA256, and is written to disk when you quit Photoshop — you never go looking for a package. If the helper is not running it will first ask you to start it. Windows and macOS each pull their own package from the manifest, so neither ever installs the other's build.
- **Manual swap**: unzip a new package anywhere, quit Photoshop, double-click 「一键安装.cmd」 (`一键安装.command` on macOS) — it detects the existing install and writes straight back into `Documents/袁宇宙AI-Win`, keeping settings, sign-in state and edit history. The freshly unzipped copy can then be deleted.
- **An older package will not downgrade you**: if you run the installer from a build older than the one in `Documents/袁宇宙AI-Win`, it notices the newer home and installs from there instead.
- **A failed upgrade rolls back automatically**: the existing panel is backed up first, and if writing the new one fails part-way the old copy is put back. The panel then only reports "update did not finish" — it never leaves a half-written panel behind.
- **If an upgrade did fail**: every upgrade leaves a plain-text `诊断-<version>-<time>.txt` in `Documents/SmartEdit-Work/诊断` (written on success too) containing the target directory, the actual state of every `Plug-ins` location, the install log and the full log of that run; the run itself is recorded in `升级.log` in the same folder. Send those two back and the cause can be located without the user digging through install directories.

---

## Helper and working folder

The panel does not render anything itself. The actual work is done by a local helper (a Node background process) that drives the Dreamina and Codex CLIs. The two talk through a single folder — that folder is the working folder.

### Working folder

- **On first open the panel creates the working folder at `Documents/SmartEdit-Work` and binds to it directly.** No picking a directory by hand and no starting anything from a separate window. The folder is created if missing, and if the helper is not up the panel starts it.
- **The location is fixed and cannot be changed.** The button in Settings is "Open folder", which opens it straight in your file manager.
- The folder holds each job's input images, output images, request parameters and history. Deleting the folder deletes that history (the panel creates a fresh empty one next time it opens).
- Clearing works two ways: "keep 7 days / 30 days / never" is real automatic cleanup — the helper deletes edit records older than that every 30 minutes (finished ones only); "clear now" ignores the day count and empties everything in one go, asking once first.

### When the helper is not running

The status dot on the panel shows whether it is up. If it genuinely cannot start, the main button turns into a one-click repair: click it and the helper is restarted, with its install directory opened for you (it contains `run.log`). The panel remembers where the helper lives, so nobody has to type a path.

### What is inside `Documents/袁宇宙AI-Win`

Installing and upgrading both take a single double-click on the installer; nothing else needs touching. The top level holds exactly five files; everything else lives inside `runtime`:

- `一键安装.cmd` (one-click install): installs when nothing is present, upgrades when the plugin is already there, and reinstalls too. Settings, sign-in state and edit history are kept
- `启动助手.cmd` / `停止助手.cmd`: start or stop the background helper when the panel reports it is not running, or when you want it to stop; press start to bring it back
- `一键卸载.cmd`: removes the panel from `Plug-ins` and the autostart entry, shutting the running helper down first, and keeping the edit history (asks once before doing it). Once it finishes this folder can be deleted entirely
- `使用说明.txt`: the offline copy of these instructions
- `runtime`: where the panel, platform modules and internal scripts actually live (including the message script `msg.ps1`); it needs no attention and should not be moved on its own. The Node.js runtime is not inside the package on Windows — the installer puts it in `%LOCALAPPDATA%\YuanoAI\node`

The macOS package ships the same set as `.command` files, with the internal files at the same level.

If the panel says the helper is not running, use the repair button inside the panel first; if that fails, double-click the start-helper script. Running the installer twice only overwrites the same install, it will not create a second one.

---

## Repository layout

```
dist/        release packages (online updates pull from here, win and mac kept apart)
spec/        UI design specification (a fresh copy with every release)
docs/        panel screenshots used in the READMEs
update.json  update manifest: version, per-platform size / sha256 / download URL, release notes
README.md    Chinese readme
README.en.md this file
```
