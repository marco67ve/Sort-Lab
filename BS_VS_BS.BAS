' BS_VS_BS.BAS
' Confronto fra Bubble Sort con e senza EXIT FOR
' Marco da Venezia, 1987/88

CLS

INPUT "Dimensione array (max 1000, max 100 per demo): ", n

IF n < 1 OR n > 1000 THEN n = 10

'FOR n = 2 TO 100 ' per confronti multipli

REDIM A(n), B(n)

' --- array con numeri casuali ---
FOR i = 1 TO n
    x = INT(RND * n)
    A(i) = x
    B(i) = x
    IF n < 101 THEN PRINT x;
NEXT
PRINT : PRINT

' --------------------------
'  BUBBLESORT con EXIT FOR
' --------------------------
t1 = TIMER
swapA = 0: compA = 0
FOR i = 1 TO n - 1
    swapped = 0
    FOR j = 1 TO n - 1
        compA = compA + 1
        IF A(j) > A(j + 1) THEN
            SWAP A(j), A(j + 1)
            swapA = swapA + 1
            swapped = 1
        END IF
    NEXT
    IF swapped = 0 THEN EXIT FOR
NEXT
t2 = TIMER
PRINT "Bubble Sort:   "; USING "##.### sec"; (t2 - t1);
PRINT "   Swaps:"; swapA; "   Comp:"; compA
IF n < 101 THEN FOR i = 1 TO n: PRINT A(i); : NEXT: PRINT : PRINT

' --------------------------
'  BUBBLESORT senza EXIT FOR
' --------------------------
t1 = TIMER
swapB = 0: compB = 0
FOR i = 1 TO n - 1
    FOR j = 1 TO n - 1
        compB = compB + 1
        IF B(j) > B(j + 1) THEN
            SWAP B(j), B(j + 1)
            swapB = swapB + 1
        END IF
    NEXT
NEXT
t2 = TIMER
PRINT "Bubble Sort:   "; USING "##.### sec"; (t2 - t1);
PRINT "   Swaps:"; swapB; "   Comp:"; compB
IF n < 101 THEN FOR i = 1 TO n: PRINT B(i); : NEXT: PRINT : PRINT

' ----------
'  Verifica
' ----------
FOR i = 1 TO n
    errore = 0
    IF A(i) <> B(i) THEN PRINT "Errore:"; n, i, A(i); B(i): errore = 1
NEXT
IF errore THEN SLEEP

'NEXT

