(local tab (require :tab))

(fn schedule [thing animation]
  ;; Method names use the ordinary one-tick schedule. A tuple adds
  ;; an optional delay in ticks and a percentage chance of running.
  (let [tuple (= (type animation) :table)
        target (if tuple (. animation 1) animation)
        delay (if tuple (or (. animation 2) 1) 1)
        chance (if tuple (or (. animation 3) 100) 100)
        method (if (= (type target) :function) target (. thing target))]
    (assert (and (= :number (type chance)) (<= 0 chance) (<= chance 100))
            "Expected an animation probability from 0 through 100")
    (if (= (type method) :function)
        (when (or (= chance 100) (< (* 100 (math.random)) chance))
          (thing.dimension.timer:schedule (partial method thing) delay))
        (tab.log :warning "Unknown animation method " (tostring target)))))

(fn start [self]
  (each [_ thing (ipairs self.dimension.things)]
    (when thing.animation
      (when (not thing.animations) (set thing.animations []))
      (table.insert thing.animations thing.animation)
      (set thing.animation nil))
    (each [_ entry (ipairs (or thing.animations []))]
      (schedule thing entry))))

{: start}
