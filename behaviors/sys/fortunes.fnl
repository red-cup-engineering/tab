(fn get-fortune [self]
  (let [count (length self.fortunes)]
    (when (> count 0) (. self.fortunes (math.random count)))))

{: get-fortune}
