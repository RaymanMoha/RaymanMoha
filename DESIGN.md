# Moha’s creative playground

A profile that starts with a person, backs up the introduction with work, and makes starting a conversation easy.

## Visual direction

- Ink background, warm cream type, orange accents and a mint orbital trail.
- An original pixel astronaut nods to exploration and the playful Touch Bar project.
- Only the illustration moves. Essential text stays readable throughout the loop.
- The README keeps the same core information in text, independent of its images.
- Images are committed here, without visitor trackers or external statistics services.
- The public portfolio is the source for project roles and existing contact destinations. No employment results, client metrics or performance scores are invented.

## Regenerate the header

Install Python 3 and Pillow, then run:

```sh
python3 -m pip install Pillow
python3 scripts/render_header.py
```

The renderer uses macOS Arial and Andale Mono by default. On another system, set `PROFILE_FONT_DIR` to a directory containing those font files, or edit the font names in the script to installed alternatives.

Outputs: `assets/playground.gif` (looping) and `assets/playground.png` (still).

The Touch Bar demo is copied from RaymanMoha/touchbar-playground at commit e519f25. It uses synthetic demonstration states. The community character art and its MIT attribution are documented in that project's Assets directory. See [source and third-party notices](https://github.com/RaymanMoha/touchbar-playground/blob/main/THIRD_PARTY_NOTICES.md).

The Gemini-chan artwork copyright notice and MIT terms are also preserved locally in [assets/antigravity-pet-LICENSE.txt](assets/antigravity-pet-LICENSE.txt). Codex and Claude character references belong to their respective owners. These are independent community adaptations, without company endorsement.

The previous contribution SVG remains in the repository. Profile changes can be reverted through Git history.
