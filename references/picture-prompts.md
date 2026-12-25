# Picture prompts

Model: `nano-banana-3`, size `1K`. Give the style picture with the tag `style` for every new picture. Edits don't need it.

## Template
Keep the first and last paragraphs word for word, except for the shape, and for the text line in a brand ad (see `SKILL.md`). Fill in the middle ones.

```
Make a NEW picture in exactly the same hand-made look as @style: a coloured-pencil DRAWING first, paper second. The same clearly visible diagonal coloured-pencil strokes across every shape and the whole sky, the same rough drawing-paper texture, the same flat hand-cut paper layers with hair-thin shadows, the same soft chalky colours. Landscape 4:3, seen straight from the front. The pencil sky, #B5D7F6 to #93CAF5, fills the picture evenly right up to all four edges, with no pale border and no pale corners.

New scene: [the subject as a simple flat paper puppet from a picture book, its pose, which way it faces, where it stands, and its size as a part of the picture height]. It is made of only [number] big flat hand-cut pieces of drawing paper that overlap: [list the pieces]. Every piece is filled with ONE flat colour and even diagonal pencil strokes, with no modelling and no rounded light and shade. [Eyes, mouth, two or three drawn details.]

It stands on [ground and colour, or: it floats above ...]. Behind it, [two or three simple background shapes with colours]. The top third is open sky. Clean and not crowded.

[Colours allowed] only, with [accent] as the one strong colour [or, if the accent arrives later: no strong colour yet]. Do not show the pink palace, the fort or pink flowers from @style. [Exact counts: one cat only, two front paws, one tail.] Not a lookalike of any known character. No text, no letters, no numbers, no logos, no watermark. Not a 3D render, no relief, no smooth gradient, no plastic look, no gloss, no photo look.
```

For another shape, change "Landscape 4:3" and the `ratio` setting together. In a tall 9:16 picture, let the sky take the top half.

## Colours
| Use | Colour |
|---|---|
| Sky | pale blue pencil #B5D7F6 to #93CAF5, always daytime, even in space |
| Plants, hills | dusty green #5F8980, #547D4E |
| Ground, houses | cream, sand #F5C389 |
| Far things | grey-lilac #BDB9C6 |
| **One** accent | red #C44F56, rose #D9808A, sun yellow #EDB53C, terracotta #C8693F or orange #DE8A45 |

## Changing a picture
```
Edit @frame. Keep the same coloured-pencil drawing on rough drawing paper, the same framing, the same [subject, face, places, sizes], the same sky with bold visible diagonal pencil strokes.

Change only this: [the change].

[Counts and the "No text ..." line from the template.]
```

## The other three pictures
Usual order: `scene2`, `ending`, `peak`. References: the approved picture (tag it with the subject, for example `trex`), `style`, and any key picture that already shows something that must match, such as the storm from `scene2`. Start with "the same place as @trex, and exactly the same flat paper T. rex, same colour, same stripes, same eye".
- **`scene2`**: the same world with the new, bigger thing in it.
- **`peak`**: the exact moment of the surprise, half done. This matters most. If the joke is a biscuit breaking, draw two separate halves with a gap of sky between them. Without this picture the video model skips the moment.
- **`ending`**: the payoff, large, on a clean background.
