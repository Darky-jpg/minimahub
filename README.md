# MinimaHub — GitHub Pages site + Lua script hub

A static site you can host on **GitHub Pages** that hands out a one-line
`loadstring(game:HttpGet("..."))()` for Roblox Lua scripts stored in this repo.

```
minimahub-site/
├── index.html            # the site (landing page, copy buttons, docs)
└── scripts/
    ├── MinimaHub.lua     # the hub UI v1.2 (game tabs + client visuals, safe build)
    └── hello.lua         # minimal template for your own scripts
```

## Live

| | |
|---|---|
| Site | https://darky-jpg.github.io/minimahub/ |
| Repo | https://github.com/Darky-jpg/minimahub |
| Loadstring | `loadstring(game:HttpGet("https://raw.githubusercontent.com/Darky-jpg/minimahub/main/scripts/MinimaHub.lua"))()` |
| Version | v1.2 (from `MinimaHub_Merged_v1.2.lua`) |

## 1. Publish it

(Already done for `Darky-jpg/minimahub` — these are the steps to repeat or redo.)

```sh
git init
git add .
git commit -m "MinimaHub site"
git branch -M main
git remote add origin https://github.com/USERNAME/REPO.git
git push -u origin main
```

Then in the repo: **Settings → Pages → Source: Deploy from a branch → Branch: `main`, Folder: `/ (root)` → Save.**

Your site appears at `https://USERNAME.github.io/REPO/` after a minute or two.

## 2. Point the loadstring at your repo

Raw files are served from `raw.githubusercontent.com`, **not** `github.com/.../blob/...`
(that one returns an HTML page, which Luau can't run).

```
https://raw.githubusercontent.com/USERNAME/REPO/main/scripts/MinimaHub.lua
```

Use it in game:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/USERNAME/REPO/main/scripts/MinimaHub.lua"))()
```

In `index.html`, replace the two placeholders:

| Where | Placeholder | Replace with |
|---|---|---|
| `<script>` block, `RAW_BASE` const | `Darky-jpg/minimahub` | your repo path |
| hero loadstring (`loadline`) | the raw MinimaHub.lua URL | the full raw URL |

The "Copy loadstring" buttons and the "View source" link fill themselves in from
`RAW_BASE`, so one edit updates the whole page.

## 3. Add a script

1. Drop `myscript.lua` into `scripts/`.
2. Add a row in the **Scripts** section of `index.html` (copy the `hello.lua` row),
   and add its id to the `files` map in the page's `<script>`.
3. Push. Nothing else changes — the URL pattern is the same.

## Notes

- Scripts use standard Roblox APIs only, so they also run as a LocalScript in
  Studio for testing (`MinimaHub.lua` included).
- The included hub is v1.2: game tabs (Operation One, Murder Mystery 2, Prison Life,
  SCP Retro Breach, Ghoul RE, Other Games), lighting presets, colour correction,
  player list and diagnostics. No combat automation, ESP, movement exploits or
  remote code loading.
- GitHub Pages serves files over HTTPS; `raw.githubusercontent.com` does too, so
  executors that require HTTPS are fine.
- To force clients onto the newest version without cache issues, keep the file path
  stable and push — raw URLs are cached for about 5 minutes.
