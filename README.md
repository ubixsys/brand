# uBix brand

The family-wide brand for uBixSys and the uBix projects: the style guide every mark follows, the
marks that belong to no single project, and the community assets.

| Where | What |
|---|---|
| [guidelines.md](guidelines.md) | The tile, colours, type, small-size rules, social card and export sizes |
| [sheet/family.png](sheet/family.png) | Every mark side by side, at 112 px and at 24 px |
| [marks/ubixsys/](marks/ubixsys/) | The uBixSys mark (source of record) |
| [bellwether/](bellwether/) | Bellwether, the uBixSys Discord bot: icon and profile banner (source of record) |
| [community/discord/](community/discord/) | The Discord server's emojis and onboarding thumbnails |

## Which copy is the source

Each project's mark lives in **that project's repo**, under `docs/brand/`, and that copy is the
source. This repo only holds **renders** of them (the emojis and the sheet), regenerated from those
files by `./render.sh`:

| Project | Source of its mark |
|---|---|
| uBixShepherd | [ubixshepherd/docs/brand](https://github.com/ubixsys/ubixshepherd/tree/main/docs/brand) |
| uBixVault | [ubixvault/docs/brand](https://github.com/ubixsys/ubixvault/tree/main/docs/brand) |
| uBixGate | [ubixgate/docs/brand](https://github.com/ubixsys/ubixgate/tree/main/docs/brand) |
| uBixCore | [ubixcore/docs/brand](https://github.com/ubixsys/ubixcore/tree/main/docs/brand) |
| uBixReplikate | [ubixreplikate/docs/brand](https://github.com/ubixsys/ubixreplikate/tree/main/docs/brand) |
| uBixKelpie | [ubixkelpie/docs/brand](https://github.com/ubixsys/ubixkelpie/tree/main/docs/brand) |

The uBixSys mark, Bellwether and the community assets belong to no project, so their source is
here. The uBixSys website keeps a copy of the uBixSys mark for serving.

## Regenerating

```sh
./render.sh
```

Every PNG is a render of an SVG. The script expects the project repos checked out next to this one
and skips any that are missing. It needs `rsvg-convert` (librsvg); install IBM Plex Sans (weights
300 and 600) for the exact face.

## Use of the brand

See [TRADEMARKS.md](TRADEMARKS.md). In short: show the marks to talk about uBix accurately, not to
pass something else off as uBix.
