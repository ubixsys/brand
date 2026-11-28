# uBix brand guidelines

How every uBix mark, wordmark and card is built. A new mark follows these rules and is checked
against [the family sheet](sheet/family.png) before it is picked.

## The tile

- A square on a 32 × 32 grid, filled uBixSys blue **`#0f62fe`**. Sharp corners: no rounding.
- Shapes on it are white **`#ffffff`**, at **100 %** or **55 %** opacity. No other colours.
  A cut-out is the tile blue drawn over white.
- Lines are 3 units wide with square caps; blocks sit on whole or half units.
- Keep the important shapes inside a circle of radius 14 around the centre: Discord, GitHub
  avatars and others crop the tile to a circle.

## One idea per mark

Each mark says one thing, written in a comment in its SVG and in its project's
`docs/brand/README.md`:

| Mark | Idea |
|---|---|
| uBixSys | Four squares, two bright and two faint: the family grid every mark grows from |
| uBixShepherd | A crook over a 2 × 2 flock: the one voice, and the agents it keeps in their lanes |
| uBixVault | Four key shares around a seal, one faint: a threshold of shares unseals the vault |
| uBixGate | A square door on a threshold with light coming through: one way in, every call checked |
| uBixCore | The 2 × 2 grid grown to 3 × 3, the core lit at the centre |
| uBixReplikate | One source fanned out to several namespaces |
| uBixKelpie | A working dog, front on: pricked ears, alert eyes, a long muzzle |
| Bellwether | A plain bell whose clapper is the family's faint square: the one that leads |

## Distinct at small sizes

Every mark must still be recognisable at **24 px**, and no two may share a silhouette at 16 px.
Decisions already made to keep them apart:

- Only uBixShepherd uses an arch (the crook). uBixGate's door is straight-topped for that reason.
- The 2 × 2 grid is uBixSys's and the flock in uBixShepherd; uBixCore grows it to 3 × 3 rather
  than reusing it.
- Bellwether's bell is filled, not outlined: an outlined bell read as uBixGate's door.
- uBixKelpie has a muzzle: without one the head read as a cat.

## Wordmark

**IBM Plex Sans**: `uBix` in weight 300, the product name in weight 600, `#161616` on light
backgrounds (`#e3e8ec` on dark). In SVG it is live text that falls back to Helvetica Neue, then
Arial. The full name is always used: uBixReplikate, not Replikate.

## Social card

1280 × 640. Background `#151b21`, an 8 px uBixSys-blue bar along the top, the tile at (80, 80)
scaled to 120 px, the wordmark at 112 px, a one-line tagline at 40 px in `#b3bec7`, and a small
diagram of what the product does in the lower third. Lines in the diagram use `#2f7fb0`,
`#4a6ee8`, `#8a4fc0`, `#b8406f`, `#7fbfa4`, with `#e0a43a` for the one thing that matters.

## Website accents

www.ubixsys.com gives each product an accent (IBM Carbon colours). Light theme, then dark:

| Product | Light | Dark |
|---|---|---|
| uBixVault | `#0f62fe` | `#4589ff` |
| uBixReplikate | `#007d79` | `#08bdba` |
| uBixCore | `#8a3ffc` | `#a56eff` |
| uBixShepherd | `#d02670` | `#ff7eb6` |
| uBixKelpie | `#1192e8` | `#33b1ff` |
| uBixGate | `#198038` | `#42be65` |

Accents are for the website and diagrams. The marks themselves are always uBixSys blue.

## Export sizes

| Use | Size |
|---|---|
| Project icon PNG (`docs/brand/icon.png`) | 512 × 512 |
| uBixSys mark, Bellwether avatar | 1024 × 1024 |
| Logo PNG | 160 px high |
| Social card | 1280 × 640 |
| Discord emoji | 128 × 128 |
| Discord profile banner | 1360 × 480 (17 : 6; the avatar covers the bottom-left corner) |
| Discord onboarding thumbnail | 256 × 256 |

## A new mark, step by step

1. Draft it privately (ubixsys-docs, under the project) on the 32-unit tile, with its idea in a comment.
2. Add it to a copy of the family sheet and check it at 24 px against every other mark.
3. When it is first shown anywhere, move it to the project's public `docs/brand/` (icon, logo,
   social card, SVG and PNG, README) with a `TRADEMARKS.md`, and run `./render.sh` here so the
   emoji and the sheet pick it up.
