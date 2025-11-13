(import (srfi 1))

;; hijack old functions
(define-syntax wrap-in-debugger
  (er-macro-transformer
   (lambda (form rename compare)
     (let* ((function (cadr form))
            (function-string (symbol->string function))
            (fname (string->symbol (string-append "debug-" (symbol->string function)))))
       `(begin
          (define ,fname ,function)
          (define (,function . args)
            (print (string-append ,function-string " (" (fold (lambda (x b) (string-append b ", " (number->string x))) "" args) ")"))
            (apply ,fname args)))))))

(wrap-in-debugger gl:Translated)
(wrap-in-debugger gl:Rotated)
(wrap-in-debugger gl:Translatef)
(wrap-in-debugger gl:Rotatef)
