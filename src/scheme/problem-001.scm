; Project Euler - Problem 1
; Multiples of 3 or 5
;
; If we list all the natural numbers below 10 that are multiples of 
; 3 or 5, we get 3, 5, 6 and 9. The sum of these multiples is 23.
;
; Find the sum of all the multiples of 3 or 5 below 1000.


; range
;
; Generate a list of integers from start (inclusive) to end (exclusive).
;
; Example:
;
;   (range 1 5)
;   => (1 2 3 4)
;
; The empty list is our base case. Otherwise, add the current number to
; the list and recursively process the remainder of the range.

(define (range start end)
  (if (>= start end)
    '()
    (cons start
	  (range (+ start 1) end))))


; multiple-of?
;
; Returns #t when n is evenly divisble by x.

(define (multiple-of? x n)
  (= (modulo n x) 0))


; multiple-if-three-or-five?
;
; A predicate to pass to the filter.
;
; Returns #t if n is evenly divisible by 3 or 5.

(define (multiple-of-three-or-five? n)
  (or (multiple-of? 3 n)
      (multiple-of? 5 n)))


; filter
;
; Recursively filters lst to only items for which the predicate returns
; true.
;
; There are two cases:
;
;   1. The list is empty:
;       return the empty list
;
;   2. The list is not empty:
;      test its first element.
;
;      If it passes, cons it onto the filtered remainder.
;      Otherwise simply filter the remainder.

(define (filter predicate lst)
  (if (null? lst)
    '()
    (if (predicate (car lst))
      (cons (car lst)
	    (filter predicate (cdr lst)))
      (filter predicate (cdr lst)))))


; sum
;
; Recursively add every element in a list.
;
; The sum of an empty list is zero.

(define (sum lst)
  (if (null? lst)
      0
      (+ (car lst)
         (sum (cdr lst)))))


; Solve the problem.
(display
  (sum
    (filter multiple-of-three-or-five?
	    (range 1 1000))))
(newline)
