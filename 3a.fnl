(local fv (require :fennel.view))
(local trees {"." 0 "#" 1})


;; convert trees to 1, no-trees to 0 in a nested 2d table

(var grid [])
(each [line (io.lines "./3a.txt")] 
	(table.insert grid (icollect [c (string.gmatch line ".")] (. trees c))))
(local len (length (. grid 1)))

;; check for squares from size 1 to size n-1
;; sum up 4 values of lattice, if = 4 then its a square

(fn straight-squares [grid]
	(var sq-count 0)
	(for [i 1 (- len 1)]
		(each [y row (ipairs grid)]
			(each [x col (ipairs row)]
				(when (and (<= (+ x i) len) (<= (+ y i) len))
					(let [c1 (. grid y x)
									 c2 (. grid (+ y i) x)
									 c3 (. grid y (+ x i))
									 c4 (. grid (+ y i) (+ x i))]
						(if (= 4 (+ c1 c2 c3 c4))
								(set sq-count (+ sq-count 1))))))))
	sq-count)

;; part 2, rotated square
;; how do we say that one square belongs to some vertice?
;; let's say if the square is not straight, then the leftmost vertex owns the square.
;; we have a, b where a^2 + b^2 = length of square
;; v1 -> v2: y-b, x+a
;; v1 -> v3: (y-b+a), (x+a+b)
;; v1 -> v4: (y+a), x+b

(fn rotated-squares [grid]
  (var count 0)
  (for [a 1 (- len 1)]
    (for [b 1 (- len 1 a)]
      (each [y row (ipairs grid)]
        (each [x col (ipairs row)]
          (when (and (> (+ y (- b)) 0) (<= (+ x a b) len) (<= (+ y a) len))
            (let [v1 (. grid y x)
									v2 (. grid (+ y (- b)) (+ x a))
                  v3 (. grid (+ y (- b) a) (+ x a b))
                  v4 (. grid (+ y a) (+ x b))
									]
              (if (= 4 (+ v1 v2 v3 v4))
									(set count (+ count 1)))))))))
  count)


(print len)
(local straight (straight-squares grid))
(local rotated (rotated-squares grid))
(print "straight squares: " straight)
(print "rotated squares: " rotated)
(print "total: " (+ straight rotated))
