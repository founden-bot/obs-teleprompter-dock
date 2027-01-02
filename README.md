# OBS Teleprompter Dock

A free teleprompter that lives in an **OBS Studio Custom Browser Dock**: no plugin to install, nothing to compile, works on Windows, macOS and Linux with OBS Studio 30 or newer.

Your script scrolls inside the OBS window, so it never appears in your scene, your stream or your recording. Put the dock right under your camera and read while you look into the lens.

![The dock in mirror mode](docs/dock.png)


## Live Interactive OBS Dock Preview

Try the standalone dock directly in your browser and copy the one-click hosted OBS URL (`https://yapcam.cc/dock`) at **[founden-bot.github.io/obs-teleprompter-dock](https://founden-bot.github.io/obs-teleprompter-dock/)**.

## Add it to OBS in one minute

1. In OBS Studio open **Docks > Custom Browser Docks...**
2. Give the dock a name, for example `Teleprompter`.
3. For the URL, use either:
   - the hosted version, nothing to download: `https://yapcam.cc/dock`
   - or this repository's single file, fully offline: download [`teleprompter-dock.html`](teleprompter-dock.html) (or the file on the [latest release](../../releases/latest)) and use its file address, for example `file:///C:/Users/you/Downloads/teleprompter-dock.html` on Windows or `file:///Users/you/Downloads/teleprompter-dock.html` on macOS.
4. Click **Apply**, then drag the dock next to or under your camera preview.

Presets go in the URL: `?wpm=150&size=28&mirror=1`.

## Rehearse a video

Download the [offline dock](https://github.com/founden-bot/obs-teleprompter-dock/releases/download/v2.1.0/teleprompter-dock.html) and choose **Scripts**. Pick a language and a YouTube intro, LinkedIn update, course welcome or sales follow-up. Fill the brackets, press **Done**, then **Play**. **My original script** takes you back to your own draft. Each example keeps separate edits on this computer.

To open a particular example whenever OBS starts, add `?lang=ja&starter=course` to the file address. Use `en`, `de`, `ja` or `es` and `youtube`, `linkedin`, `course` or `sales`. The [filming kit](https://github.com/founden-bot/obs-teleprompter-dock/releases/download/v2.1.0/first-take.zip) includes the plain text versions, a ten-day shot list and a link for each hosted dock.

Away from OBS? [Rehearse the YouTube intro in a webcam recorder](https://yapcam.cc/teleprompter?mode=record&starter=youtube&utm_source=github&utm_medium=obs&utm_campaign=jan27_first_take). The browser has its own draft. Paste your edits there if you want to carry them over.

## Controls

| Key (click the dock first) | Action |
| --- | --- |
| `Space` | Play or pause |
| `Up` / `Down` | Speed up or slow down by 10 words per minute |
| `+` / `-` | Bigger or smaller text |
| `Home` | Back to the top |
| `E` | Edit the script (`Esc` to finish) |

Speed is set in **words per minute**, not pixels, so it stays the same whatever the dock size or text size. Most people speak to camera at 130 to 160 wpm; audiobook narrators read at a median of about 157 wpm ([reading-aloud-pace](https://github.com/founden-bot/reading-aloud-pace)).

**Mirror** flips the text for beam-splitter teleprompter glass.

## Privacy

The single file makes no network requests and has no analytics. Your script, speed and text size are saved in the dock's own local storage on your computer.

## Voice following

OBS gives its docks no microphone, so the offline file in this repository scrolls at the speed you set.

If you want the script to **move while you speak and wait while you pause**, the hosted dock at [yapcam.cc/dock](https://yapcam.cc/dock) has a **Follow Voice** button with two ways to hear you:

- **The microphone OBS records.** The dock talks to the WebSocket server that ships inside OBS Studio (28 and newer). Turn it on once under **Tools > WebSocket Server Settings**, press **Follow Voice** and paste the server password. Then pressing **Record** in OBS starts the script, stopping the recording stops it, and in between it moves at your words per minute while you speak. The dock only learns how loud the microphone is: no sound leaves OBS, and the password stays on your computer.
- **Your phone or your normal browser.** One of them listens and the script in OBS follows word by word, and catches up when you skip a line.

Voice is free 3 times a week (half an hour each) and unlimited with [Web Pro](https://yapcam.cc/pricing?utm_source=github&utm_medium=oss&utm_campaign=obs_teleprompter_dock). Scrolling at a set speed is free without limits. The hosted dock speaks English, Spanish, Portuguese, German, French, Japanese, Italian, Korean, Turkish and Indonesian. Setup guide: [yapcam.cc/obs-dock](https://yapcam.cc/obs-dock?utm_source=github&utm_medium=oss&utm_campaign=obs_teleprompter_dock).

On iPhone and iPad, [YapCam](https://apps.apple.com/app/id6809358324) records the video itself with the script under the lens following your voice in 33 languages.

Both are made by YapCam, the team that publishes this repository.

## Other ways to get a teleprompter in OBS

- **Native plugins** add a Teleprompter dock or source written in C++, for example [merkrahq/obs-teleprompter](https://github.com/merkrahq/obs-teleprompter). Pick one if you want the prompter as a scene source or controlled by OBS hotkeys; they need an install that matches your OBS version.
- **This dock** needs no install and keeps working across OBS updates, because a Custom Browser Dock is a standard OBS feature.

## License

MIT. See [LICENSE](LICENSE).
## 2027 Creator & Online Course Guides

- **Full step-by-step walkthrough (DEV Community):** [I Built a Single-File Offline Teleprompter Dock for OBS Studio (MIT HTML, No Plugin Needed)](https://dev.to/yapcam/i-built-a-single-file-offline-teleprompter-dock-for-obs-studio-mit-html-no-plugin-needed-38je)
- **Online Course & Hardware Guide (Elgato Prompter, NEEWER X14 III, OBS, Slide Notes):** [Best Teleprompter for YouTube & Online Courses (2027)](https://yapcam.cc/vs/best-teleprompter-for-youtube-and-courses-2027) · [DEV Community Guide](https://dev.to/yapcam/how-to-record-online-course-videos-with-natural-eye-contact-in-2027-slides-obs-ipad-glass-rigs-3f10)
- **January 2027 7 Days, 7 Videos Challenge Scripts:** [yapcam.cc/new-year-video-scripts](https://yapcam.cc/new-year-video-scripts) · [日本語ガイド (Note.com)](https://note.com/yapcam/n/n558b124fb0b6)
- **Send scripts directly from Claude, Perplexity, ChatGPT, or Gemini (free zero-auth MCP):** `https://yapcam.cc/api/mcp` ([setup guide](https://yapcam.cc/assistants))
## Creator Integrations & Localized App Store Hubs

- [YapCam for Canva Presentations](https://yapcam.cc/canva) (extract slide text, time speaking duration, and float a voice teleprompter)
- [YapCam for Raycast (macOS)](https://yapcam.cc/raycast) (time scripts, format notes, and control teleprompters from keyboard shortcuts)
- [YapCam for Elgato Stream Deck](https://yapcam.cc/stream-deck) (hardware button controls for play, pause, pace, and mirror mode)
- [Free Floating Teleprompter for Zoom, Meet & OBS](https://yapcam.cc/floating-teleprompter?utm_source=github&utm_medium=oss&utm_campaign=obs_teleprompter_dock)
- App Store localized hubs (iPhone, iPad & Apple Silicon Mac): [English](https://yapcam.cc/) · [Español](https://yapcam.cc/es) · [Português](https://yapcam.cc/pt) · [Français](https://yapcam.cc/fr) · [Italiano](https://yapcam.cc/it) · [Nederlands](https://yapcam.cc/nl) · [Deutsch](https://yapcam.cc/de) · [日本語](https://yapcam.cc/ja) · [Tiếng Việt](https://yapcam.cc/vi) · [Bahasa Indonesia](https://yapcam.cc/id) · [한국어](https://yapcam.cc/ko) · [Türkçe](https://yapcam.cc/tr)
- [2027 New Year Video Script Pack & 7 Days, 7 Videos Challenge](https://yapcam.cc/new-year-video-scripts) (8 ready-to-read scripts plus iOS App Store code `START2027` for the first month of YapCam Pro Yearly free through Feb 28, 2027)
- [All 10 On-Device Creator Video Apps by YapCam](https://yapcam.cc/apps) (voice teleprompter, auto captions, offline video transcriber, Target-MB compressor, noise remover, stabilizer, background remover, face blur, dual camera, and audio extractor)

## v2.0.0: OBS Recording Companion, Phone QR Unlock & 2027 Creator Script Pack

- **`yapcam-obs-sync.lua`** (MIT): Drop into OBS Studio (**Tools -> Scripts**) to log take counts and durations automatically alongside the YapCam dock.
- **`SCRIPTS_2027.md` & `scripts-2027.json`**: Ready-to-read YouTube channel launch, online course module, OBS livestream opener, and 60-second Short scripts timed for 140 to 150 WPM.
- **Voice-Following OBS Dock + Instant Phone Unlock**: Paste `https://yapcam.cc/dock` into **Docks -> Custom Browser Docks**. Connect OBS WebSocket once and the script auto-starts with OBS Record, follows your voice, and lets you unlock unlimited voice following via a phone QR code (Apple Pay / Google Pay) with zero card typing inside OBS.
- **January 2027 Launch Offers (through Jan 31, 2027)**:
  - **OBS & Windows Voice (`Web Pro Voice`)**: Code `START2027` takes **25% off** (**$7.49 once**, no subscription) at [yapcam.cc/pricing](https://yapcam.cc/pricing?utm_source=github&utm_medium=repo&utm_campaign=obs-v2-2027).
  - **Full Browser Web Pro**: 7-day free trial ($0 today), or **Lifetime for $36.75 once** with `START2027`.
  - **iPhone, iPad & Apple Silicon Mac App**: Redeem `START2027` (1 month free on Yearly) or `JAN2027` (2 weeks free on Monthly) at [yapcam.cc/new-year-video-scripts](https://yapcam.cc/new-year-video-scripts?utm_source=github&utm_medium=repo&utm_campaign=obs-v2-2027).

## January 2027 Offers & Native Mac/iOS Apps

- **YapCam for Mac on Setapp (Apple Silicon, macOS 26+):** Floats over full-screen Zoom, Keynote, Loom, and OBS with on-device voice following (7 free days on Setapp): https://setapp.com/apps/yapcam
- **YapCam on the App Store (iPhone, iPad & Apple Silicon Mac):** Free download with 33-language on-device voice following: https://apps.apple.com/app/id6809358324
  - Code `START2027`: first month of YapCam Pro Yearly free (through Feb 28, 2027)
  - Code `JAN2027`: first two weeks of YapCam Pro Monthly free (through Feb 28, 2027)
- **YapCam Web Pro (Windows, Intel Mac, OBS Dock, Browser Floating Window):** 7-day free trial ($0 due today) + code `START2027` auto-applied for 25% off through Jan 31, 2027 ($7.49 once for Web Pro Voice, $36.75 once for Lifetime): https://yapcam.cc/pricing
- **Free 2027 Educator, Podcaster & Sales-Video Script Pack (12 CC BY 4.0 scripts):** https://github.com/founden-bot/video-script-templates/releases/tag/v2027.4

## 2027 Multilingual Talking-Head Video Script Packs (6 Languages)

Ready-to-read spoken scripts for YouTube, LinkedIn, online courses, real estate, and B2B sales video in six languages (free CC BY 4.0, printable PDF + editable Word + 1-click browser voice teleprompter):

- **English (56 scripts):** [yapcam.cc/script-templates](https://yapcam.cc/script-templates) · [PDF](https://yapcam.cc/downloads/video-script-templates.pdf)
- **Español (11 scripts):** [yapcam.cc/teleprompter/es/guiones](https://yapcam.cc/teleprompter/es/guiones) · [PDF](https://yapcam.cc/downloads/guiones-yapcam.pdf) · [Word](https://yapcam.cc/downloads/guiones-yapcam.docx)
- **Deutsch (11 scripts):** [yapcam.cc/teleprompter/de/skripte](https://yapcam.cc/teleprompter/de/skripte) · [PDF](https://yapcam.cc/downloads/skripte-yapcam.pdf) · [Word](https://yapcam.cc/downloads/skripte-yapcam.docx)
- **Français (11 scripts):** [yapcam.cc/teleprompter/fr/scripts-video](https://yapcam.cc/teleprompter/fr/scripts-video) · [PDF](https://yapcam.cc/downloads/scripts-video-yapcam.pdf) · [Word](https://yapcam.cc/downloads/scripts-video-yapcam.docx)
- **Português (11 scripts):** [yapcam.cc/teleprompter/pt/roteiros](https://yapcam.cc/teleprompter/pt/roteiros) · [PDF](https://yapcam.cc/downloads/roteiros-yapcam.pdf) · [Word](https://yapcam.cc/downloads/roteiros-yapcam.docx)
- **日本語 (11 scripts):** [yapcam.cc/teleprompter/ja/daihon](https://yapcam.cc/teleprompter/ja/daihon) · [PDF](https://yapcam.cc/downloads/daihon-yapcam.pdf) · [Word](https://yapcam.cc/downloads/daihon-yapcam.docx)
- **Open Dataset (v2027.5):** [founden-bot/video-script-templates](https://github.com/founden-bot/video-script-templates/releases/tag/v2027.5)

**January 2027 Creator Offers (through Jan 31, 2027):** iPhone/iPad/Apple Silicon Mac App Store codes [JAN2027](https://apps.apple.com/redeem?ctx=offercodes&id=6809358324&code=JAN2027) (2 weeks free Monthly) and [START2027](https://apps.apple.com/redeem?ctx=offercodes&id=6809358324&code=START2027) (1 month free Yearly); Web Pro Desktop 25% off auto-applied (**START2027**) + 7-day free trial at [yapcam.cc/pricing](https://yapcam.cc/pricing?utm_source=github&utm_medium=oss&utm_campaign=obs_teleprompter_dock).
## Companion Creator Workflows (2027)

- **Apple Shortcuts Pack (iPhone, iPad & Mac):** [yapcam.cc/shortcuts](https://yapcam.cc/shortcuts) (1-tap Share Sheet from Apple Notes, ChatGPT, Notion, and Safari straight to iPhone 4K camera)
- **Alfred Workflow for macOS:** [yapcam.cc/alfred](https://yapcam.cc/alfred) (type `yc` for live 157 WPM timing and instant handoff)
- **VS Code, Cursor & Windsurf Extension (`.vsix`):** [yapcam.cc/vscode](https://yapcam.cc/vscode) (live status-bar WPM skipping frontmatter and code blocks)
- **Obsidian & Logseq Plugins (MIT):** [yapcam.cc/obsidian](https://yapcam.cc/obsidian) | [yapcam.cc/logseq](https://yapcam.cc/logseq)
- **YapCam for iPhone, iPad & Apple Silicon Mac:** [App Store](https://apps.apple.com/app/id6809358324) (codes `START2027` for 1 month free Yearly or `JAN2027` for 2 weeks free Monthly through Jan 31, 2027)
---

<!-- jan2027-switcher-matrix -->
## Switching From BIGVU, PromptSmart, CapCut, or Fixed-Speed Teleprompters (January 2027)

- **Side-by-side switcher guides:** [YapCam vs BIGVU ($24.99/mo)](https://yapcam.cc/vs/bigvu?utm_source=github&utm_medium=community&utm_campaign=jan2027_switcher&utm_content=obs-teleprompter-dock) · [vs PromptSmart Pro](https://yapcam.cc/vs/promptsmart-pro?utm_source=github&utm_medium=community&utm_campaign=jan2027_switcher&utm_content=obs-teleprompter-dock) · [vs CapCut 5,000-char limit](https://yapcam.cc/vs/capcut-teleprompter?utm_source=github&utm_medium=community&utm_campaign=jan2027_switcher&utm_content=obs-teleprompter-dock) · [OBS Studio Teleprompter](https://yapcam.cc/vs/obs-browser-teleprompter?utm_source=github&utm_medium=community&utm_campaign=jan2027_switcher&utm_content=obs-teleprompter-dock) · [YouTube & Online Courses](https://yapcam.cc/vs/best-teleprompter-for-youtube-and-courses-2027?utm_source=github&utm_medium=community&utm_campaign=jan2027_switcher&utm_content=obs-teleprompter-dock)
- **Try live with zero signup:** [Free voice-following browser teleprompter](https://yapcam.cc/teleprompter?utm_source=github&utm_medium=community&utm_campaign=jan2027_switcher&utm_content=obs-teleprompter-dock)
- **App Store Pro (iPhone, iPad, Apple Silicon Mac, separate purchase):** Redeem **`START2027`** for [1 full month free on Yearly](https://apps.apple.com/redeem?ctx=offercodes&id=6809358324&code=START2027) or **`JAN2027`** for [2 weeks free on Monthly](https://apps.apple.com/redeem?ctx=offercodes&id=6809358324&code=JAN2027) (through Feb 28, 2027).
- **Web Pro & OBS/Windows Voice (Stripe Checkout, separate purchase):** [7-day $0-today trial + 25% off with `START2027`](https://yapcam.cc/pricing?utm_source=github&utm_medium=community&utm_campaign=jan2027_switcher&utm_content=obs-teleprompter-dock) ($5.99/mo, $19/yr, $49 -> $36.75 once; OBS/Windows Web Pro Voice $9.99 -> $7.49 once, through Jan 31, 2027).

<!-- obs-streaming-ecosystem-2027 -->
## Adjacent Live-Streaming, Podcasting & Mobile Workflows

- **Elgato Stream Deck plugin (free, macOS & Windows):** [yapcam.cc/stream-deck](https://yapcam.cc/stream-deck?utm_source=github&utm_medium=community&utm_campaign=obs_streaming_pull) (8 actions for keys, pedals, and Stream Deck + dials, including OBS Record toggle)
- **Floating teleprompter for Streamlabs, Ecamm Live, Riverside & Zoom:** [Streamlabs](https://yapcam.cc/apps-with-teleprompter/streamlabs?utm_source=github&utm_medium=community&utm_campaign=obs_streaming_pull) · [Ecamm Live](https://yapcam.cc/apps-with-teleprompter/ecamm-live?utm_source=github&utm_medium=community&utm_campaign=obs_streaming_pull) · [Riverside.fm](https://yapcam.cc/apps-with-teleprompter/riverside?utm_source=github&utm_medium=community&utm_campaign=obs_streaming_pull) · [Zoom & Teams](https://yapcam.cc/floating-teleprompter?utm_source=github&utm_medium=community&utm_campaign=obs_streaming_pull) · [Podcasts & ad reads](https://yapcam.cc/teleprompter-for/podcasts?utm_source=github&utm_medium=community&utm_campaign=obs_streaming_pull)
- **Android app (Google Play):** [Teleprompter: Voice & Floating (YapScroll)](https://play.google.com/store/apps/details?id=cc.yapcam.yapscroll) (on-device Follow voice & floating overlay over any Android camera app)
- **Desktop Web Pro (7-day no-card trial & 25% off through Jan 31, 2027):** [yapcam.cc/pricing](https://yapcam.cc/pricing?utm_source=github&utm_medium=community&utm_campaign=obs_streaming_pull) (code `START2027`: $7.49 once for OBS/Windows Web Pro Voice or $36.75 once for Web Pro Lifetime)

## Course Instructors, Teams & Multilingual Playbooks (EN / DE / JA / ES)

- **Online Course Instructors & Faculty:** [yapcam.cc/education](https://yapcam.cc/education?utm_source=github&utm_medium=readme&utm_campaign=course_sales_multilingual_2027) and [Slide Notes to Teleprompter](https://yapcam.cc/slide-notes-teleprompter?utm_source=github&utm_medium=readme&utm_campaign=course_sales_multilingual_2027)
- **B2B Sales, Agencies & Executive Video Teams (5 or 15 seats, 7-day trial):** [yapcam.cc/teams](https://yapcam.cc/teams?utm_source=github&utm_medium=readme&utm_campaign=course_sales_multilingual_2027) and [Send-a-Script](https://yapcam.cc/send-script?utm_source=github&utm_medium=readme&utm_campaign=course_sales_multilingual_2027)
- **Localized Hubs & 2027 PDF Playbooks:** [Deutsch (yapcam.cc/de)](https://yapcam.cc/de?utm_source=github&utm_medium=readme&utm_campaign=course_sales_multilingual_2027) | [日本語 (yapcam.cc/ja)](https://yapcam.cc/ja?utm_source=github&utm_medium=readme&utm_campaign=course_sales_multilingual_2027) | [Español (yapcam.cc/es)](https://yapcam.cc/es?utm_source=github&utm_medium=readme&utm_campaign=course_sales_multilingual_2027) | [Download v2027.8 Playbooks](https://github.com/founden-bot/video-script-templates/releases/tag/v2027.8)

## January 2027 Talking-Head & Client Video Studios (Free in Browser)

Use the same voice-following engine right in your browser without installing anything:

- **Weekly Talking-Head Batch Studio (4 tracks x 4 episodes):** Record four weeks of LinkedIn founder updates, coaching Q&As, course modules, or remote pitches in one sitting at [yapcam.cc/weekly-video](https://yapcam.cc/weekly-video?utm_source=github&utm_medium=readme).
- **Solo-Professional Client Update & Proposal Studio (5 roles):** Paste 3 to 5 bullet points for founders, consultants, recruiters, realtors, or coaches and record a clean 1-to-3 minute client update with local lower-third branding at [yapcam.cc/client-video](https://yapcam.cc/client-video?utm_source=github&utm_medium=readme).
- **Mid-take Say again + Script-Matched Captions:** Press `R` (Say again) when you stumble mid-sentence; YapCam rewinds the script while recording continues, cuts the stumbled attempt locally in your browser with zero upload, and exports `.SRT` and `.VTT` captions spelled straight from your script at [yapcam.cc/teleprompter](https://yapcam.cc/teleprompter?utm_source=github&utm_medium=readme).

## 37 Live On-Device iOS Creator Apps (32 Shared Under One Pro) & Non-ChatGPT AI Setup

- **Claude Code / Desktop:** `claude mcp add --transport http yapcam https://yapcam.cc/api/mcp`
- **Gemini CLI:** `{"mcpServers":{"yapcam":{"httpUrl":"https://yapcam.cc/api/mcp"}}}`
- **Perplexity Pro / Max:** Settings -> Connectors -> Custom connector (Remote) -> `https://yapcam.cc/api/mcp`
- **Full MCP & Skill package:** https://founden-bot.github.io/yapcam-mcp-plugin/ · [`/llms.txt`](https://yapcam.cc/llms.txt)
- **YapCam iOS/iPad/Mac App:** [App Store](https://apps.apple.com/app/id6809358324?pt=128679637&ct=gh_obs_jan27&mt=8) (code `START2027` = 1 month free Yearly; One Pro unlocks 32 companion iOS apps locally on the same device: [yapcam.cc/apps](https://yapcam.cc/apps?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27))

### 13 Newly Live iOS Companion Apps (January 2027)
- **Yapscene** (Line learner & scene partner): [App Store](https://apps.apple.com/app/id6853919642?pt=128679637&ct=gh_obs_jan27&mt=8) · [Guide](https://yapcam.cc/self-tape?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27)
- **Yapconv** (Convert video & fix HDR): [App Store](https://apps.apple.com/app/id6854022592?pt=128679637&ct=gh_obs_jan27&mt=8) · [Guide](https://yapcam.cc/mov-to-mp4?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27)
- **Yapvoice** (Record voiceover & narration): [App Store](https://apps.apple.com/app/id6854039894?pt=128679637&ct=gh_obs_jan27&mt=8) · [Guide](https://yapcam.cc/voiceover-video?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27)
- **Yaptext** (Timed titles, hooks & callouts): [App Store](https://apps.apple.com/app/id6854052754?pt=128679637&ct=gh_obs_jan27&mt=8) · [Guide](https://yapcam.cc/add-text-to-video?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27)
- **Yaploop** (Repeat, Bounce & Crossfade): [App Store](https://apps.apple.com/app/id6854082633?pt=128679637&ct=gh_obs_jan27&mt=8) · [Guide](https://yapcam.cc/loop-video?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27)
- **Yapflip** (Mirror, Turn 90° & Straighten): [App Store](https://apps.apple.com/app/id6854103086?pt=128679637&ct=gh_obs_jan27&mt=8) · [Guide](https://yapcam.cc/rotate-video?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27)
- **Yaplive** (Live Wallpaper & MP4 Converter): [App Store](https://apps.apple.com/app/id6854112553?pt=128679637&ct=gh_obs_jan27&mt=8) · [Guide](https://yapcam.cc/live-photo-to-video?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27)
- **Yapmute** (Remove Audio & Silence Clips): [App Store](https://apps.apple.com/app/id6854167015?pt=128679637&ct=gh_obs_jan27&mt=8) · [Guide](https://yapcam.cc/mute-video?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27)
- **Yapfit** (No Crop 9:16, 1:1 & 16:9 Fit): [App Store](https://apps.apple.com/app/id6854178567?pt=128679637&ct=gh_obs_jan27&mt=8) · [Guide](https://yapcam.cc/resize-video?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27)
- **Yapsplit** (Cut Clips Into Equal Parts): [App Store](https://apps.apple.com/app/id6854219049?pt=128679637&ct=gh_obs_jan27&mt=8) · [Guide](https://yapcam.cc/split-video?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27)
- **Yappip** (Video Over Video & Reactions): [App Store](https://apps.apple.com/app/id6854221609?pt=128679637&ct=gh_obs_jan27&mt=8) · [Guide](https://yapcam.cc/picture-in-picture-video?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27)
- **Yapsharp** (Sharpen, Denoise & 4K Upscale): [App Store](https://apps.apple.com/app/id6854305177?pt=128679637&ct=gh_obs_jan27&mt=8) · [Guide](https://yapcam.cc/enhance-video?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27)
- **Yapsub** (Burn SRT & VTT Into Video): [App Store](https://apps.apple.com/app/id6854319950?pt=128679637&ct=gh_obs_jan27&mt=8) · [Guide](https://yapcam.cc/add-subtitles-to-video?utm_source=github&utm_medium=readme&utm_campaign=gh_obs_jan27)
## Companion Offline iPhone & iPad Video Apps (37 Apps, Code `START2027`)

Recording or editing away from OBS? YapCam's 37-app offline iOS suite runs 100% on-device with zero uploads and zero watermarks. Use Apple App Store offer code **`START2027`** for your **1st month free on Yearly** (YapCam Pro unlocks YapCam + 32 companion apps):

- Full suite directory & 1-tap `START2027` links: **[Offline iPhone Creator Suite](https://founden-bot.github.io/video-script-templates/ios-creator-suite.html)**
- Top tools: [YapCam Teleprompter](https://apps.apple.com/app/id6809358324) | [Yaptrim](https://apps.apple.com/app/id6852252003) | [Yapblur](https://apps.apple.com/app/id6852143718) | [Yaptitle Captions](https://apps.apple.com/app/id6852001741) | [Yaptwin Dual Camera](https://apps.apple.com/app/id6852051515) | [Yapsteady Stabilizer](https://apps.apple.com/app/id6852172370)

### Unscripted Calls, Webinars & Online Courses (Bullet-Point Mode)

Prefer short talking points instead of reading word-for-word? Launch YapCam's free browser [Bullet-Point Teleprompter](https://yapcam.cc/bullet-point-teleprompter?utm_source=github&utm_medium=readme&utm_campaign=jan2027_bullet_prompter) (6 timed 2027 presets for client calls, Zoom/Meet webinars, courses, YouTube, LinkedIn, and podcasts; zero sign-up; [CC-BY-4.0 outlines pack](https://founden-bot.github.io/video-script-templates/bullet-point-teleprompter-2027.html)).
