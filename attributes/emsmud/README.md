# Emsenn MUD

The 2019 emsMUD world models live in [`data/records/mud-records`](data/records/mud-records). The [emsVerse source](content/text/documents/source-code.md) enters through the lobby. The [clearing draft](../../../../content/text/documents/articles/project-articles/emsmud-first-draft.md) enters through the grassy clearing. Each has its own map and keeps the exits from its source.

To load either world from a TAB checkout, mount this section's `data/records/mud-records` directory at `attributes/emsmud`. For example, from a disposable TAB checkout with Lua installed:

```sh
ln -s /absolute/path/to/emsenn-mud-services-section/data/records/mud-records attributes/emsmud
./fennel -e '(let [tab (require :tab) world (tab.make-thing :emsmud/dimensions/emsverse)] (world:load) (print (. (world.map:find-area world.map.start-area) :name)))'
```

Use `:emsmud/dimensions/clearing-draft` to load the clearing instead.
