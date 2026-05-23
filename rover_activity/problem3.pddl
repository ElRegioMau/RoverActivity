(define (problem rover-problem3)

(:domain rover-minerals)

(:objects

    rover1 - rover

    l1 l2 l3 l4 l5 l6 l7 l8 - location

    mineral1 mineral2 mineral3 mineral4 - mineral

    lab1 - laboratory
)

(:init

    ; =========================
    ; POSICION INICIAL
    ; =========================

    (at rover1 l8)

    ; =========================
    ; MINERALES
    ; =========================

    (mineral-at mineral1 l1)
    (mineral-at mineral2 l2)
    (mineral-at mineral3 l4)
    (mineral-at mineral4 l7)

    ; =========================
    ; LABORATORIO
    ; =========================

    (lab-at lab1 l5)

    ; =========================
    ; CONEXIONES
    ; =========================

    (connected l8 l6)
    (connected l6 l8)

    (connected l6 l3)
    (connected l3 l6)

    (connected l3 l1)
    (connected l1 l3)

    (connected l3 l2)

    (connected l2 l4)

    (connected l3 l4)
    (connected l4 l3)

    (connected l4 l5)
    (connected l5 l4)

    (connected l5 l7)
    (connected l7 l5)

)

(:goal

    (and
        (stored mineral1)
        (stored mineral2)
        (stored mineral3)
        (stored mineral4)
    )

)

)