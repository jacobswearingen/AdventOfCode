(import scheme)
(import (chicken io))

(define (day3 file)
  (define in (open-input-file file))
  (let outer ((y 0))
	(let ((line (read-line in)))
	  (if (not (eof-object? line))
		(let inner ((x 0) (ll (string->list line)))


		  )

		(begin
		  (display y)
		  (display line)
		  (newline)
		  (outer (+ 1 y)))))))

(day3 "test.txt")
