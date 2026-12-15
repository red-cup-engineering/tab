;; Require the shared constructors without starting a clock or a socket.
(local dg {:make-basic-thing (. (require :basic-thing) :make-basic-thing)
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
 :make-workspace (. (require :workspace) :make-workspace)
 :attach-user (. (require :resident) :attach-user)
 :attach-editor (. (require :resident) :attach-editor)
 :make-folder (. (require :folder) :make-folder)
 :make-log (. (require :log) :make-log)
 :make-dictionary (. (require :dictionary) :make-dictionary)
 :make-data-handler (. (require :data-handler) :make-data-handler)
 :util (require :util)})

;; Build an offline world from a host-selected atlas. The host controls
;; startup, storage and whether an account provider exists.
(lambda dg.make-world [name atlas spawn ?provider ?port]
  (let [dimension (dg.make-dimension)
        rooms (atlas:start-map)
        server (dg.make-mud-server ?port (dimension:make-thing))]
    (set dimension.name name)
    (set dimension.spawn-room (assert (. rooms spawn) "Unknown spawn room"))
    (set server.atlas atlas)
    (table.insert server.mud-client-models dg.make-rpg-mud-client)
    (when ?provider
      (table.insert server.mud-client-models
                    (fn [client] (dg.attach-user client ?provider))))
    server))

dg
