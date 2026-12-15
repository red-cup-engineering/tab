(local basic-thing (require :basic-thing))

(lambda make-object [location ?base]
  (let [object (or ?base (if location.dimension
                             (location.dimension:make-thing)
                             (basic-thing.make-basic-thing)))
        destroy object.destroy]
    (set object.name (or object.name :object))
    (set object.description (or object.description "This is an object."))
    (lambda object.move [self destination]
      (destination:receive-object self))
    (lambda object.destroy [self]
      (when self.location (self.location:remove-object self))
      (when destroy (destroy self)))
    (object:move location)
    object))

{: make-object}
