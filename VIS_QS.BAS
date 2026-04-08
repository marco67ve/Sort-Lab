' VIS_QS.BAS
' Demo visuale Quick Sort con istogrammi ASCII
' Marco da Venezia, 1988

DECLARE SUB Disegna (A%())
DECLARE SUB StepBarra (riga1%, riga2%, valore%, colore1%, colore2%)

DEFINT A-Z

RANDOMIZE TIMER

CONST n = 15, MaxV = 50, RigaBase = 7

DIM SHARED A(n), Colori(n), Blocco$, BloccoEv$

Blocco$ = CHR$(219): BloccoEv$ = CHR$(8)

' --------------------------------------------------
' Generazione dati
' --------------------------------------------------
FOR i = 1 TO n
    A(i) = INT(RND * MaxV) + 1
    Colori(i) = i
NEXT

CLS
PRINT "Quick Sort - Demo Visuale"
PRINT "========================="
PRINT
PRINT "Barra  = valore (1ö50)"
PRINT "Colore = posizione (1ö15)"

CALL Disegna(A())

COLOR 31
LOCATE 24, 1: PRINT "Premi un tasto per iniziare";
SLEEP
LOCATE 24, 1: PRINT SPACE$(30);

' --------------------------------------------------
' QUICK SORT
' --------------------------------------------------
DIM stackL(n), stackR(n)
sp = 1
stackL(sp) = 1
stackR(sp) = n

DO WHILE sp > 0
    L = stackL(sp)
    R = stackR(sp)
    sp = sp - 1

    i = L: j = R
    pivot = A((L + R) \ 2)

    DO
        WHILE A(i) < pivot: i = i + 1: WEND
        WHILE A(j) > pivot: j = j - 1: WEND

        IF i <= j THEN
            SWAP A(i), A(j)
            
            ' Coordinate per l'animazione
            row1 = RigaBase + j - 1
            row2 = RigaBase + i - 1
            SWAP Colori(j), Colori(i)
            ' Animazione delle barre scambianti
            CALL StepBarra(row1, row2, A(i), Colori(j), Colori(i))
            CALL Disegna(A())

            i = i + 1
            j = j - 1
        END IF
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

LOCATE 24, 1
COLOR 31
PRINT "Ordinamento completato!";
SLEEP
COLOR 7
CLS
END

' --------------------------------------------------
' Disegno istogramma
' --------------------------------------------------
SUB Disegna (A())
    ' Disegna barre
    FOR i = 1 TO n
        LOCATE RigaBase + i - 1, 1
        COLOR Colori(i)
        PRINT STRING$(A(i), Blocco$); A(i); SPACE$(MaxV - A(i));
    NEXT
    COLOR 7
END SUB

SUB StepBarra (riga1, riga2, valore, colore1, colore2)
       
    ' evidenzia la posizione 1
    LOCATE riga1, 1
    COLOR colore2
    PRINT STRING$(valore, BloccoEv$);
        
    ' evidenzia la posizione 2
    LOCATE riga2, 1
    COLOR colore1
    PRINT STRING$(valore, BloccoEv$);

    SLEEP 2
    COLOR 7
END SUB
