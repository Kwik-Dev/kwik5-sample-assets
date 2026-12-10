# kwik5-sample-assets

One Kwik book, **`demo`**, with one page per kind of asset the editor's **Asset View** lists, so each
page of the manual's *Asset View* chapter (`kwik5-document/content/kwik_editor/assets/`) has a
runnable project behind it.

| page | asset on disk | class on the layer | what it demonstrates | manual page |
| `audio` | `audios/short/Crickets.wav`, `audios/short/Thunder.wav`, `audios/long/Gentle-Rain.mp3`, `audios/long/Tranquility.mp3` | page-level `audio` components (`components/audio/audios/{short,long}/*.lua`), declared in the scene as `audios = { long = …, short = … }` | the audios table, its short/long split, and one props file per sound | `audio.md` |
| `sprites` | `sprites/uma.png` + `sprites/uma.lua` (8 frames) | `sprite` on `rect_0`, the sheet packed as TexturePacker, eight frames, sequence `default` count 8 | the sheet pair, `sheetInfo = sprites/uma.lua`, and the sequence data the class carries — the state `spritesheet.md` ends in | `spritesheet.md` |
| `particles` | `particles/particleTest.lua` (emitter) + `particleTest*.png` (textures) | `particles` on `rect_0` | the emitter/temperature pair: the table lists the texture, the class names the emitter | `particles.md` |
| `syncText` | `audios/sync/alphabet.mp3` + `audios/sync/alphabet.txt` | `sync` on `readMe`, plus a page-level `sync` audio component | a narration and its transcription, `sentenceDir = sync/alphabet`, `audios = { sync = { "alphabet" } }` | `sync.md` |
| `video` | `videos/myvideo/kwikplanet.mp4` | `video` on `rect_0` | a clip in a sub-folder, so the row reads `videos/myvideo/kwikplanet.mp4` | `video.md` |

Every asset is linked in `App/demo/assets/model.lua`:

```
audios   audios/short/Crickets.wav        → audio          (page level)
         audios/short/Thunder.wav         → audio
         audios/long/Gentle-Rain.mp3      → audio
         audios/long/Tranquility.mp3      → audio
         audios/sync/alphabet.mp3         → syncText       (page level)
syncs    audios/sync/alphabet.mp3         → syncText/readMe
videos   videos/myvideo/kwikplanet.mp4    → video/rect_0
particles particles/particleTest.lua      → particles/rect_0
sprites  sprites/uma.png                  → sprites/rect_0   sheetInfo = sprites/uma.lua
```

## Where the media came from

Copied byte-for-byte from **`kwik5-sample-books/Solar2D/App/asset/assets/`** — the book the
manual's screenshots were taken from. `diff -r` against that folder is identical for `audios/`,
`sprites/`, `particles/` and `videos/`; nothing here is generated, resized or renamed. The project
kept `thumbnails/` and `www/` out: they are not one of the five Asset View kinds this book covers.

## How it was made

The template is `kwik new` (template `db9d7c6a`, plugin `20261210-1115`); everything after it is the
CLI, no hand-written project files:

```bash
kwik book new demo audio sprites particles syncText video
# sprites: the class is imported, not rendered — see gap 1 below
kwik page add sprites --book demo \
  --layer <kwik5-sample-books>/Solar2D/App/replacement/components/sprite/layers/bg.lua \
  --layer <kwik5-sample-books>/Solar2D/App/replacement/components/sprite/layers/rect_0.lua@sprite \
  --replace replacement=demo --force
kwik asset link uma.png rect_0       --class sprite    --book demo --page sprites
kwik layer add  rect_0               --class particles --asset particleTest.lua --book demo --pages particles
kwik layer add  readMe               --class sync      --asset alphabet.mp3     --book demo --pages syncText
kwik layer add  rect_0               --class video     --asset kwikplanet.mp4   --book demo --pages video
kwik layer add  rect_0                                                          --book demo --pages audio
kwik asset link Crickets.wav     --class audio --type short --book demo --page audio
kwik asset link Thunder.wav      --class audio --type short --book demo --page audio
kwik asset link Gentle-Rain.mp3  --class audio --type long  --book demo --page audio
kwik asset link Tranquility.mp3  --class audio --type long  --book demo --page audio
kwik asset link alphabet.mp3     --class audio --type sync  --book demo --page syncText
kwik book remove book --force          # the template's own book; demo is the only one left
```

