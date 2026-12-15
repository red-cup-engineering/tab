-- Exercise one room through TAB's real resource loader without opening sockets.
local fennel = require("fennel")
table.insert(package.searchers, fennel.searcher)
local tab = require("tab")
local make = tab["make-thing"]
local dimension = make("sys/dimension", {systems = {}})
dimension:load()
local map = make("vr/mapper", {["area-list"] = {"emsmud/areas/clearing"}})
map:load(dimension)
local clearing = assert(map["find-area"](map, "emsmud/areas/clearing"))

local room = make("vr/area", {
   name = "the Test Room",
   description = "A bare room for proving the engine works. Walls, floor, ceiling, nothing else.",
   grammar = {article = ""},
   exits = {}
})
assert(room:fname() == "the Test Room")
assert(room:describe():find("bare room", 1, true))

local car = make("vr/object", {
   name = "red car",
   grammar = {noun = "car", adjectives = {"red"}}
})
car:move(room)
local search = room["search-contents"]
local matches = {room}
assert(search(room, "car", matches) == matches)
assert(#matches == 2 and matches[2] == car, "a match must be appended once")
assert(search(room, "red car")[1] == car)
assert(#search(room, "blue car") == 0, "adjectives must describe the object")
assert(search(room, "car")[1] == car)

car:move(clearing)
assert(#search(room, "car") == 0)
assert(search(clearing, "car")[1] == car)

local help = tab["lookup-command"]("help")
local client = {message = function(self, text) self.last = text end}
help(client, "tab")
local answer = client.last
assert(answer:find("Things with Attributes and Behaviors", 1, true))
help(client, "tabby")
assert(answer == client.last)
help(client, "list")
assert(client.last:find("tab,", 1, true))
assert(client.last:find("okaga", 1, true))
help(client, "okaga")
assert(client.last:find("starship", 1, true))
print("TAB room, object search and help passed")
