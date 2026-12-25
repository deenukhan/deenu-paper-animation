# Deenu's paper animation skill

**Type one sentence. Get a paper cut animation with sound.**

A free skill for Claude. Tell it what you want, like *"Make a dinosaur that folds up like paper and turns into a hen"*. It draws a first frame, changes it until you like it, then animates it in a paper cut, stop-motion style. You never write a prompt.

<p>
<img src="media/dinosaur.webp" width="32%" alt="A paper dinosaur folds itself up and opens as a hen">
<img src="media/giant-cat.webp" width="32%" alt="A giant paper cat pushes a tiny paper town off a table">
<img src="media/whale-island.webp" width="32%" alt="A paper island turns out to be the back of a whale">
</p>

*Pictures: Nano Banana 3. Video and sound: Seedance 2.6. Both on Runway. The previews above are small and silent; the real clips have sound.*

## What you need
- **Claude Code**, in the Claude desktop app (Code tab) or the terminal
- A **Runway plan that includes Runway MCP** (the connection to Claude). On 25 December 2026, [Runway's pricing page](https://runway.com/pricing) listed it on the Pro and Max plans only. Check the page before you pay for a plan.

The skill is free. The pictures and the video use your Runway credits. Pictures are cheap, so Claude makes them straight away and tells you what each one costs. The video costs much more, so Claude shows you the price and waits for your yes.

## Start
**1. Connect Runway.** In Claude, open Customize, then Connectors, then **Add custom connector**. Name it `Runway`, paste `https://mcp.runwayml.com/mcp`, and sign in to Runway. Don't pick "Runway Dev": that one is for developers.

**2. Install the skill.** In the Claude desktop app, open the **Code** tab and paste this. (The normal chat can't install a skill from a link.)
```
Install this skill for me: https://github.com/deenukhan/deenu-paper-animation
```

**3. Make your first video.** Start a new session and paste:
```
Use Deenu's paper animation skill. Make a dinosaur that folds up like paper and turns into a hen.
```

You get a first frame. Reply the way you would to a person:
```
Make him roar. Add a volcano.
```
```
I love it. Animate it.
```

## More to try
```
Use Deenu's paper animation skill. Make a kids' story about a small cloud that is scared of thunder.
```
```
Use Deenu's paper animation skill. Explain how a seed becomes a tree, in 9:16 for a Reel.
```
```
Use Deenu's paper animation skill. Make an ad for my tea brand. The photo of the packet is attached.
```
For an ad, read the label in the pictures before you say yes to the video. AI can get small print wrong.

## Good to know
- The usual result is one 7-second clip in 4:3. Ask for 9:16 or 16:9 if you need it.
- For a longer film, make several clips and join them in your editor.
- AI video is not perfect. Claude checks the pictures, and tells you what came out weak.
- Two videos from the same prompt are never exactly the same.
- The clips have paper sounds, with no voice and no text. Add those in your editor.

## If you're Claude: how to install this skill
When someone asks you to install this skill from this link:

0. If you can't run commands on their computer, you are probably in the normal Claude chat. Tell them to open the Code tab in the Claude desktop app and paste the same line there.
1. Put it in their skills folder. The folder name must be exactly `deenu-paper-animation`.
   - macOS/Linux: `git clone --depth 1 https://github.com/deenukhan/deenu-paper-animation.git ~/.claude/skills/deenu-paper-animation`
   - Windows (PowerShell): `git clone --depth 1 https://github.com/deenukhan/deenu-paper-animation.git "$env:USERPROFILE\.claude\skills\deenu-paper-animation"`
   - No git? Download https://github.com/deenukhan/deenu-paper-animation/archive/refs/heads/main.zip, unzip it, and rename `deenu-paper-animation-main` to `deenu-paper-animation` in the same skills folder.
   - Already there? Update it with `git -C ~/.claude/skills/deenu-paper-animation pull`
2. Check that `SKILL.md` is directly inside that folder.
3. Check that the Runway tools are available. If not, tell them to add the Runway connector.
4. Say it's installed, and that a new session will list it. If they want a video right now, read `SKILL.md` and follow it.

## What's inside
| | |
|---|---|
| `SKILL.md` | the steps Claude follows |
| `references/` | story shape, picture and video prompt templates, checks, two finished films with their prompts |
| `assets/style-reference.jpg` | the picture that sets the look |
| `scripts/frame_sheet.sh` | turns a video into one sheet of frames, so Claude can check it |

Made by [@neuraltech.ai](https://www.instagram.com/neuraltech.ai/)
