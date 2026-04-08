' CS_VS_CS.BAS
' Confronto Count Sort con e senza duplicati
' Count sort vale per numeri interi
' Marco da Venezia, 1987/88

RANDOMIZE 0 ' TIMER

CLS

INPUT "Grandezza Array (max 100 per output a video)"; n

DIM ArrayRND(n), ArraySort(n), ArrayCount(0 TO n + 1)

' --- Creazione array casuale ---
FOR i = 1 TO n
    a = INT(RND * n)
    ArrayRND(i) = a
    IF n < 101 THEN PRINT a;
NEXT
PRINT

' --- COUNT SORT CON DUPLICATI ---
FOR i = 1 TO n
    ArraySort(i) = ArrayRND(i)
NEXT

REDIM ArrayCount(0 TO n + 1) ' azzera l'array di conteggio

t0 = TIMER

' Conta occorrenze
FOR i = 1 TO n
    ArrayCount(ArraySort(i)) = ArrayCount(ArraySort(i)) + 1
NEXT

' Ricostruisci array ordinato
index = 1
FOR i = 0 TO n
    FOR j = 1 TO ArrayCount(i)
        ArraySort(index) = i
        index = index + 1
    NEXT
NEXT

PRINT : PRINT "Count sort con duplicati terminato in"; TIMER - t0; "secondi:"

' Stampa
IF n < 101 THEN
    PRINT
    FOR i = 1 TO index - 1
        PRINT ArraySort(i);
    NEXT
    PRINT
END IF


' --- COUNT SORT SENZA DUPLICATI ---
FOR i = 1 TO n
    ArraySort(i) = ArrayRND(i)
NEXT

REDIM ArrayCount(0 TO n + 1) ' azzera l'array di conteggio

t0 = TIMER

' conta occorrenze
FOR i = 1 TO n
    ArrayCount(ArraySort(i)) = ArrayCount(ArraySort(i)) + 1
NEXT

' ricostruisci array ordinato senza duplicati
index = 1
FOR i = 0 TO n
    IF ArrayCount(i) > 0 THEN
        ArraySort(index) = i
        index = index + 1
    END IF
NEXT

PRINT : PRINT "Count sort senza duplicati terminato in "; TIMER - t0; " secondi:"

' stampa
IF n < 101 THEN
    PRINT
    FOR i = 1 TO index - 1
        PRINT ArraySort(i);
    NEXT
    PRINT
END IF

END

