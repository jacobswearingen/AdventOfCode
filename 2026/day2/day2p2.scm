(import scheme)
(import srfi-69)
(import srfi-1)
(import (chicken io))

(define program (with-input-from-file "input.txt" read-line))
(define spectrum (string->list "roygbv"))

(define (hash-program program)
  (define counts (make-hash-table))
  (let loop ((remaining (string->list program)))
    (if (pair? remaining) 
      (begin
        (let ((id (car remaining)))
          (if (hash-table-exists? counts id)
            (hash-table-set! counts id (+ 1 (hash-table-ref counts id)))
            (hash-table-set! counts id 1))
          (loop (cdr remaining)))))
    counts))

(define (optimize-program counts)
  (let loop ((order (string->list "rvbgyo")) (newp '()))
    (if (pair? order) 
      (let ((id (car order)))
        (if (and (hash-table-exists? counts id)
                 (> (hash-table-ref counts id) 0))
          (begin 
            (hash-table-set! counts id (- (hash-table-ref counts id) 1))
            (loop order (cons id newp)))
          (loop (cdr order) newp)))
      (list->string (reverse newp)))))


;(print (hash-table->alist (hash-program "roygbv")))
;(print (optimize-program (hash-program "roygbv")))
