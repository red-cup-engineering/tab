;; dge utilities
(local fennel (require :fennel))
;;; data
(lambda save-data [data path]
  (let [save-file (io.open (.. path ".fnl") :w)]
    (save-file:write (fennel.view data))
    (save-file:close)))
(lambda load-data [path ?fallback]
  (let [load-file (io.open (.. path ".fnl") :r)]
    (if load-file
        (let [loaded-data (load-file:read "*all")]
          (load-file:close)
          (fennel.eval loaded-data))
        (if ?fallback
            (do
              (save-data ?fallback path)
              (load-data path))
            (print (.. "No file at " path
                       " and no fallback given. Failed to load."))))))
;;; sequences
(lambda find-key [seq query]
  "Return the first key in the SEQuence whose value matches QUERY."
  (var found nil)
  (each [key val (pairs seq)]
    (when (and (= found nil) (= val query)) (set found key)))
  found)
(lambda docstring [func] (fennel.doc func))
(lambda random-value [items]
  (when (> (length items) 0) (. items (math.random (length items)))))
(lambda remove-value [items item]
  (for [i (length items) 1 -1]
    (when (= (. items i) item) (table.remove items i)))
  items)
;;; tables
(lambda collect-keys [tab]
  "Return a sequence of TABle's keys."
  (icollect [key _ (pairs tab)] key))
;;; strings
(lambda make-id [?existing]
  (lambda generate []
    (string.format "%04x%04x" (math.random 0 65535) (math.random 0 65535)))
  (var id (generate))
  (while (and ?existing (find-key ?existing id)) (set id (generate)))
  id)
(lambda make-string-appender [?sep]
  "Return function appender, which encloses a string and optionally accepts an argument (string or list of strings), which if provided will be concatenated to the end of the enclosed string, optionally with the ?SEParator provided (between each string, if a list of strings is provided). If no argument is given to the appender function, the enclosed string is returned."
  (var o "")
  (lambda appender [?a]
    (lambda q [r]
      (set o (.. o r (or ?sep ""))) o)
    (if ?a
        (if (= (type ?a) :string)
              (q ?a)
              (each [_ v (pairs ?a)]
                (q v)))
        o)))
(lambda make-string-inserters [str]
  "Return a table of fuctions for concatenating text around the STRing: P(refix) accepts a string which is concatenated to the front of STRing, I(nsert) accepts two strings which are added before and after the STRing, and S(uffix) accepts one string which is affixed to the end of the STRing."
  {:P (lambda [p] (.. p str))
   :I (lambda [p s] (.. p str s))
   :S (lambda [s] (.. str s))})
(lambda quibble-strings [strings ?resort ?oxfordize]
  "Return the sequence of STRINGS separated with commas and the conjunction 'and'. ?OXFORDIZE is currently irrelevant; strings are oxfordized by defualt."
  (let [oxfordize (or ?oxfordize true)
        o (make-string-appender)]
    (when ?resort (table.sort strings))
    (var join "")
    (for [count 1
          (length strings) 1]
      (if (= count (length strings))
          (set join "")
          (= count (- (length strings) 1))
          (set join
               (.. (if (and oxfordize
                            (> (length strings) 2))
                       ","
                       "")
                   " and "))
          (set join ", "))
      (o [(. strings count) join]))
    (o)))
;;; time
(lambda render-time [time]
  (os.date "%Y%m%d:%H%M" time))
{: save-data : load-data : find-key : docstring : random-value : remove-value : collect-keys : make-id : make-string-appender : make-string-inserters : quibble-strings : render-time }
