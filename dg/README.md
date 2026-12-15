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

## Walking and planting

A fresh map can start with the five GAZ rooms in `gaz.fnl`. Save that
table once with the map's save method before starting it. The foyer's
`out` exit leads to the hub. Use `move south` there to enter the garden.

A carrot seed starts in an area. Sowing it transfers it to a garden bed.
After four fifths of the expected six days, a call to `grow` asks the
steward whether it sprouted. Only a positive observation records a sprout.

## Bootstraps 0.1.0

At 2022-01-06T19:07:30+00:00, emsenn recorded "Rewrite the bootstraps code" with urgency "soon". The changes were recorded in this order, with times in UTC.

| Time | Change | Component |
| --- | --- | --- |
| 18:46:08 | Added | `bootstraps` |
| 18:46:23 | Added | `bootstraps.load-changelog` |
| 18:46:27 | Added | `bootstraps.save-changelog` |
| 18:46:32 | Added | `bootstraps.make-changelog-entry` |
| 18:46:37 | Added | `bootstraps.submit-changelog-entry` |
| 18:48:03 | Added | `bootstraps.ms-change` (Make & submit change) |
| 19:00:25 | Added | `bootstraps.load-data` |
| 19:00:33 | Added | `bootstraps.save-data` |
| 19:01:20 | Added | `bootstraps.make-plan` |
| 19:01:25 | Added | `bootstraps.save-plan` |
| 19:09:24 | Removed | `bootstraps.make-plan` |
| 19:09:28 | Removed | `bootstraps.save-plan` |
| 19:09:35 | Added | `bootstraps.ms-plan` |
| 19:12:02 | Added | `bootstraps.changelog.load` |
| 19:12:08 | Added | `bootstraps.changelog.save` |
| 19:12:58 | Removed | `bootstraps.load-changelog` |
| 19:13:02 | Removed | `bootstraps.save-changelog` |
| 19:16:22 | Removed | `bootstraps.make-changelog-entry` |
| 19:16:27 | Removed | `bootstraps.submit-changelog-entry` |
| 19:16:33 | Removed | `bootstraps.ms-change` |
| 19:16:42 | Added | `bootstraps.changelog.make-entry` |
| 19:16:47 | Added | `bootstraps.changelog.submit-entry` |
| 19:16:55 | Added | `bootstraps.changelog.ms-entry` |

## Separate worlds and workspaces

The early Digital Garden foyer and Okaga maps reused the same identifiers.
Choose a single world from `worlds.fnl` when initializing a fresh map. Never
merge the two by room ID. The server stays offline during construction.

```fennel
(local dg (require :engine))
(local worlds (require :worlds))
(local atlas (dg.make-map :rooms :map (dg.make-folder scratch)))
(atlas:save-map worlds.digital-garden)
(local server (dg.make-world "Digital Garden" atlas worlds.spawn.digital-garden))
```

Supply a fourth argument to `make-world` only when the host provides
`register` and `verify` methods. Each returns a profile with a name and
optional roles, or nil. The server stores no passwords. Use
`attach-editor` only for a client the host authorizes to edit its atlas.
The tests keep all connections in memory.

Teraum's old `teraum/eastlands/central-plains/west-kingsroad-2` start
belongs to the separate Teraum world. The Kingsroad and Fort Kelly rooms
come from that world. A host chooses its own spawn room and logging level.

`make-workspace` takes a trusted local filename stem. A workspace keeps
projects, operations, tasks, goals, beliefs, inventory and time entries
together. Load an existing workspace with `ws:load` and persist changes
with `ws:save`. Clocking in closes the previous interval for that person.

The empty Tabby map and goals list start as an empty atlas and an empty
workspace goal list. The kitchen prototype held one inventory. Use the
workspace inventory for it. The garden prompt was "Where does your best
energy each day go?"

## Early digital garden and InfoPonic System

*in midst of a million nightmares, a hold on one dream*

The garden began as a collection of digital resources tended through a
Fennel engine. Early builds used `fennel RUN.fnl` with a local Telnet
client on port 4242 or a REPL. The design called for chat channels, a
reference library, profiles with a `finger` command, colour, MXP and MSSP.

The GAZ InfoPonic System (IPS) organized information from gardening,
fermenting and other work. Its REPL entry point was `(local ips (require :ips))`.
It grouped projects, operations and tasks alongside a ledger and timesheet.
The plan included tracking time for acts within operations, tracking burrow
aquaponics, and eventually reporting weather. The workspace above carries
the project and time records forward.
