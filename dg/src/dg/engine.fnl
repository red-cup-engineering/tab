;; Require the shared constructors without starting a clock or a socket.
{:make-basic-thing (. (require :basic-thing) :make-basic-thing)
 :make-maker (. (require :maker) :make-maker)
 :make-timer (. (require :timer) :make-timer)
 :make-dimension (. (require :dimension) :make-dimension)
 :make-area (. (require :area) :make-area)
 :make-object (. (require :object) :make-object)
 :make-map (. (require :map) :make-map)
 :make-changelog (. (require :changelog) :make-changelog)
 :make-mud-server (. (require :mud-server) :make-mud-server)
 :make-rpg-mud-client (. (require :rpg-mud-client) :make-rpg-mud-client)
 :make-garden-bed (. (require :garden) :make-garden-bed)
 :make-carrot (. (require :garden) :make-carrot)
 :util (require :util)}
