; Project Euler - Problem 5
; Smallest Multiple
;
; 2520 is the smallest number that can be divided by each of the numbers
; from 1 to 10 without any remainder.
;
; What is the smallest positive number that is evenly divisible by all
; of the numbers from 1 to 20?


; gcd
;
; Return the greatest common divisor of A and B.
;
; The algorithm repeatedly replaces A and B with:
;
;   B
;   A modulo B
;
; until B reaches zero. At that point, A is the greatest common divisor.
;
; Example:
;
;   (gcd 48 18)
;
;   48 modulo 18 = 12
;   18 modulo 12 = 6
;   12 modulo 6  = 0
;   => 6
;
; The recursive state is therefore:
;
;   (a, b) -> (b, a modulo b)

(define (gcd a b)
  (if (= b 0)
    a
    (gcd b (modulo a b))))


; lcm
;
; Return the least common multiple of A and B.
;
; Multiplying A and B combines all of their prime factors, but any
; factors shared by both numbers are included twice. The GCD identifies
; those shared factors, so dividing the product by the GCD removes the
; duplicate copy.
;
;   LCM(A, B) = (A * B) / GCD(A, B)
;
; The result is an integer, so quotient is used rather than general
; division.
;
; Example:
;
;   (lcm 12 18)
;   => 36

(define (lcm a b)
  (quotient (* a b)
	    (gcd a b)))


; accumulator
;
; Return the least common multiple of all integers from N through 20,
; accumulating the result in CURRENT.
;
; CURRENT represents the LCM calculated so far.
;
; Each recursive step incorporates N into that accumulated result:
;
;   current -> lcm(current, n)
;
; The recursive state is therefore:
;
;   (current, n)
;       ->
;   (lcm current n, n + 1)
;
; The accumulation begins at 1 because 1 is the identity for LCM:
;
;   lcm(1, n) = n
;
; Once N is greater than 20, every required number has been processed
; and CURRENT containts the answer.

(define (accumulator current n)
  (if (> n 20)
    current
    (accumulator (lcm current n) (+ n 1))))


(display
  (accumulator 1 1))
(newline)
