(local basic-thing (require :basic-thing))
(local util (require :util))

(lambda make-area [?item ?base]
  (let [area (or ?base (basic-thing.make-basic-thing))]
    (area:set-attributes {:contents [] :lookables [] :exits {}})
    (when ?item (area:set-attributes ?item))
    (lambda area.remove-object [self object]
      (util.remove-value self.contents object)
      (when (= object.location self) (set object.location nil)))
    (lambda area.receive-object [self object]
      (when object.location (object.location:remove-object object))
      (table.insert self.contents object)
      (set object.location self)
      object)
    (lambda area.search-area [self query ?matches]
      (let [matches (or ?matches [])]
        (each [_ items (ipairs [self.contents self.lookables])]
          (each [_ item (ipairs items)]
            (when (= item.name query) (table.insert matches item))))
        matches))
    area))

{: make-area}
