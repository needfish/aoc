(local fv (require :fennel.view))
   
(fn read-input [path]
     "First line of the file at path."
     (let [f (assert (io.open path :r))
           line (f:read "*l")]
       (f:close)
       line))

(local line (or (. _G.arg 1) (read-input "./2a.txt")))  ;; read input text or input file
(local colors {:r 1 :o 2 :y 3 :g 4 :b 5 :v 6})
(local chars (icollect [c (string.gmatch line ".")] c))
(local path (icollect [_ c (ipairs chars)] (. colors c)))

(fn calc-dist [path start]
		(var [pos total] [(. colors start) 0])
		(each [_ n (ipairs path)]
			(let [d (% (- n pos) 6)
						move (if (= d 0) 6 d)]				;; if same color, move 6, else move diff mod 6
				(set total (+ total move)))
			(set pos n))
		total)

;; part 2
;; how to maximize: generally 1 -> 6, 6 -> 5, ... maximize distance -> we do a descending sort
;; starting value of table depends on starting value, to maximize # of 6-jumps
;; start = 1, max_path = [1 1 1 6 6 5 5 ...]
;; start = 2, max_path = [2 2 2 1 1 1 6 6 5 ...]

(fn maximize [t start]
  (let [out (icollect [_ v (ipairs t)] v)
				pivot (. colors start)]
    (table.sort out (fn [a b] (> a b)))							;; sort descending
    (var i 1)
    (while (not= (. out i) pivot) (set i (+ i 1))) 	;; stops at first value of pivot
    (for [_ 1 (- i 1)] 															;; from first value to pivot-1
      (table.insert out (table.remove out 1)))			;; pop first value, append at end
    out))

(print (calc-dist path :r))
(print (calc-dist (maximize path :r) :r))
