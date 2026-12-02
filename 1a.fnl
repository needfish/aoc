(local fv (require :fennel.view))
(local s (icollect [line (io.lines "./1a.txt")]
						 (tonumber line)))

(fn top-k [t k] 
	(let [counts {}]
		(each [_ v (ipairs t)]
			(set (. counts v) (+ (or (. counts v ) 0) 1)))
		(let [ranked (icollect [v n (pairs counts)] [v n])]
			(table.sort ranked (fn [a b] 
													 (if (= (. a 2) (. b 2)) ;; if count is equal
															 (< (. a 1) (. b 1)) ;; then smaller value is ordered first
															 (> (. a 2) (. b 2))))) ;; else larger count is ordered first, for least common (2nd part) just swap to <
			(icollect [i entry (ipairs ranked)] (when (<= i k) entry))
		)))

(local top-3 (top-k s 3))
(print (fv top-3))

(fn prod [t] 
	"t is a nested table:  {[1]=[value count], ...}. This calculates product of all values"
	(accumulate [prod 1 _ [v _] (pairs t)]
		(* prod v)))

(print (prod top-3))
