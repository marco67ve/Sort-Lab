' HUMAN SORT 2 - Demo vers. cognitiva a triangolo
' Marco da Venezia, 1988
' Compilare con codice debug per Ctrl-C

DECLARE SUB Blocchetto (x!, y!, valore!, colore!)
DECLARE SUB MostraGH (G!(), b!, H!(), c!)

CLS

RANDOMIZE TIMER

n = 25 ' Impostare max 25

DIM F(n + 1), G(n + 1), H(n + 1)

' --- GENERA I NUMERI CASUALI (1-99)

PRINT "Human Sort 2 - Visual Demo"
PRINT "=========================="
PRINT "F (fila da ordinare):"
  
FOR i = 1 TO n
    F(i) = INT(RND * 99) + 1
    COLOR 14: PRINT USING " ##"; F(i);
    COLOR 7
NEXT

' --------------------------
' HUMAN SORT 2 - PASSO PASSO
' --------------------------
b = 0
c = 0

FOR i = 1 TO n

    x = F(i)

    LOCATE 4, i * 3 - 2: COLOR 11: PRINT USING " ##"; F(i)
    LOCATE 6, 1: PRINT SPACE$(79)
    LOCATE 6, 1: PRINT " Numero in posizione"; i; "="; x

    ' Primo elemento va in G
    IF b = 0 THEN
        b = 1
        G(b) = x
        LOCATE 7, 1: PRINT SPACE$(79)
        LOCATE 7, 1: PRINT " G era vuoto "; CHR$(26); " inserisco"; x; "in G"
    ELSE
        ' Confronto con cima di G
        IF x >= G(b) THEN
            b = b + 1
            G(b) = x
            LOCATE 7, 1: PRINT SPACE$(79)
            LOCATE 7, 1: PRINT x; ">="; G(b - 1); CHR$(26); " inserisco in G"
        ELSE
            c = c + 1
            H(c) = x
            LOCATE 7, 1: PRINT SPACE$(79)
            LOCATE 7, 1: PRINT x; "<"; G(b); CHR$(26); " parcheggio in H"
        END IF
    END IF

    MostraGH G(), b, H(), c
    SLEEP 1

    ' --------------------------------------------------------
    ' INSERIMENTO H in G
    ' --------------------------------------------------------
    IF c > 0 THEN
        IF i = n OR F(i + 1) >= H(c) THEN

            LOCATE 20, 1: COLOR 7: PRINT "Inserimento ";
            COLOR 12: PRINT "fila H "; CHR$(26);
            COLOR 10: PRINT " fila G"
            COLOR 7
            SLEEP 1

            FOR k = 1 TO c
                j = b
                DO WHILE j > 0 AND H(k) < G(j)
                    G(j + 1) = G(j)
                    j = j - 1
                LOOP
                G(j + 1) = H(k)
                b = b + 1

                ' --- Animazione inserimento H(k) ---
                colH = 1 + (k - 1) * 3

                ' 1) Salita verticale
                SLEEP 1
                LOCATE 16, colH: PRINT "   "
                LOCATE 12, 1
                COLOR 12
                PRINT USING " ##"; H(k)
               
                ' 2) Calcolo posizione di arresto
                posStop = 1
                FOR t = 1 TO b
                    IF H(k) < G(t) THEN EXIT FOR
                    posStop = posStop + 1
                NEXT
                colStop = 1 + (posStop - 1) * 3

                ' 3) Scorrimento orizzontale
                col = 1'colH
                DO WHILE col < colStop
                    LOCATE 12, col
                    COLOR 12
                    PRINT USING " ##"; H(k)
                    SLEEP 1
                    LOCATE 12, col
                    PRINT "   "
                    col = col + 3
                LOOP
               
                ' Cancella H(k)
                H(k) = 0
                MostraGH G(), b, H(), c
               
            NEXT

            c = 0
            MostraGH G(), b, H(), c
            LOCATE 20, 1: PRINT SPACE$(79)
        END IF
    END IF

NEXT

LOCATE 20, 1
COLOR 14: PRINT "Ordinamento completato."
COLOR 7
PRINT
END

' ---------------------
' Visualizza blocchetto
' ---------------------
SUB Blocchetto (x, y, valore, colore)
    COLOR colore
    LOCATE y, x
    PRINT USING "###"; valore
    COLOR 7
END SUB

' ---------------------
' VISUALIZZAZIONE G e H
' ---------------------
SUB MostraGH (G(), b, H(), c)
   
    COLOR 7, 0

    ' G in alto
    LOCATE 10, 1: PRINT SPACE$(79)
    LOCATE 11, 1: PRINT SPACE$(79)

    LOCATE 10, 1: PRINT "G (fila principale):"
    FOR i = 1 TO b
        CALL Blocchetto(1 + (i - 1) * 3, 11, G(i), 10)
    NEXT

    ' H in basso
    LOCATE 15, 1: PRINT SPACE$(79)
    LOCATE 16, 1: PRINT SPACE$(79)

    LOCATE 15, 1: PRINT "H (fila parcheggio):"
    FOR i = 1 TO c
        CALL Blocchetto(1 + (i - 1) * 3, 16, H(i), 12)
    NEXT
END SUB

