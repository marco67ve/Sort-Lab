' SORTLAB.BAS
' Confronto algoritmi di ordinamento
' Marco da Venezia, 1987/88

CLS

RANDOMIZE TIMER ' o 0

PRINT "Laboratorio algoritmi di ordinamento"
PRINT "------------------------------------"
VIEW PRINT 3 TO 3
INPUT "Dimensione array (max 1000, max 20 per demo, 0 per uscire): ", n
IF n < 1 OR n > 1000 THEN END

DIM Array(n), a(n)
FOR i = 1 TO n
    Array(i) = INT(RND * n)
NEXT

VIEW PRINT 3 TO 25
PRINT "Array";
IF n < 21 THEN
    PRINT ":"
    FOR i = 1 TO n
        PRINT Array(i);
    NEXT
    PRINT
ELSE
    PRINT " di"; n; "numeri"
END IF

' ------------------------------------------------------------
' COUNT SORT (solo interi e gestione duplicati)
' ------------------------------------------------------------
FOR i = 1 TO n: a(i) = Array(i): NEXT

t1 = TIMER
DIM flag(n)
' Conteggio frequenze
FOR i = 1 TO n: v = a(i): flag(v) = flag(v) + 1: NEXT
' Ricostruzione array
p = 1
FOR i = 0 TO n
    IF flag(i) > 0 THEN
        FOR k = 1 TO flag(i): a(p) = i: p = p + 1: NEXT
    END IF
NEXT
t2 = TIMER

PRINT
PRINT "Count Sort: "; TAB(25); USING "##.### sec"; (t2 - t1);
PRINT "   Swaps: N/A"
IF n < 21 THEN FOR i = 1 TO n: PRINT a(i); : NEXT

' ------------------------------------------------------------
' BUBBLE SORT (con EXIT FOR)
' ------------------------------------------------------------
FOR i = 1 TO n: a(i) = Array(i): NEXT ' Assegno i valori ad a

t1 = TIMER

swaps = 0 ' Contatore per la stampa degli scambi
comp = 0  ' Contatore per la stampa dei confronti

FOR i = 1 TO n - 1
    swapped = 0
    FOR j = 1 TO n - 1
        comp = comp + 1
        IF a(j) > a(j + 1) THEN
            SWAP a(j), a(j + 1)
            swaps = swaps + 1
            swapped = 1
        END IF
    NEXT
    IF swapped = 0 THEN EXIT FOR
NEXT

t2 = TIMER

PRINT
PRINT "Bubble Sort:"; TAB(25); USING "##.### sec"; (t2 - t1);
PRINT "   Swaps:"; swaps; TAB(55); "Comp:"; comp
IF n < 21 THEN FOR i = 1 TO n: PRINT a(i); : NEXT

' ------------------------------------------------------------
' EXCHANGE SORT
' ------------------------------------------------------------
FOR i = 1 TO n: a(i) = Array(i): NEXT

t1 = TIMER

swaps = 0
comp = 0

FOR i = 1 TO n - 1
    FOR j = i + 1 TO n
        comp = comp + 1
        IF a(i) > a(j) THEN
            SWAP a(i), a(j)
            swaps = swaps + 1
            swapped = 1
        END IF
    NEXT
NEXT

t2 = TIMER

PRINT
PRINT "Exchange Sort:"; TAB(25); USING "##.### sec"; (t2 - t1);
PRINT "   Swaps:"; swaps; TAB(55); "Comp:"; comp
IF n < 21 THEN FOR i = 1 TO n: PRINT a(i); : NEXT

' ------------------------------------------------------------
' SELECTION SORT
' ------------------------------------------------------------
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

PRINT
PRINT "Selection Sort:"; TAB(25); USING "##.### sec"; (t2 - t1);
PRINT "   Swaps:"; swaps; TAB(55); "Comp:"; comp
IF n < 21 THEN FOR i = 1 TO n: PRINT a(i); : NEXT

' ------------------------------------------------------------
' SHELL SORT (L'Insertion Sort a distanza variabile)
' ------------------------------------------------------------
FOR i = 1 TO n: a(i) = Array(i): NEXT

t1 = TIMER

swaps = 0
comp = 0

gap = n \ 2 ' Distanza iniziale tra gli elementi da confrontare

DO WHILE gap > 0
    FOR i = gap + 1 TO n
        j = i - gap
        DO WHILE j > 0
            comp = comp + 1
            IF a(j) > a(j + gap) THEN
                SWAP a(j), a(j + gap)
                swaps = swaps + 1
                j = j - gap
            ELSE
                EXIT DO
            END IF
        LOOP
    NEXT i
    gap = gap \ 2 ' Riduzione del gap
LOOP

t2 = TIMER

