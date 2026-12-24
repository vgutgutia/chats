<h1 align="center">chats: a dashboard for Claude Code and Codex sessions</h1>

<p align="center">
  <strong>Keep all your open Claude Code and Codex chats organized on one screen, in the Mac Terminal.</strong><br>
  See which ones are working, which are done, and which need you. Click one to jump to it.
</p>

<p align="center">
  <img src="assets/demo.gif" width="800" alt="The chats dashboard: a chat finishes, gets opened, and a new chat is started and renamed">
</p>

`chats` is a free, open-source terminal dashboard for people who run several AI coding agents at once. It finds every Claude Code and Codex session open in Apple's Terminal app, shows its status live, and takes you to the right tab with one click or key. You don't need tmux, and you keep starting chats the way you do now.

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

One feature goes online: short names. It sends each chat's title, **including Codex chats** (often your first message), to Claude Haiku through your own `claude` command, which uses a little of your Claude usage. Set `"short_names": false` to turn it off.

## Questions

**How do I manage multiple Claude Code sessions at once?**
Run `chats` in its own Terminal tab. Every open session gets a card with a short name, its status and its latest reply.

**How do I know when Claude Code is finished or waiting for me?**
The card changes to "Waiting for you", "Has a question for you" or "Needs you", and you get a Mac notification if you're looking at something else.

**Does it work with Codex too?**
Yes. Claude Code and Codex each get their own section. If you only have one of them, you only see that one.

**Do I have to start my chats from it?**
No. It finds chats you already opened in Terminal.

**Does it work with iTerm2, Ghostty, tmux, Windows or Linux?**
No, only Apple's Terminal app on a Mac.

**Does it show old chats?**
No, only open ones. To bring back a closed chat, use `claude --resume` or `codex resume`.

## Update or uninstall

To update, run the install command again. An open dashboard switches to the new version by itself.

To uninstall:

```sh
rm -r ~/.local/bin/chats ~/.config/chats
```

## License

[MIT](LICENSE)
