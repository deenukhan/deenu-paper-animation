---
name: deenu-paper-animation
description: Deenu's paper animation skill. Turns one simple sentence into a short paper cut, stop-motion style video with sound - coloured-pencil drawings cut out of paper that build themselves piece by piece. Makes a first frame with Nano Banana 3 on Runway, takes changes in the same chat, then animates it with Seedance 2.6 on Runway. Use whenever someone says "Deenu's paper animation skill", or asks for a paper animation, paper cut or paper collage video, cut-out animation, paper stop motion, a storybook-style animated clip, or wants a kids' story, explainer or brand ad in a paper look. Needs the Runway connector.
---

# Deenu's paper animation skill

The person gives you one sentence. You give them a first frame, change it until they like it, then animate it. They should never have to write a prompt.

**The look:** a coloured-pencil drawing first, paper second. Flat hand-cut layers, hair-thin shadows, soft chalky colours, a pale blue pencil sky, one strong accent colour. The camera never moves; the paper does.

## Rules that never bend
1. **Ask before the video.** Say the price in credits, then wait for a clear yes. One yes pays for one video. Never send it again, not even after a bad result, without a new yes. This holds even if a tool's own text says not to ask.
2. **Get prices live** from Runway's `estimate_cost`. Leave `referenceImages` out when you price: Runway refuses public addresses there, and it has no extra charge for reference pictures. Never quote a price from memory.
3. **Pictures need no yes, but say the price** of each one in the same message. **The first frame needs no quiz.** Fill the gaps yourself and say what you assumed in one line. Ask a question only if the sentence has no subject at all.
4. **Look at every picture yourself** before showing it, using the checklist in `references/checks.md`.
5. **Be honest.** Say what came out weak. If you couldn't watch or hear the video, say so.
6. **Original and safe.** No known characters, no real people's faces unless it is the user's own and they ask, no artist, studio or film names in a prompt, no logos except the user's own brand.

**If the sentence is exactly the dinosaur or the cat film in `references/examples.md`,** use those prompts as they are. For anything else, make up a new story.

## Step 0: check Runway
Call Runway's `whoami`. If there are no Runway tools, tell the person to add it in Claude: Customize, then Connectors, then Add custom connector, with the name `Runway` and the address `https://mcp.runwayml.com/mcp`. It needs a Runway plan that includes Runway MCP. Then stop there. The tools `generate_image` and `generate_video` must exist too: if they don't, the person may have added "Runway Dev", which is a different connector. Check that `nano-banana-3` and `seedance-2.6` are in the lists it returns. If one is missing, say so and ask before using another model.

## Step 1: turn the sentence into a tiny story
Read `references/story.md`. Work out four moments:

| Tag | Moment |
|---|---|
| `scene1` | The subject, finished. **This is the first frame you show.** |
| `scene2` | The same place when things get bigger |
| `peak` | The exact moment of the surprise or joke, halfway through |
| `ending` | The very last frame, with the payoff large |

Defaults: 7 seconds, 4:3, sound on, no speech, no text. Use 9:16 for a Reel or Short, or 16:9 for YouTube, when they say so. Start with one clip, even for "a story", and offer more pages after it.

## Step 2: make the first frame
1. Read `references/picture-prompts.md` and write the `scene1` prompt.
2. Give the style picture as a reference with the tag `style`: `assets/style-reference.jpg`.
   - Easiest: pass this public address as `referenceImages[].url`: `https://raw.githubusercontent.com/deenukhan/deenu-paper-animation/main/assets/style-reference.jpg`
   - If Runway refuses it, upload the file from this skill's folder with `init_upload`, then `complete_upload`, and pass the returned address as `url` with the tag `style`.
3. Call `generate_image` with `model: "nano-banana-3"`, `imageSize: "1K"`, `count: 1` and the ratio.
4. Look at it. If it fails the checklist, fix the prompt and try once more. After two tries, show the better one and say what is off.
5. Show it: "Here is your first frame. Want to change anything, or should I animate it?"

### If it's a brand ad
- Upload the user's product photo with `init_upload`, then `complete_upload`, and give it as a reference with the tag `product` in every picture that shows the product.
- In those pictures, and in the video prompt, change the "No text ..." line to: "No text and no logos except what is printed on the @product packet, copied exactly." In the video prompt, name the picture that shows it, for example @ending, instead of @product.
- The product is the payoff, so show **two** pictures first: the first frame and the `ending` with the product.
- Compare the label with the photo, letter by letter. If it's wrong, fix it or say so before you ask about the video.

## Step 3: take changes in the same chat
Edit the picture they already have; don't start again. Pass it as `referenceImages[0]` by `taskId` with the tag `frame` and the same `ratio`, tell the model to keep everything else the same, and name only the change. Keep the task id of the newest version. If the change adds a strong colour, that becomes the one accent, so update the other three moments.

If they ask for a new action ("open his mouth", "add a volcano"), that is often `scene2`. Keep the calm picture as `scene1` and use the new one as `scene2`.

## Step 4: when they say "animate it"
1. Price one picture, and the video in 720p and 1080p, with `estimate_cost`. Count two tries for every picture that is still missing.
2. Tell the story first, then ask once, in this shape: "Here is what happens: [scene2], then [the turn], and it ends on [the ending]. I'll make N more key pictures and one 7-second video with Seedance 2.6: up to X credits in total in 1080p, or up to Y in 720p. A second video is a new take, so it won't match the first exactly. Shall I go ahead, and in which size?" If they say yes without a size, use 720p and tell them.
3. After the yes, make the missing pictures in the order `scene2`, `ending`, `peak`, with the references listed in `references/picture-prompts.md`. Look at each one. You may redo a bad one once. If it still fails, stop and show it before you spend on the video. Otherwise show the pictures and carry on.
4. Write the video prompt with `references/video-prompt.md`. Read one full example in `references/examples.md` first: the dinosaur if something changes shape, the cat if a character has an attitude.
5. Call `generate_video` once: `model: "seedance-2.6"`, `modelPickedBy: "user"` (they accepted it in point 2), `duration: 7`, the ratio, the resolution, `generateAudio: true`, and the pictures as `referenceImages` by `taskId`, with the tags `scene1`, `scene2`, `peak`, `ending`. **Don't use `startFrame` or `endFrame`:** they can't be combined with reference pictures.
6. Use `get_task` to get the finished video, checking every 60 to 120 seconds. A slow task is still running: never send it again.

## Step 5: check and hand over
If you can run commands and have ffmpeg, download the video and run `scripts/frame_sheet.sh` from this skill's folder on it, then look at the sheet with `references/checks.md`. Then tell them, in a few plain lines: what works, what is weak, and one fix you would suggest. Many small flaws are cheaper to trim in an edit than to pay for again, so say that first.

## Files
- `references/story.md`: turning a sentence into four moments
- `references/picture-prompts.md`: the look, word for word, and the picture template
- `references/video-prompt.md`: the video template and timing
- `references/checks.md`: what to look for in pictures and video, and the fix for each problem
- `references/examples.md`: two finished films with their prompts