PRINT
PRINT "Shell Sort:"; TAB(25); USING "##.### sec"; (t2 - t1);
PRINT "   Swaps:"; swaps; TAB(55); "Comp:"; comp
IF n < 21 THEN FOR i = 1 TO n: PRINT a(i); : NEXT

' ------------------------------------------------------------
' QUICK SORT
' ------------------------------------------------------------
FOR i = 1 TO n: a(i) = Array(i): NEXT

t1 = TIMER

swaps = 0
comp = 0

DIM stackL(n), stackR(n)
sp = 1
stackL(sp) = 1
stackR(sp) = n

DO WHILE sp > 0
    L = stackL(sp)
    R = stackR(sp)
    sp = sp - 1

    i = L: j = R
    pivot = a((L + R) \ 2)

    DO
        WHILE a(i) < pivot: i = i + 1: WEND
        WHILE a(j) > pivot: j = j - 1: WEND

        IF i <= j THEN
            SWAP a(i), a(j)
            swaps = swaps + 1
            i = i + 1
            j = j - 1
        END IF
        comp = comp + 1
    LOOP WHILE i <= j

    IF L < j THEN
        sp = sp + 1
        stackL(sp) = L
        stackR(sp) = j
    END IF

    IF i < R THEN
        sp = sp + 1
        stackL(sp) = i
        stackR(sp) = R
    END IF
LOOP

t2 = TIMER

PRINT
PRINT "QuickSort:"; TAB(25); USING "##.### sec"; (t2 - t1);
PRINT "   Swaps:"; swaps; TAB(55); "Comp:"; comp
IF n < 21 THEN FOR i = 1 TO n: PRINT a(i); : NEXT

' ------------------------------------------------------------
' HUMAN SORT 1 (algoritmo cognitivo a regressione locale)
' ------------------------------------------------------------
FOR i = 1 TO n: a(i) = Array(i): NEXT

t1 = TIMER

swaps = 0
comp = 0

FOR i = 2 TO n
    j = i
    DO WHILE j > 1
        comp = comp + 1
        IF a(j) < a(j - 1) THEN
            SWAP a(j), a(j - 1)
            swaps = swaps + 1
            j = j - 1
        ELSE
            EXIT DO ' Esco se non serve pi— scambiare
        END IF
    LOOP
NEXT

t2 = TIMER

PRINT
PRINT "Human Sort 1:"; TAB(25); USING "##.### sec"; (t2 - t1);
PRINT "   Swaps:"; swaps; TAB(55); "Comp:"; comp
IF n < 21 THEN FOR i = 1 TO n: PRINT a(i); : NEXT

' ------------------------------------------------------------
' HUMAN SORT 2 (algoritmo cognitivo a triangolo)
' ------------------------------------------------------------
REDIM a(n + 1)
FOR i = 1 TO n: a(i) = Array(i): NEXT

t1 = TIMER

swaps = 0
comp = 0

topG = 0
topH = 0
DIM PilaG(n), PilaH(n)

FOR i = 1 TO n
    x = a(i)
    IF topG = 0 THEN
        topG = 1: PilaG(topG) = x
    ELSE
        comp = comp + 1  ' <--- Confronto con la cima di G
        IF x >= PilaG(topG) THEN
            topG = topG + 1: PilaG(topG) = x
        ELSE
            topH = topH + 1: PilaH(topH) = x
        END IF
    END IF

    ' Svuotamento pila H in G
    IF topH > 0 THEN
        ' Controllo se conviene svuotare ora
        convieneSvuotare = 0
        IF i = n THEN
            convieneSvuotare = 1
        ELSE
            comp = comp + 1
            IF a(i + 1) >= PilaH(topH) THEN convieneSvuotare = 1
        END IF

        IF convieneSvuotare THEN
            FOR k = 1 TO topH
                j = topG
                DO WHILE j > 0
                    comp = comp + 1
                    IF PilaH(k) < PilaG(j) THEN
                        PilaG(j + 1) = PilaG(j)
                        j = j - 1
                        swaps = swaps + 1
                    ELSE
                        EXIT DO
                    END IF
                LOOP
                PilaG(j + 1) = PilaH(k)
                topG = topG + 1
            NEXT
            topH = 0
        END IF
    END IF
NEXT

t2 = TIMER

PRINT
PRINT "Human Sort 2:"; TAB(25); USING "##.### sec"; (t2 - t1);
PRINT "   Swaps:"; swaps; TAB(55); "Comp:"; comp
IF n < 21 THEN FOR i = 1 TO n: PRINT PilaG(i); : NEXT
PRINT STRING$(70, "_")

OPEN "sortlab.dat" FOR APPEND AS 1
FOR i = 1 TO CSRLIN
    a$ = ""
    FOR j = 1 TO 80
        a$ = a$ + CHR$(SCREEN(i, j))
    NEXT
    PRINT #1, a$
NEXT

END

