# Digital Garden

The [engine](src/dg/engine.fnl) returns constructors for the garden.
Loading it leaves the clock and socket stopped. A dimension owns its
objects and queues work for each tick. An area tracks its contents,
lookable objects and exits. A map keeps stable area identifiers across
edits. The RPG client uses the same area search as the object model.

## Offline tests

Run from the root of TAB with Lua 5.4 and LuaSocket installed.
Use an empty scratch directory for the map and changelog.

```sh
DG_TEST_DIR="$(mktemp -d)" lua fennel --add-fennel-path "$PWD/dg/src/dg/?.fnl" dg/test.fnl
```

The test uses an in-memory connection and verifies partial input,
the look command, disconnect cleanup, timer ordering, changelog
persistence and a map edit. Only open trusted local Fennel data.
