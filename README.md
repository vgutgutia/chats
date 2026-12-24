<h1 align="center">chats</h1>

<p align="center">
  <strong>One home screen for all your open Claude Code and Codex chats.</strong><br>
  See which ones are working, which are done, and which need you. Click one to jump to it.
</p>

<p align="center">
  <img src="assets/demo.gif" width="800" alt="The chats dashboard: a chat finishes, gets opened, and a new chat is started and renamed">
</p>

## Install

Paste this into Terminal:

```sh
curl -fsSL https://raw.githubusercontent.com/vgutgutia/chats/main/install.sh | bash
```

Then run:

```sh
chats
```

Want to look around first? `chats --demo` fills it with made-up chats.

**You need** a Mac, Apple's Terminal app, and an up-to-date [Claude Code](https://claude.com/claude-code) or [Codex](https://github.com/openai/codex). If Python is missing, the installer tells you how to get it. There is nothing else to install.

## What the cards say

| Card | Meaning |
|---|---|
| `◐` **Working** | It's busy, and for how long |
| `●` **Waiting for you** | It finished. Bright means you haven't looked yet |
| `?` **Has a question for you** | It asked you something |
| `!` **Needs you** | It's stuck until you respond, such as on a permission prompt |
| `○` **Ready** | A new chat with no messages yet |

You also get a Mac notification when a chat finishes or needs you while you're looking at something else.

## Keys

The mouse works everywhere. If you prefer the keyboard:

| Key | Does |
|---|---|
| `1` to `9` | Jump straight to that chat |
| arrows, then `enter` | Pick a chat and open it |
| `n` / `c` | New Claude chat / new Codex chat |
| `r` | Rename |
| `x` | Close (it asks first) |
| `q` | Quit the dashboard. Your chats stay open |

**Tip:** the first time, say yes when it offers to put your chats in one window as tabs. If `chats` is the first tab, <kbd>⌘</kbd><kbd>1</kbd> always brings you back to it.

## Permissions

macOS may ask to let Terminal control **System Events**, and to turn on Terminal under **Privacy & Security → Accessibility**. `chats` uses these to see which tab is in front, and to open, close and merge tabs.

## Settings

Optional. Create `~/.config/chats/config.json` with any of these, then restart `chats`:

```json
{
  "claude_command": "claude",
  "codex_command": "codex",
  "short_names": true
}
```

- **`claude_command`** and **`codex_command`** are what a new chat runs, so you can add your own flags.
- **`short_names`** turns long chat titles into 1 to 3 word names.

## Privacy

`chats` reads the session files that Claude Code and Codex already keep on your Mac. It has no server, account or tracking.

One feature goes online: short names. It sends each chat's title and the start of its latest reply, **including Codex chats**, to Claude Haiku through your own `claude` command, which uses a little of your Claude usage. Set `"short_names": false` to turn it off.

## Update or uninstall

To update, run the install command again. An open dashboard switches to the new version by itself.

To uninstall:

```sh
rm -r ~/.local/bin/chats ~/.config/chats
```

## License

[MIT](LICENSE)
