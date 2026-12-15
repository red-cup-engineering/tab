(local util (require :util))

;; Only explicit saves write the single workspace file. A clock change and
;; its history are saved together, so reopening never loses the active task.
(lambda make-workspace [file]
  (local ws {:file file :projects {} :inventory {} :beliefs [] :goals []
             :active {} :history []})
  (fn ws.load [self]
    (let [state (util.load-data self.file {})]
      (each [_ field (ipairs [:projects :inventory :beliefs :goals :active :history])]
        (tset self field (or (. state field) {}))))
    self)
  (fn ws.save [self]
    (util.save-data {:projects self.projects :inventory self.inventory
                     :beliefs self.beliefs :goals self.goals
                     :active self.active :history self.history} self.file))
  (lambda ws.make-project [self id ?details]
    (assert (not (. self.projects id)) "Project ID already in use")
    (let [project (or ?details {})]
      (set project.id id)
      (set project.operations (or project.operations {}))
      (set project.tasks (or project.tasks []))
      (tset self.projects id project)
      project))
  (fn ws.collect-tasks [self ?todo]
    (let [result []]
      (fn collect-operation [project operation]
        (each [_ task (ipairs (or operation.tasks []))]
          (when (not (and ?todo task.done))
            (table.insert result {:project project.id : task}))))
      (each [_ project (pairs self.projects)]
        (collect-operation project project)
        (each [_ operation (pairs project.operations)]
          (collect-operation project operation)))
      result))
  (lambda ws.clock-out [self who ?time]
    (let [active (. self.active who)
          stop (or ?time (os.time))]
      (when active
        (assert (>= stop active.start-time) "Clock runs backwards")
        (set active.end-time stop)
        (table.insert self.history active)
        (tset self.active who nil)
        active)))
  (lambda ws.clock-in [self who task ?time]
    (let [start (or ?time (os.time))]
      (self:clock-out who start)
      (tset self.active who {: who : task :start-time start})))
  ws)

{: make-workspace}
