(import scheme)
(import (chicken io))

(define program (with-input-from-file "input.txt" read-line))

(define spectrum (string->list "roygbv"))

(define (day2 program)
  (let loop ((remaining (string->list program)) (waypoints (string->list "oygbv")) (distance 0))
    (if (pair? remaining)
      (if (char=? (car remaining) (car waypoints)) 
        (loop (cdr remaining) 
              (if (pair? (cdr waypoints)) (cdr waypoints) spectrum) 
              (+ 1 distance))
        (loop remaining 
              (if (pair? (cdr waypoints)) (cdr waypoints) spectrum) 
              (+ 1 distance)))
      distance)))
