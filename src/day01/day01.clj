(defn generic-solution [sort-fn]
  (->> (slurp "./input")
       (clojure.string/split-lines)
       (map #(Integer/parseInt %))
       frequencies
       (sort-by second sort-fn)
       (take 3)
       (map first)
       (apply *)))

(generic-solution >)
;; 239018234

(generic-solution <)
;; 136246968
