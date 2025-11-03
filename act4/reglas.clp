;; reglas.clp - reglas del mono (slots en español, valores en español)

(defrule ya-tiene-banana
   (has-banana (estado si))
=>
   (printout t "El mono ya tiene la banana" crlf)
   (halt)
)

(defrule caminar-a-caja
   (has-banana (estado no))
   ?mp <- (monkey-pos (lugar ?m))
   (box-pos (lugar ?b))
   (test (neq ?m ?b))
=>
   (printout t "El mono camina de " ?m " a " ?b crlf)
   (retract ?mp)
   (assert (monkey-pos (lugar ?b)))
)

(defrule empujar-caja
   (has-banana (estado no))
   ?mp <- (monkey-pos (lugar ?p))
   ?bp <- (box-pos (lugar ?p))
   (banana-pos (lugar ?goal))
   (monkey-height (altura piso))
   (test (neq ?p ?goal))
=>
   (printout t "El mono empuja la caja de " ?p " a " ?goal crlf)
   (retract ?bp)
   (retract ?mp)
   (assert (box-pos (lugar ?goal)))
   (assert (monkey-pos (lugar ?goal)))
)

(defrule subir-caja
   (has-banana (estado no))
   (monkey-pos (lugar ?goal))
   (box-pos (lugar ?goal))
   ?mh <- (monkey-height (altura piso))
   (banana-pos (lugar ?goal))
=>
   (printout t "El mono se sube a la caja" crlf)
   (retract ?mh)
   (assert (monkey-height (altura sobre-caja)))
)

(defrule tomar-banana
   (has-banana (estado no))
   (monkey-pos (lugar ?goal))
   (box-pos (lugar ?goal))
   (monkey-height (altura sobre-caja))
   (banana-pos (lugar ?goal))
   ?hb <- (has-banana (estado no))
=>
   (printout t "El mono toma la banana" crlf)
   (retract ?hb)
   (assert (has-banana (estado si)))
)

(defrule detener-si-exito
   (has-banana (estado si))
=>
   (printout t "Proceso finalizado: el mono obtuvo la banana." crlf)
   (halt)
)


