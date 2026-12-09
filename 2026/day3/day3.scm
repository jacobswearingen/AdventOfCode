(import scheme)
(import (chicken io))

(define (day3 file)
  (define in (open-input-file file))
  (let outer ((x 0) (y 0))
    (let ((line (read-line in)))
      (if (not (eof-object? line))
        (begin
          (display y)
          (display line)
          (newline)
          (outer 0 (+ 1 y)))))))

(day3 "test.txt")
