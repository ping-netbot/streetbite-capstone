# StreetBite brand note

Everything here comes from the app's own theme (`flutter_app/lib/core/theme/app_colors.dart`), so the
identity and the product cannot drift apart.

## The mark

A rounded tile in the primary orange, with a bite taken out of the top-right corner and a small amber
crumb left behind. The bite is the name made literal, and the crumb is the part of the meal that gets
left on the plate. The wordmark sets "Street" in ink and "Bite" in the primary colour, one word, no
space, capital B.

| File | What it is | Where it is used |
| --- | --- | --- |
| `streetbite_logo.png` | Horizontal lockup, dark wordmark, transparent background | README, documents, this deck |
| `streetbite_logo_dark.png` | The same lockup with a white wordmark | Dark backgrounds, deck cover |
| `streetbite_mark.png` | The tile on its own, transparent background | Small square spaces |
| `streetbite_icon.png` | The tile with a white S, for launcher and store art | Icon source (not yet applied) |
| `streetbite_mark.svg` | Vector version of the tile | Any size, print |

All of them sit in `flutter_app/assets/images/branding/` and are declared under `assets:` in
`flutter_app/pubspec.yaml`.

## Colours

| Name | Hex | Role in the app |
| --- | --- | --- |
| Primary | `#FF6B35` | Buttons, the mark, the "Bite" half of the wordmark, section accents |
| Primary dark | `#E04E1B` | Pressed states, the second half of the journey, dark-mode accents |
| Secondary | `#F7B32B` | Offers, the crumb, highlights and the amber accent bar |
| Tertiary | `#2EC4B6` | Confirmations, success states, the "already done" accent |
| Ink | `#14141A` | Body text, dark background |
| Dark surface | `#1F1F27` | Cards on the dark theme |
| Light background | `#FFF8F2` | Page background on the light theme |
| Muted text | `#7A7A85` | Secondary text, captions |
| Success | `#2E9E5B` | Order placed, saved |
| Error | `#D64545` | Validation, failed request |

The rule is one accent per surface: orange for the action, amber for the offer, teal for the
confirmation. Nothing is recoloured for decoration.

## Type

The app ships no custom font: it uses the Material 3 type scale on the platform default face (Roboto
on Android, San Francisco on iOS). That keeps the binary small and the text native on both systems.
Documents and the deck use Arial, because it opens the same everywhere, and keep the same hierarchy:
one bold headline per slide, sentence-case labels, body text no smaller than 10 pt.

## Using the mark

* Clear space around the lockup is at least the height of the crumb, on every side.
* Minimum size: 24 px tall for the tile, 96 px wide for the lockup. Below that, use the tile alone.
* Put the dark wordmark on light backgrounds and the white wordmark on dark ones. Never place either
  on a mid-tone photo.
* Do not stretch, rotate, outline, drop-shadow or recolour the mark, and do not rebuild the wordmark in
  another font. If a new size is needed, scale the existing file.
* The launcher icon is still the Flutter default. `streetbite_icon.png` is the source to generate it
  from; regenerating it is on the open list in the README.

## Presentation

`docs/presentation/streetbite-capstone-deck.pptx` is the editable deck, with the exported
`streetbite-capstone-deck.pdf` beside it. Sixteen 16:9 slides in three parts, matching the brief:
development and planning (planning, architecture, patterns, build order, quality, honest status), the
app feature showcase (the core journey, the feature map, two features in depth), and the developer
introduction. It uses the colours and the mark above rather than a default template.
