(import scheme)
(import srfi-69)
(import srfi-1)
(import (chicken io))
(import (chicken sort))

(define program (with-input-from-file "input.txt" read-line))
(define spectrum (string->list "roygbv"))

(define furthest '((#\r . (#\r #\v #\b #\g #\y #\o))
                   (#\o . (#\o #\r #\v #\b #\g #\y))
                   (#\y . (#\y #\o #\r #\v #\b #\g))
                   (#\g . (#\g #\y #\o #\r #\v #\b))
                   (#\b . (#\b #\g #\y #\o #\r #\v))
                   (#\v . (#\v #\b #\g #\y #\o #\r))))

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

(print (day2 program))
