(local fv (require :fennel.view))
   
(fn read-input [path]
     "First line of the file at path."
     (let [f (assert (io.open path :r))
           line (f:read "*l")]
       (f:close)
       line))

(local line (or (. _G.arg 1) (read-input "./2a.txt")))
(local colors {:r 1 :o 2 :y 3 :g 4 :b 5 :v 6})
(local chars (icollect [c (string.gmatch line ".")] c))
(local nums (icollect [_ c (ipairs chars)] (. colors c)))


(fn calc-dist [path]
		(var [pos total] [1 0])
		(each [_ n (ipairs path)]
			(let [
						d (% (- n pos) 6)
						move (if (= d 0) 6 d)
						]
				(set total (+ total move))
			;; (print move)
			)
			(set pos n))
		total)

;; part 2
;; how to maximize: generally 1 -> 6, 6 -> 5, ... maximize distance -> we do a descending sort
;; starting value of table depends on starting value, to maximize # of 6-jumps
;; start = 1, max_path = [1 1 1 6 6 5 5 ...]
;; start = 2, max_path = [2 2 2 1 1 1 6 6 5 ...]

(fn maximize [t pivot]
  (let [out (icollect [_ v (ipairs t)] v)]
    (table.sort out (fn [a b] (> a b)))
    (var i 1)
    (while (not= (. out i) pivot) (set i (+ i 1)))
    (for [_ 1 (- i 1)]
      (table.insert out (table.remove out 1)))
    out))

(print (calc-dist (maximize nums (. colors :r)))) ;; input here means we start at red
