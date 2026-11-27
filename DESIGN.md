# Moha’s creative playground

A profile that starts with a person, backs up the introduction with work, and makes starting a conversation easy.

## Animated banner

`assets/profile-banner.gif` places the portfolio’s original orange astronaut beside the introduction, with the same cloud shapes used on the homepage (`public/cloud_3.svg` and `public/cloud_4.svg`). Text stays fixed while the clouds gently drift and pulse behind it. `assets/profile-banner.png` is the still alternative.

The source astronaut is preserved unchanged as `assets/site-astronaut.gif`, copied from `public/img/flame.gif` in [RaymanMoha/mohagraphics](https://github.com/RaymanMoha/mohagraphics/blob/main/public/img/flame.gif). Original Git blob SHA: `ad0759e89bab7d9e2e89218873804e758a1c7dc7`.

The native renderer composites all 155 source frames, retaining their original timing and continuous loop. It scales the astronaut to fit the banner without regenerating or redrawing the character. Clouds use a seamless sinusoidal drift.

To regenerate on macOS with Swift and AppKit, from the repository root:

```sh
swift scripts/render-banner.swift .
```

The introduction and role information are also provided as ordinary README text. The portfolio is the source for project roles and contact destinations. No employment results, client metrics or performance scores are invented.

## Touch Bar example

The current Touch Bar gameplay GIF is copied unchanged from RaymanMoha/touchbar-playground at commit `6668c93ee36cf025166eae4457dbd47cb488cb8b` (`docs/images/boss-and-scoreboard.gif`). It is generated with that repository’s `scripts/render-game-gallery.sh` and uses a time-compressed example fight, followed by the sports scoreboard and next wave. The profile links to the main game repository and [merged game PR #2](https://github.com/RaymanMoha/touchbar-playground/pull/2); clone instructions use the default main branch. It uses synthetic demonstration states. The community character art and its MIT attribution are documented in that project's Assets directory. See [source and third-party notices](https://github.com/RaymanMoha/touchbar-playground/blob/main/THIRD_PARTY_NOTICES.md).

The Gemini-chan artwork copyright notice and MIT terms are preserved in [assets/antigravity-pet-LICENSE.txt](assets/antigravity-pet-LICENSE.txt). Codex and Claude character references belong to their respective owners. These are independent community adaptations, without company endorsement.

The former header and its renderer are available in Git history. The previous contribution SVG remains in the repository. Profile changes can be reverted through Git history.
