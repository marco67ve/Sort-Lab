# SORTLAB — Laboratorio di algoritmi di ordinamento / Sorting Algorithm Laboratory

**Marco da Venezia, 1987/88**  
Scritto in GW-BASIC, riscritto in QuickBASIC per la compilazione `.exe`  
*Written in GW-BASIC, rewritten in QuickBASIC for `.exe` compilation*

---

## Cos'è / What it is

**IT** — SORTLAB è un piccolo laboratorio didattico scritto da me durante gli anni delle scuole superiori, a Venezia, verso la fine degli anni '80. Il programma mette a confronto sette algoritmi di ordinamento su un array di interi generato casualmente, misurando per ciascuno il tempo di esecuzione, il numero di scambi e il numero di confronti.

Non è niente di speciale dal punto di vista tecnico — è il lavoro di uno studente curioso — ma lo pubblico qui perché fa parte di una raccolta di progetti di quel periodo che voglio preservare.

**EN** — SORTLAB is a small didactic benchmark I wrote during my high school years in Venice, in the late 1980s. The program compares seven sorting algorithms on a randomly generated integer array, measuring execution time, number of swaps, and number of comparisons for each.

It's nothing special from a technical standpoint — it's the work of a curious student — but I'm publishing it here as part of a collection of projects from that period that I want to preserve.

---

## Algoritmi implementati / Implemented algorithms

| Algoritmo / Algorithm | Note / Notes |
|---|---|
| **Count Sort** | Non basato su confronti; gestisce interi con duplicati. / Not comparison-based; handles integers with duplicates. `Swaps` e/and `Comp`: N/A. |
| **Bubble Sort** | Con ottimizzazione `EXIT FOR` se nessuno scambio avviene. / With `EXIT FOR` optimization when no swaps occur. |
| **Exchange Sort** | Variante del Bubble Sort con indici `i` e `j` distinti. / Bubble Sort variant with distinct `i` and `j` indices. |
| **Selection Sort** | Cerca il minimo ad ogni passata. / Finds the minimum at each pass. |
| **Shell Sort** | Insertion Sort a distanza variabile (gap decrescente). / Variable-gap Insertion Sort (decreasing gap). |
| **Quick Sort** | Implementazione iterativa con stack esplicito, pivot centrale. / Iterative implementation with explicit stack, middle pivot. |
| **Human Sort 1** | Di fatto un Insertion Sort classico, scritto in modo naturale e intuitivo. / Essentially a classic Insertion Sort, written in a natural and intuitive way. |
| **Human Sort 2** | Algoritmo originale, ispirato al modo in cui ordinavo i Lego da bambino. / Original algorithm, inspired by the way I used to sort Lego bricks as a child. |

---

## Human Sort 2 — nota sull'algoritmo / algorithm note

**IT** — Human Sort 2 nasce da un ricordo d'infanzia: quando ordinavo i mattoncini Lego per colore o dimensione, tendevo a fare una prima passata rapida separando i pezzi in due gruppi ("va bene" / "non va bene"), per poi sistemare il secondo gruppo inserendolo in quello già ordinato.

L'algoritmo usa due pile:
- **Pila G** (*Good*): elementi già in ordine crescente.
- **Pila H** (*Hold*): elementi che non si adattano alla cima di G.

Ad ogni elemento, se è ≥ alla cima di G va direttamente in G; altrimenti finisce in H. La pila H viene svuotata per inserzione in G quando conviene. Il risultato è un algoritmo adattivo più veloce del Selection Sort su array parzialmente ordinati.

**EN** — Human Sort 2 was born from a childhood memory: when sorting Lego bricks by color or size, I used to make a quick first pass separating pieces into two groups ("good" / "hold"), then insert the second group back into the already-sorted one.

The algorithm uses two stacks:
- **Stack G** (*Good*): elements already in ascending order.
- **Stack H** (*Hold*): elements that don't fit on top of G.

Each element either goes directly onto G (if ≥ its top) or onto H. Stack H is flushed by insertion into G when convenient. The result is an adaptive algorithm that outperforms Selection Sort on partially sorted arrays.

---

## Come funziona / How it works

All'avvio viene chiesta la dimensione dell'array (1–1000). Con `n ≤ 20` viene stampato anche il contenuto dell'array ordinato dopo ogni algoritmo. I risultati vengono salvati nel file `SORTLAB.DAT`.

*At startup the array size is requested (1–1000). With `n ≤ 20`, the sorted array is also printed after each algorithm. Results are appended to `SORTLAB.DAT`.*

```
Dimensione array (max 1000, max 20 per demo, 0 per uscire): 10

Array:
 7  2  9  1  4  7  0  3  6  2

Count Sort:              0.000 sec   Swaps: N/A   Comp: N/A
Bubble Sort:             0.000 sec   Swaps: 18    Comp: 45
Exchange Sort:           0.000 sec   Swaps: 13    Comp: 45
Selection Sort:          0.000 sec   Swaps:  7    Comp: 45
Shell Sort:              0.000 sec   Swaps:  9    Comp: 19
QuickSort:               0.000 sec   Swaps:  8    Comp: 11
Human Sort 1:            0.000 sec   Swaps: 18    Comp: 25
Human Sort 2:            0.000 sec   Swaps:  5    Comp: 12
```

---

## Requisiti / Requirements

- **QB64** (consigliato per eseguirlo oggi / recommended to run it today on Windows/Linux/macOS): [https://www.qb64.org](https://www.qb64.org)
- Oppure / Or: DOSBox + QuickBASIC 4.5 per un'esperienza autentica anni '80 / *for an authentic 1980s experience*

Il sorgente è `.BAS` standard QuickBASIC, senza librerie esterne.  
*The source is standard QuickBASIC `.BAS`, no external libraries.*

---

## Contesto storico / Historical context

**IT** — A quell'epoca i personal computer in Italia erano soprattutto Commodore 64, Spectrum e — nelle scuole più attrezzate — i primi PC IBM-compatibili con DOS. QuickBASIC era uno strumento serio: permetteva la compilazione in `.exe`, le subroutine strutturate e una gestione della memoria molto più comoda del vecchio GW-BASIC numerato riga per riga.

Scrivere un benchmark di algoritmi di ordinamento in QuickBASIC nel 1987/88 era, per uno studente delle superiori a Venezia, un piccolo progetto ambizioso. Lo è ancora, a modo suo.

**EN** — At the time, personal computers in Italy were mostly Commodore 64s, Spectrums, and — in better-equipped schools — the first IBM-compatible PCs running DOS. QuickBASIC was a serious tool: it offered `.exe` compilation, structured subroutines, and far more comfortable memory management than the old line-numbered GW-BASIC.

Writing a sorting algorithm benchmark in QuickBASIC in 1987/88, as a high school student in Venice, was a small ambitious project. In its own way, it still is.

---

*Pubblicato così com'è, senza modifiche al codice originale. / Published as-is, with no changes to the original code.*
