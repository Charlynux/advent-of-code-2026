(def pattern "roygbv")

(defn part-1 [program]
  (let [indices (keep #(clojure.string/index-of pattern %) program)]
    (->> (partition 2 1 (conj indices 0))
         (map (fn [[a b]]
                (let [r (mod (- b a) 6)]
                  (if (zero? r) 6 r))))
         (reduce +))))

(part-1 "obbvb")
(part-1 "roygbv")
(part-1 "vbgyor")
(part-1 "vvvvvv")
(part-1 (slurp "src/day02/input")) ;; 3856
