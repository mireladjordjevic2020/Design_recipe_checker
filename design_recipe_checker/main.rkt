#lang racket

(require "design_recipe_coach.rkt")

(define (main)
  (define args (current-command-line-arguments))
  (if (zero? (vector-length args))
      (displayln "Usage: racket main.rkt <file.rkt>")
      (let ([file (vector-ref args 0)])
        (define code (file->string file))
        (analyze code))))

(main)