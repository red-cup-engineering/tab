;; The operator supplies account registration and verification. Secret
;; material never enters a client profile or the command registry.
(lambda attach-user [client provider]
  (fn enter [profile]
    (if (and profile (= (type profile.name) :string))
        (do
          (set client.name profile.name)
          (set client.roles (or profile.roles [:duckling]))
          (set client.mud-commands.login nil)
          (set client.mud-commands.register-user nil)
          (client:append-mud-output (.. "Welcome, " client.name ".")))
        (client:append-mud-output "Account unavailable.")))
  (fn client.mud-commands.login [self input]
    (let [(name proof) (input:match "^(%S+) (.+)$")]
      (enter (and name proof (provider:verify name proof)))))
  (fn client.mud-commands.register-user [self input]
    (enter (and (input:match "^%S+$") (provider:register input))))
  client)

;; Install these commands only on clients granted an editor by their host.
(lambda attach-editor [client atlas]
  (fn client.mud-commands.change-area [self input]
    (let [(key value) (input:match "^(%S+) (.+)$")
          room self.location]
      (if (and room value (or (= key :name) (= key :description)))
          (do (tset room key value) (room:save-area))
          (self:append-mud-output "Choose a name or description."))))
  (fn client.mud-commands.make-area [self input]
    (let [room self.location]
      (if (and room (input:match "^%S+$") (not (. room.exits input)))
          (let [item (atlas:make-map-item)]
            (set item.exits {:back room.id})
            (atlas:submit-map-item item)
            (tset room.exits input item.id)
            (room:save-area)
            (atlas:start-map)
            (self:append-mud-output (.. "New area: " item.id)))
          (self:append-mud-output "Choose an unused exit."))))
  client)

{: attach-user : attach-editor}
