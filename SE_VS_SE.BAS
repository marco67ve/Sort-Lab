' SE_VS_SE.BAS
' Confronto Selection Sort con e senza duplicati
' Marco da Venezia, 1987/88

RANDOMIZE 0 ' TIMER

CLS

INPUT "Dimensione array (max 1000, max 100 per demo, 0 per uscire): ", n

IF n < 1 OR n > 1000 THEN END ELSE DIM Array(n), a(n)

' --- Creazione array casuale ---
FOR i = 1 TO n
    Array(i) = INT(RND * n)
    IF n < 101 THEN PRINT Array(i);
NEXT

PRINT : PRINT

' -------------------------------------------
' SELECTION SORT (a prescindere da duplicati)
' -------------------------------------------
FOR i = 1 TO n: a(i) = Array(i): NEXT

t1 = TIMER
swaps = 0
comp = 0
FOR i = 1 TO n - 1
    indiceMin = i
    FOR j = i + 1 TO n
        comp = comp + 1
        IF a(j) < a(indiceMin) THEN indiceMin = j
    NEXT
    IF indiceMin <> i THEN
        SWAP a(i), a(indiceMin)
        swaps = swaps + 1
    END IF
NEXT
t2 = TIMER
PRINT "Selection Sort:"; TAB(25); USING "##.### sec"; (t2 - t1);
PRINT "   Swaps:"; swaps; TAB(55); "Comp:"; comp
IF n < 101 THEN FOR i = 1 TO n: PRINT a(i); : NEXT: PRINT : PRINT

' ---------------------------------------------------
' SELECTION SORT con eliminazione duplicati integrata
' ---------------------------------------------------
FOR i = 1 TO n: a(i) = Array(i): NEXT

t1 = TIMER
swaps = 0
comp = 0

DIM Used(n), Dest(n)

posiz = 1
FOR k = 1 TO n
    minimo = n + 1
    indice = -1

    FOR i = 1 TO n
        comp = comp + 1
        IF Used(i) = 0 THEN
            IF a(i) < minimo THEN
                minimo = a(i)
                indice = i
            END IF
        END IF
    NEXT

    IF indice = -1 THEN EXIT FOR

    IF posiz > 1 THEN
        comp = comp + 1 ' Confronto per duplicato
        IF Dest(posiz - 1) = minimo THEN
            Used(indice) = 1
            posiz = posiz - 1
        ELSE
            Dest(posiz) = minimo
            Used(indice) = 1
            swaps = swaps + 1
        END IF
    ELSE
        Dest(posiz) = minimo
        Used(indice) = 1
        swaps = swaps + 1
    END IF

    posiz = posiz + 1
NEXT

t2 = TIMER
PRINT "Selection No-Dup:"; TAB(25); USING "##.### sec"; (t2 - t1);
PRINT "   Swaps:"; swaps; TAB(55); "Comp:"; comp
IF n < 101 THEN
    FOR i = 1 TO n
        IF i >= posiz THEN COLOR 1 ' In blu i vuoti (valori ripetuti saltati)
        PRINT Dest(i);
        COLOR 7
    NEXT
    PRINT : PRINT
END IF

