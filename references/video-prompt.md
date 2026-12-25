# Video prompt

Model: `seedance-2.6`. Four pictures as `referenceImages`: `scene1`, `scene2`, `peak`, `ending`.

## Template
Keep the first two paragraphs and the last one close to word for word. Change "landscape 4:3" together with the `ratio` setting: "tall 9:16" or "wide 16:9".

```
Animated flat 2D paper cut-out collage in coloured pencil, landscape 4:3, 7 seconds, one continuous take. Match the drawing, pencil strokes, paper texture and soft chalky colours of the reference pictures exactly. @scene1 is how scene 1 looks when finished. @scene2 is how scene 2 looks when finished. @peak is [the moment] in scene 3. @ending is the very last frame.

Movement rules: the camera is locked, straight from the front. Only the paper pieces move. Scenes build themselves piece by piece, a new flat paper piece about every quarter of a second. Each piece slides up from below or drops in from above, moves fast, slows softly and settles with a tiny wobble. Pieces stay flat, rigid cut paper that turns only at the joints, like a paper puppet. Nothing fades in or out, nothing morphs, nothing dissolves. Something is always moving; the picture never stands still for longer than a third of a second. The blue pencil sky fills the frame evenly to all four edges.

0 to 1.6 seconds, scene 1: from the very first frame [the subject and the ground] are already sliding in. [Name the pieces in order, and what lands last.]

1.6 to 3.2 seconds, scene 2: [what arrives, and how everything reacts].

3.2 to 4.8 seconds, scene 3: [the turn, one small action at a time, passing through @peak].

4.8 to 7 seconds, the ending: [the payoff], complete by 6.4 seconds, exactly like @ending. [One last small movement that lasts until the final frame.]

Sound: a soft paper slide or a crisp paper tap for every piece as it lands, [one sound per action], [the last sound]. No speech, no music.

[Exact counts: one T. rex only, two legs, one tail.] [When the accent colour may first appear.] No people. No text, no letters, no numbers, no logos, no human hands, no 3D render look, no glossy light, no photo look.
```

## What makes it work
- **Physical verbs only:** slides, drops, stacks, folds, tips, tears, snaps, springs open. Never "transforms", "appears" or "turns into". Those words make the model melt one shape into another.
- **Say how a scene leaves:** "the hills drop straight down out of the frame". Otherwise they fade.
- **Give a changing shape a paper reason.** Folding: "each fold is a stiff sheet flipping over on a straight crease, and after each fold it is smaller".
- **Count everything** that could double: paws, tails, houses, birds.
- **Sound is part of the joke.** A sudden quiet before the payoff works very well.
- One continuous take. Don't ask for cuts or camera moves.
