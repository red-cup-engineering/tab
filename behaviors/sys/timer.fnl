;;;; timer system behaviors

(local socket (require :socket))
(local tab (require :tab))

(local fennel (require :fennel))
(fn view [what]
  (print (fennel.view what)))

(fn schedule [timer event ?delay]
  (let [delay (or ?delay 1)]
    (assert (and (= :number (type delay)) (> delay 0) (= (% delay 1) 0)) "Expected a positive number of ticks")
    (if (. timer.events delay)
        (table.insert (. timer.events delay) event)
        (tset timer.events delay [event]))))

(fn tick [timer]
  (set timer.count (+ timer.count 1))
  (tab.log :spam (.. "Starting tick #" timer.count))
  ;; Shift into a new queue before callbacks schedule their own work.
  (let [queue timer.events]
    (set timer.events {})
    (each [moment events (pairs queue)]
      (when (> moment 1)
        (tset timer.events (- moment 1) events)))
    (each [_ event (ipairs (or (. queue 1) []))]
      (event))))

(fn run [timer]
  (timer:tick)
  (socket.select nil nil (or timer.rate timer.tick-rate 0.2))
  (timer:run))

{: schedule : tick : run}
