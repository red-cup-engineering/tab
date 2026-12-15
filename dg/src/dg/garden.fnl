(local area (require :area))
(local object (require :object))

(fn make-garden-bed [place ?steward]
  (let [bed (area.make-area {:type :garden-bed :name "a garden bed"
                             :description "This is a garden bed."
                             :steward ?steward}
                            (object.make-object place))]
    (fn bed.receive-seed [self seed]
      (self:receive-object seed))
    bed))

(fn make-carrot [place]
  (let [seed (object.make-object place)]
    (seed:set-attributes {:name "carrot seeds" :stage :seed :timeline {}
                          :days-to-sprout 6 :days-to-mature 60 :mass 0.02
                          :description "This is some carrot seed. I'm not up to describing it right now, but they're fairly pretty!"})
    (fn seed.sow [self bed ?now]
      (when (and (= self.stage :seed) (= bed.type :garden-bed))
        (bed:receive-seed self)
        (set self.stage :sown)
        (set self.name (.. "sown " self.name))
        (set self.timeline.sown (or ?now (os.time)))
        self))
    (fn seed.sprout [self ?now]
      (let [now (or ?now (os.time))]
        (when (and (= self.stage :sown) (>= now self.timeline.sown))
          (set self.stage :sprouted)
          (set self.timeline.sprouted now)
          self)))
    (fn seed.grow [self ?now]
      ;; Ask once when four fifths of the expected germination time
      ;; have elapsed. Only an observation changes the growth stage.
      (let [now (or ?now (os.time)) bed self.location]
        (when (and (= self.stage :sown) bed (= bed.type :garden-bed)
                   (not self.timeline.asked) bed.steward bed.steward.query
                   (>= (- now self.timeline.sown) (* 86400 0.8 self.days-to-sprout)))
          (set self.timeline.asked now)
          (bed.steward:query (.. "Have the " self.name " in " bed.name " sprouted?")
            (fn [observed] (when observed (self:sprout)))))))
    seed))

{: make-garden-bed : make-carrot}
