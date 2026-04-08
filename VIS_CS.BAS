' VIS_CS.BAS
' Demo visuale Count Sort con istogrammi ASCII
' Marco da Venezia, 1988

DECLARE SUB DisegnaArray ()
DECLARE SUB DisegnaFlag ()
DECLARE SUB DisegnaFreccia (posiz%)

DEFINT A-Z

CONST N = 15, MaxV = 15
CONST rigaBase = 5

DIM SHARED A(N), Flag(0 TO MaxV)
DIM SHARED blocco$

blocco$ = CHR$(219) ' 176, 177, 178, 219, secondo i gusti

RANDOMIZE TIMER

' -----------------
' Generazione dati
' -----------------
FOR i = 1 TO N
    A(i) = INT(RND * MaxV + 1)
NEXT

' -------
' Titolo
' -------
CLS
PRINT "Count Sort - Demo Visuale"
PRINT "========================="
PRINT
PRINT USING "Array valori 1ö##"; N;
PRINT TAB(25); "Contenitori"; TAB(50); "Array ordinato"

DisegnaArray
DisegnaFlag

COLOR 31
LOCATE 24, 1: PRINT "Premi un tasto per iniziare";
SLEEP
LOCATE 24, 1: PRINT SPACE$(30);

' ------------
' COUNT PHASE
' ------------
FOR i = 1 TO N
    v = A(i)
    
    ' evidenzia elemento letto
    COLOR v
    LOCATE rigaBase + i, 1
    PRINT STRING$(v, CHR$(8)) ' Pallini sui blocchi
    Flag(v) = Flag(v) + 1

    DisegnaFreccia v
    DisegnaFlag
    SLEEP 1
    DisegnaArray
NEXT

' ---------------
'  REBUILD PHASE
' ---------------
p = 1

FOR i = 1 TO MaxV
    DisegnaFreccia i
    SLEEP 1
    FOR k = 1 TO Flag(i)
        A(p) = i
        COLOR i
        LOCATE rigaBase + p, 50
        PRINT STRING$(i, blocco$); i;
        LOCATE rigaBase + i, 29 + k: PRINT CHR$(4) ' Rombo sul quadrato
        p = p + 1
        SLEEP 1
    NEXT
NEXT

' ------
'  Fine
' ------
COLOR 31
LOCATE 24, 1
PRINT "Ordinamento completato!";
SLEEP
COLOR 7
CLS
END

' ------------------------------------------------------------
' NOTE SUL COUNT SORT
'
' L'array Flag NON rappresenta le posizioni, ma i VALORI.
' Ogni indice di Flag corrisponde a un possibile valore di A().
'
' In forma generale Count Sort usa indici [0öMaxV] perch‚
' le chiavi possono includere lo zero.
' In questa demo i valori generati sono [1öMaxV] per motivi
' VISIVI (colore 0 = nero, buco poco leggibile).
' Per questo Flag(0) rimane inutilizzato, ma viene mantenuto
' per coerenza concettuale e riusabilit… dell'algoritmo.

' ATTENZIONE:
' Count Sort alloca memoria in funzione di MaxV, NON di N.
' Usare solo con intervalli di valori piccoli e densi.
' Pochi valori ma molto grandi = pessima idea!
' ------------------------------------------------------------

' -----------------
'  Disegno array A
' -----------------
SUB DisegnaArray
    FOR i = 1 TO N
        COLOR A(i)
        LOCATE rigaBase + i, 1
        PRINT STRING$(A(i), blocco$); A(i)
    NEXT
END SUB

' -------------
' Disegno flag
' -------------
SUB DisegnaFlag
    FOR i = 1 TO MaxV
        COLOR i
        LOCATE rigaBase + i, 25
        PRINT USING "[##] "; i;
        PRINT STRING$(Flag(i), CHR$(254)) ' Quadrato
    NEXT
END SUB

' --------------------------------------------------
' Freccia spaziale
' --------------------------------------------------
SUB DisegnaFreccia (posiz)
    FOR i = 1 TO 15
        LOCATE rigaBase + i, 23: PRINT " ";
    NEXT
    COLOR posiz + 16
    LOCATE rigaBase + posiz, 23
    PRINT CHR$(16) ' Freccia
END SUB

