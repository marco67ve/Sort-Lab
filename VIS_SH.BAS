' VIS_SH.BAS
' Demo visuale Shell Sort con istogrammi ASCII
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
PRINT "Shell Sort - Demo Visuale"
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
' SHELL SORT
' --------------------------------------------------
gap = n \ 2

DO WHILE gap > 0
    FOR i = gap + 1 TO n
        j = i - gap
        DO WHILE j > 0
            IF A(j) > A(j + gap) THEN
                SWAP A(j), A(j + gap)
               
                ' Coordinate per l'animazione
                row1 = RigaBase + j - 1
                row2 = row1 + gap
                SWAP Colori(j), Colori(j + gap)
                ' Animazione delle barre scambianti
                CALL StepBarra(row1, row2, A(j), Colori(j), Colori(j + gap))
                CALL Disegna(A())

                j = j - gap
            ELSE
                EXIT DO
            END IF
        LOOP
    NEXT i
    gap = gap \ 2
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
