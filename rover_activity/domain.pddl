(define (domain rover-minerals)

(:requirements :strips :typing :negative-preconditions)

(:types
    rover
    location
    mineral
    laboratory
)

(:predicates

    ; rover ubicado en una localidad
    (at ?r - rover ?l - location)

    ; mineral ubicado en una localidad
    (mineral-at ?m - mineral ?l - location)

    ; laboratorio ubicado en una localidad
    (lab-at ?lab - laboratory ?l - location)

    ; conexiones entre localidades
    (connected ?from - location ?to - location)

    ; rover cargando mineral
    (has-mineral ?r - rover ?m - mineral)

    ; mineral entregado en laboratorio
    (stored ?m - mineral)

)

; =========================
; ACCION MOVER
; =========================

(:action move

    :parameters (?r - rover ?from - location ?to - location)

    :precondition
    (and
        (at ?r ?from)
        (connected ?from ?to)
    )

    :effect
    (and
        (not (at ?r ?from))
        (at ?r ?to)
    )
)

; =========================
; ACCION RECOGER MINERAL
; =========================

(:action collect-mineral

    :parameters (?r - rover ?m - mineral ?l - location)

    :precondition
    (and
        (at ?r ?l)
        (mineral-at ?m ?l)
    )

    :effect
    (and
        (has-mineral ?r ?m)
        (not (mineral-at ?m ?l))
    )
)

; =========================
; ACCION ENTREGAR MINERAL
; =========================

(:action deliver-mineral

    :parameters (?r - rover ?m - mineral ?lab - laboratory ?l - location)

    :precondition
    (and
        (at ?r ?l)
        (lab-at ?lab ?l)
        (has-mineral ?r ?m)
    )

    :effect
    (and
        (stored ?m)
        (not (has-mineral ?r ?m))
    )
)

)