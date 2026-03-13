#lang racket

(require racket/file
         racket/string)

;; --------------------------------------------------
;; Utility Functions
;; --------------------------------------------------

(define (has-contract? code)
  (regexp-match? #rx";.*:.*->.*" code))

(define (count-tests code)
  (length (regexp-match* #rx"check-expect" code)))

(define (analyze code)
  (displayln "\nDesign Recipe Analysis")
  (displayln "------------------------")

  ;; Contract
  (if (has-contract? code)
      (displayln "✅ Contract detected")
      (displayln "❌ Missing contract (example: ; f : Number -> Number)"))

  ;; Tests
  (define tests (count-tests code))
  (cond
    [(>= tests 2)
     (displayln (format "✅ ~a tests found" tests))]
    [(= tests 1)
     (displayln "⚠ Only 1 test found (minimum 2 recommended)")]
    [else
     (displayln "❌ No check-expect tests found")]))

;; Expose function for library users
(provide analyze)