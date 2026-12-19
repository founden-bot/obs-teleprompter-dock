# OBS Teleprompter Dock

A free teleprompter that lives in an **OBS Studio Custom Browser Dock**: no plugin to install, nothing to compile, works on Windows, macOS and Linux with OBS Studio 30 or newer.

Your script scrolls inside the OBS window, so it never appears in your scene, your stream or your recording. Put the dock right under your camera and read while you look into the lens.

![The dock in mirror mode](docs/dock.png)

## Add it to OBS in one minute

1. In OBS Studio open **Docks > Custom Browser Docks...**
2. Give the dock a name, for example `Teleprompter`.
3. For the URL, use either:
   - the hosted version, nothing to download: `https://yapcam.cc/dock`
   - or this repository's single file, fully offline: download [`teleprompter-dock.html`](teleprompter-dock.html) (or the file on the [latest release](../../releases/latest)) and use its file address, for example `file:///C:/Users/you/Downloads/teleprompter-dock.html` on Windows or `file:///Users/you/Downloads/teleprompter-dock.html` on macOS.
4. Click **Apply**, then drag the dock next to or under your camera preview.

Presets go in the URL: `?wpm=150&size=28&mirror=1`.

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

OBS's built-in browser has no access to the microphone, so no browser dock inside OBS can listen to you; inside OBS this dock scrolls at the speed you set.

If you want the script to **follow your voice** (it moves as you speak, waits when you pause, and catches up when you skip a line):

- The hosted dock at [yapcam.cc/dock](https://yapcam.cc/dock) has a **Follow voice** button that hands your script to a floating teleprompter in Chrome or Edge, which listens while OBS keeps recording your camera. Its interface speaks English, Spanish, Portuguese, German, French, Japanese, Italian, Korean, Turkish and Indonesian. Setup guide: [yapcam.cc/obs-dock](https://yapcam.cc/obs-dock).
- On iPhone and iPad, [YapCam](https://apps.apple.com/app/id6809358324) records the video itself with the script under the lens following your voice in 33 languages.

Both are made by YapCam, the team that publishes this repository.

## Other ways to get a teleprompter in OBS

- **Native plugins** add a Teleprompter dock or source written in C++, for example [merkrahq/obs-teleprompter](https://github.com/merkrahq/obs-teleprompter). Pick one if you want the prompter as a scene source or controlled by OBS hotkeys; they need an install that matches your OBS version.
- **This dock** needs no install and keeps working across OBS updates, because a Custom Browser Dock is a standard OBS feature.

## License

MIT. See [LICENSE](LICENSE).