The `page add --layer` above is the one place this project takes a donor class: `kwik layer add
--class sprite` writes `book = ""` into the generated module, and the class resolves its sheet as
`"App/"..M.book.."/assets/"..filename`, so that class cannot load any sheet (gap 1). The donor's
sprite class is the manual's own end state — `uma.png`, `sheetInfo = sprites/uma.lua`,
`sheetType = "TexturePacker"`, `numFrames = 8`, sequence count 8 — and `--replace replacement=demo`
points its `book` at this book. The other four pages are fresh CLI output.

Two steps are missing from that list on purpose, both consequences of gap 2 below: `assets/model.lua`
was deleted once the writer had produced an unparseable file, and the particles link was then
re-applied with `kwik asset link particleTest.lua rect_0 --class particles` so the file was recreated
one section per line.

The template's own setup notes (Photoshop exporter, first project, simulator skins) are kept in
[`docs/TEMPLATE-README.md`](docs/TEMPLATE-README.md).

## Verify it

```bash
kwik book                                # demo, with the five pages
kwik asset --book demo                   # every file, grouped by folder
kwik asset show --book demo              # model.lua: name, path, links
kwik asset check --book demo             # exits 0
kwik run .                               # boots on page `audio`
kwik run . --follow                      # boots on whichever page env.page names
```

`kwik run` always opens `env.page` from `Solar2D/main.lua`; there is no CLI flag for "boot page p".
The five pages were therefore each booted by setting `env.page` in that one file, running
`kwik run . --follow`, and reading the console — the file is committed at `env.page = "audio"`.
Every page logged `onInit`, and every log was checked for `Failed to find`, `Error`, `ERROR:`, `attempt to`
and `traceback`: zero hits on all five (including `sprites`, which loads `App/demo/assets/sprites/uma.png`).
`kwik doctor` reports no problems.

A fresh clone is not yet a kwik project — the template gitignores `.kwik/project.json`, as its sibling
sample repos do. Make the clone one, then the commands above answer identically:

```bash
git clone git@github.com:Kwik-Dev/kwik5-sample-assets.git && cd kwik5-sample-assets
kwik new . --force --git keep    # merges the template's missing files, leaves the tree alone
kwik book                        # demo, five pages
```

## Known gaps in the CLI, found while building this

Gap 1 is the reason the `sprites` page imports a class instead of rendering one; the rest were left
unpatched, so the fixture is not hiding them.

1. **A generated class keeps `book = ""`, and a sprite class needs it.** `classes.render` never fills
the `{{book}}` placeholder (`layer_sprite.lua` is the only template that uses it). The class resolves
its sheet as `"App/"..M.book.."/assets/"..filename`, so `kwik layer add --class sprite` produces a
page that boots but draws nothing: the Simulator logs
`rect_0_sprite.lua:101: Failed to find image 'App//assets/sprites/uma.png'` and then
`Error sheet is emptry`. This is not specific to `sheetType` — the image path is built before the
branch, so the CLI's default `uniform-sized` fails too. No CLI verb reaches `M.book`
(`kwik layer set rect_0 --class sprite book=demo` writes `properties.book`, not `M.book`). The
fixture works around it with `kwik page add --layer … --replace replacement=demo` (see above).
2. **The model writer can splice an invalid section.** With several sections on one line — the
   template's `local M = { audios = {}, sprites = {}, videos = {} }` — inserting `particles` after
   `videos` writes no separating comma and `assets/model.lua` stops parsing. Deleting `model.lua` and
   letting `kwik asset link` recreate it (one section per line) avoids it; this project's file was
   built that way, so its section order is the order the links were applied, not the canonical one.
3. **`layer set` only reaches `M.properties` and `M.layerOptions`.** The page-level audio props file
   keeps `type = ""` where `sync.md` shows `type = "sync"`, and the sync class keeps the template's
   `textProps.filename = "sync/sentence.txt"` although the real transcription is
   `sync/alphabet.txt` (`sentenceDir` does point at `sync/alphabet`, which is what the class reads).
   The same limit means a sequence's frame count can only reach this project through an imported
   class — which is how `sprites` got its `default` sequence of 8.

One more thing the pages do not do: the `audio` page declares and links its four sounds, but
`kwik asset link` writes `autoPlay = false` and the fixture binds no action, so nothing plays until
an action is wired — which is the flow `commands.md` covers, not the assets chapter.
