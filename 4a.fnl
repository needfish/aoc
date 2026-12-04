
;; for a length i, two different colors must never share a modulo chain of i
;; e.g. ?b?rbbr? mod 3: 0: ? r r, 1: b b ?, 2: ? r -> so 3 is minimum

(fn min-input [line]
  (var answer nil)
  (for [period 1 (length line) &until answer]
    (var ok true)
    (for [mod 1 period &until (not ok)]
      (var seen nil)
      (for [position mod (length line) period &until (not ok)]
        (let [char (string.sub line position position)]
          (when (and (not= char :?) seen (not= seen char))
            (set ok false))
          (when (not= char :?)
            (set seen char)))))
    (when ok (set answer period)))
  answer)

;; part 1
(local line-do (io.lines "./4a.txt"))
(print "total of min-inputs:" (accumulate [total 0
                    line line-do
                    :until (not line)]
          (+ total (or (min-input line) 0))))

;; part 2
(local joined-string
  (with-open [file (io.open "./4a.txt")]
    (table.concat (icollect [line (string.gmatch (file:read :a) "([^\n]+)")] line))))
(print :joined (min-input joined-string))
