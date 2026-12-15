;; These prototypes reused room IDs in unrelated worlds. Choose one map
;; when creating a new atlas. The foyer key corrects its copied internal ID.
{:digital-garden {:2621f38d {:creation-time 1641682354
   :description "This is the foyer outside emsenn's digital garden."
   :id "2621f38d"
   :name "emsenn's foyer"}
   :d6cce35c {:creation-time 1641826643
   :description "This is the foyer outside emsenn's digital garden."
   :id "d6cce35c"
   :name "foyer"}}
 :okaga {:2621f38d {:contents {}
   :description "This is an area."
   :exits {:back "d6cce35c"}
   :id "2621f38d"
   :name "Area #2621f38d"}
   :487a58fe {:contents {}
   :description "This is an area."
   :exits {}
   :id "487a58fe"
   :name "Area #487a58fe"}
   :ab29032c {:contents {}
   :description "This is an area."
   :exits {}
   :id "ab29032c"
   :name "Area #ab29032c"}
   :d6cce35c {:contents {}
   :description "These are the air ducts that connect various rooms on the spaceship Okaga."
   :exits {:north "2621f38d"}
   :id "d6cce35c"
   :name "air ducts"}}
 :okaga-room {:name "random room of the Okaga starship"
              :grammar {:article :a}
              :description "This is a random room aboard the Okaga."
              :contents [] :exits {}}
 :spawn {:digital-garden "2621f38d" :okaga "d6cce35c"}
 :porch {:name "around the porch faucet"
   :position {:west "porch"
   :south "south of the porch faucet"}
   :plants {}}}
