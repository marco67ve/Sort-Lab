' DEDUP.BAS
' Eliminazione duplicati in array ordinati

t1 = TIMER
p = 1
FOR i = 2 TO n
    IF A(i) <> A(p) THEN
        p = p + 1
        A(p) = A(i)
    END IF
NEXT
t2 = TIMER
PRINT "Dedup finale:"; TAB(25); USING "##.### sec"; (t2 - t1)
FOR i = 1 TO n: PRINT A(i); : NEXT

