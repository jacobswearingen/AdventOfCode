(import scheme)
(import srfi-69)
(import (chicken io))

(define (day3 file)
  (define in (open-input-file file))
  (define grid (make-hash-table))
  (let outer ((y 0))
    (let ((line (read-line in)))
      (if (not (eof-object? line))
        (let inner ((x 0) (ll (string->list line)))
          (when (pair? ll)
            (begin
              (hash-table-set! grid (cons x y) (char=? (car ll) #\#))
              (inner (+ 1 x) (cdr ll))))
          (outer (+ 1 y)))
        grid))))

(define (find-trees grid)
  (define total-squares 0)
  (let outer ((y 0) (total-squares 0))
    (if (hash-table-exists? grid (cons 0 y))
      (let inner ((x 0) (offset 1) (squares total-squares))
        (if (hash-table-exists? grid (cons x y))
          (cond 
            [(not (hash-table-ref grid (cons x y))) 
             (inner (+ 1 x) 1 squares)]
            [(and (hash-table-exists? grid (cons (+ offset x) y))
                  (hash-table-exists? grid (cons x (+ offset y)))
                  (hash-table-exists? grid (cons (+ offset x) (+ offset y)))
                  (hash-table-ref grid (cons (+ offset x) y))
                  (hash-table-ref grid (cons x (+ offset y)))
                  (hash-table-ref grid (cons (+ offset x) (+ offset y)))) 
             (begin 
               ;(print "square offset:" offset " x:" x " y:" y)
               (inner x (+ 1 offset) (+ 1 squares)))]
            [(and (hash-table-exists? grid (cons (+ offset x) y))
                  (hash-table-exists? grid (cons x (+ offset y)))
                  (hash-table-exists? grid (cons (+ offset x) (+ offset y))))
             (inner x (+ 1 offset) squares)]
            [else (inner (+ 1 x) 1 squares)])
          (outer (+ 1 y) squares)))
      total-squares)))

(print (find-trees (day3 "input.txt")))
