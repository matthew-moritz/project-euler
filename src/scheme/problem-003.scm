; Project Euler - Problem 3
; Largest Prime Factor
;
; The prime factors of 13195 are 5, 7, 13 and 29.
;
; What is the largest prime factor of the number 600851475143?

; factorize
;
; Find the largest prime factor for remaining.
;
; Candidate is the next possible factor to test.
;
; The function maintains this invariant:
;
;   remaining x (already removed factors) = original number
;
; At each step there are three possibilities:
;
;   1. (candidate * candidate) > remaining
;
;      No factor of remaining can be smaller than candidate.
;      Therefore remaining must itself be prime.
;
;   2. candidate divides remaining
;
;      Remove one occurrence of candidate by dividing remaining.
;
;      IMPORTANT: don't increment candidate here.
;      The same factor may occur more than once.
;
;   3. candidate does not divide remaining
;
;      candidate cannot be a factor, so move to the next candidate.
;
; Example:
;
;   candidate  remaining
;       2         84
;       2         42     ; 2 divides 84
;       2         21     ; 2 divides 42
;       3         21     ; 2 no longer divides
;       3          7     ; 3 divides 21
;       4          7     ; 3 no linger divides
;
;   (4*4) > 7
;   therefore 7 is prime, and is the largest prime factor.
;
; Starting at 2 is important:
;
;   1 divides every number and dividing by 1 never reduces remaining, which would
;   cause infinite recursion.

(define (factorize candidate remaining)
  (cond
    ((> (* candidate candidate) remaining)
     remaining)
    ((= (modulo remaining candidate) 0)
     (factorize candidate
		(/ remaining candidate)))
    (else
      (factorize (+ candidate 1) 
		 remaining))))

(display (factorize 2 600851475143))
(newline)
