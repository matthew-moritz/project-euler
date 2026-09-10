; Project Euler - Problem 4
; Largest Palindrome Product
;
; A palindromic number reads the same both ways. The largest palindrome made from the
; product of two 2-digit numbers is 9009 = 91 x 99.
;
; Find the largest palindrome made from the product of two 3-digit numbers.

; reverse-number
;
; Return the digits of N in reverse order.
;
; Example:
;   (reverse-number 12345) ; => 54321

(define (reverse-number n)
  (define (loop remaining reversed)
    (if (= remaining 0)
      reversed
      (loop
	(quotient remaining 10)
	(+ (* reversed 10)
	      (modulo remaining 10)))))
  (loop n 0))


; palindrome?
;
; Return #t is N reads the same forwards and backwards.
;
; Examples:
;   (palindrome? 9009) ; => #t
;   (palindrome? 1234) ; => #f

(define (palindrome? n)
  (= n (reverse-number n)))


; search
;
; Search every product of two 3-digit numbers and return the largest
; palindrome discovered.
;
; State:
;   A    - first factor currently being examined
;   B    - second factor currently being examined
;   BEST - largest palindrome found so far
;
; The search proceeds through the products in a nested-loop-like
; fashion:
;
;   1. If A reaches 1000, every pair has been examined.
;      Return BEST.
;
;   2. If B reaches 1000, move to the next value of A and reset B. In
;      order to prevent reprocessing communicative values, (100 x 101)
;      and (101 x 100) for example, reset B to the next value of A.
;
;   3. Otherwise, examine A * B. If it is a palindrome larger than BEST,
;      make it the new BEST, then continue with the next value of B.
;
; The recursive call is always the final operation performed by each
; branch, making search tail recursive.
;
; Example:
;   (search 100 100 0) ; => 906609

(define (search a b best)
  (cond
    ((< a 100)
     best)
    ((or (< b a)
	 (<= (* a b) best))
     (search (- a 1) 999 best))
    (else
      (let ((product (* a b)))
	(search a
		(- b 1)
		(if (and (palindrome? product)
			 (> product best))
		  product
		  best))))))


(display (search 999 999 0))
(newline)
