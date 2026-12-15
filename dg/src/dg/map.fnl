(local dictionary (require :dictionary))
(local area (require :area))
(local util (require :util))

(lambda make-map [?file ?name ?base]
  (let [name (or ?name :map)
        file-name (or ?file name)
        file (if (and ?base ?base.folder (not ?base.folder-name))
                 (.. ?base.folder "/" file-name) file-name)
        map (dictionary.make-dictionary file name ?base)
        I (util.make-string-inserters name)
        submit (I.I :submit- :-item)
        store (. map submit)
        rooms {}]
    (tset map name rooms)
    (tset map (I.I :make- :-item)
          (lambda make-map-item [self ?label ?description]
            {:id (util.make-id (util.collect-keys (: self (I.P :load-))))
             :creation-time (os.time)
             :name (or ?label :area)
             :description (or ?description "This is an area.")}))
    (tset map submit
          (lambda submit-map-item [self entry]
            (let [id (or entry.id (util.make-id (util.collect-keys (: self (I.P :load-)))))]
              (set entry.id id)
              (store self id entry)
              {id entry})))
    (tset map (I.P :start-)
          (lambda start-map [self]
            (each [id item (pairs (: self (I.P :load-)))]
              (let [base (or (. rooms id) (when self.dimension (self.dimension:make-thing)))
                    room (if (. rooms id) base (area.make-area nil base))]
                ;; Keep transient occupants and their functions out of the
                ;; persisted record. Reopening an atlas keeps live occupants.
                (each [key value (pairs item)]
                  (if (or (= key :contents) (= key :lookables))
                      (when (not (. rooms id))
                        (tset room key (collect [k v (pairs value)] (values k v))))
                      (tset room key value)))
                (set room.id id)
                (lambda room.destination [r direction]
                  (let [target (. r.exits direction)]
                    (when target (. rooms target))))
                (lambda room.save-area [r]
                  (set item.name r.name)
                  (set item.description r.description)
                  (set item.id r.id)
                  (set item.exits r.exits)
                  (: self submit item))
                (tset rooms id room)))
            rooms))
    map))

{: make-map}
