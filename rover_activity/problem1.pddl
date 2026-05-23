(define (problem rover-problem1)

(:domain rover-minerals)

(:objects

    rover1 - rover

    l1 l2 l3 l4 l5 - location

    mineral1 mineral2 - mineral

    lab1 - laboratory
)

(:init

    ; =========================
    ; POSICION INICIAL DEL ROVER
    ; =========================

    (at rover1 l3)

    ; =========================
    ; MINERALES
    ; =========================

    (mineral-at mineral1 l1)
    (mineral-at mineral2 l2)

    ; =========================
    ; LABORATORIO
    ; =========================

    (lab-at lab1 l5)

    ; =========================
    ; CONEXIONES
    ; =========================

    ; L3 <-> L1
    (connected l3 l1)
    (connected l1 l3)

    ; L3 -> L2
    (connected l3 l2)

    ; L2 -> L4
    (connected l2 l4)

    ; L3 <-> L4
    (connected l3 l4)
    (connected l4 l3)

    ; L4 <-> L5
    (connected l4 l5)
    (connected l5 l4)

)

(:goal

    (and
        (stored mineral1)
        (stored mineral2)
    )

)

)