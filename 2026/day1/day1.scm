(import scheme)
(import srfi-69)
(import srfi-1)
(import (chicken io))
(import (chicken sort))

(define numbers
  (with-input-from-file "input.txt" read-list))


(define (day1 nums)
  (define counts (make-hash-table))
  (let loop ((remaining nums))
    (if (pair? remaining) 
      (begin
        (let ((id (car remaining)))
          (if (hash-table-exists? counts id)
            (hash-table-set! counts id (+ 1 (hash-table-ref counts id)))
            (hash-table-set! counts id 1))
          (loop (cdr remaining))))))
  (sort (hash-table->alist counts) (lambda (a b) (> (cdr a) (cdr b)))))

(print (fold * 1 (map car (take (day1 numbers) 3))))
