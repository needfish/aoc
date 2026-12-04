(fn fib [n] (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))

(local loops 40)
(local t0 (os.clock))
(for [i 1 loops] (fib 25))
(local dt (- (os.clock) t0))
(print (.. "elapsed_seconds " (string.format "%.3f" dt) " loops " loops))
