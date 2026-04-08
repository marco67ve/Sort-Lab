# SORTLAB — Demo visuali / Visual demos

*Marco da Venezia, 1988*

---

## Panoramica / Overview

**IT** — Oltre al programma principale `SORTLAB.BAS`, il progetto include otto demo visuali animate, una per ciascun algoritmo. Le demo mostrano l'ordinamento passo passo con istogrammi ASCII colorati, usando i 16 colori del modo testo DOS. Ogni barra rappresenta il valore di un elemento; il colore rappresenta la sua posizione originale nell'array, così è possibile seguire visivamente come ogni elemento "viaggia" verso la sua destinazione.

**EN** — In addition to the main `SORTLAB.BAS` program, the project includes eight animated visual demos, one per algorithm. The demos show sorting step by step using colored ASCII histograms, exploiting the 16 colors of DOS text mode. Each bar represents an element's value; its color represents its original position in the array, so you can visually follow how each element "travels" to its destination.

---

## File

| File | Algoritmo / Algorithm |
|---|---|
| `VIS_BS.BAS` | Bubble Sort |
| `VIS_CS.BAS` | Count Sort |
| `VIS_EX.BAS` | Exchange Sort |
| `VIS_HS.BAS` | Human Sort 1 |
| `VIS_QS.BAS` | Quick Sort |
| `VIS_SE.BAS` | Selection Sort |
| `VIS_SH.BAS` | Shell Sort |
| `HS2_DEMO.BAS` | Human Sort 2 |

---

## Come funzionano / How they work

**IT** — Tutte le demo (tranne `HS2_DEMO.BAS`) seguono la stessa struttura:

1. Viene generato un array casuale di 15 elementi con valori 1–50.
2. L'istogramma viene disegnato a schermo: ogni riga è un elemento, la lunghezza della barra è il suo valore, il colore è la sua posizione originale.
3. Si preme un tasto per avviare l'ordinamento.
4. Ad ogni scambio, le due barre coinvolte vengono evidenziate brevemente prima di essere ridisegnate nella nuova posizione.
5. Al termine appare il messaggio "Ordinamento completato!".

**EN** — All demos (except `HS2_DEMO.BAS`) share the same structure:

1. A random array of 15 elements with values 1–50 is generated.
2. The histogram is drawn on screen: each row is one element, bar length is its value, color is its original position.
3. Press any key to start sorting.
4. On each swap, the two involved bars are briefly highlighted before being redrawn in their new position.
5. At the end, "Ordinamento completato!" is displayed.

---

## Note per algoritmo / Per-algorithm notes

### VIS_CS.BAS — Count Sort

**IT** — Questa demo è strutturalmente diversa dalle altre perché il Count Sort non esegue scambi. Lo schermo è diviso in tre colonne: l'array originale a sinistra, i contenitori di conteggio al centro, l'array ordinato a destra. Una freccia colorata scorre i contenitori durante la fase di ricostruzione. Il commento nel codice spiega perché `Flag(0)` viene mantenuto anche se i valori generati partono da 1: coerenza concettuale e riusabilità.

**EN** — This demo is structurally different from the others because Count Sort performs no swaps. The screen is divided into three columns: the original array on the left, the count buckets in the center, the sorted array on the right. A colored arrow scans the buckets during the rebuild phase. The comment in the code explains why `Flag(0)` is kept even though generated values start at 1: conceptual consistency and reusability.

### HS2_DEMO.BAS — Human Sort 2

**IT** — La demo dell'Human Sort 2 ha una struttura completamente diversa, coerente con la natura dell'algoritmo. Non usa istogrammi ma mostra direttamente le due pile G e H in forma numerica. Si vedono gli elementi entrare uno per uno, venire smistati tra G (fila principale, in verde) e H (fila parcheggio, in rosso), e poi gli elementi di H reinseriti per inserzione in G con una piccola animazione di scorrimento orizzontale.

**EN** — The Human Sort 2 demo has a completely different structure, consistent with the nature of the algorithm. It does not use histograms but shows the two stacks G and H directly in numeric form. You can watch elements arrive one by one, being routed between G (main queue, in green) and H (holding queue, in red), and then H elements reinserted into G by insertion, with a small horizontal scrolling animation.

---

## Requisiti / Requirements

- **QB64** (consigliato / recommended): [https://www.qb64.org](https://www.qb64.org)
- Oppure / Or: DOSBox + QuickBASIC 4.5

**IT** — Le demo usano `SLEEP` per il timing delle animazioni e i codici colore DOS (1–15). In QB64 girano senza modifiche. Su hardware originale DOS la velocità dipendeva dalla CPU: su un PC dell'epoca i tempi di `SLEEP` erano tarati per risultare fluidi su un 8086/8088 a 4–8 MHz.

**EN** — The demos use `SLEEP` for animation timing and DOS color codes (1–15). They run unmodified in QB64. On original DOS hardware, speed depended on the CPU: `SLEEP` timings were calibrated to feel smooth on an 8086/8088 at 4–8 MHz.

---

*Parte del progetto SORTLAB — vedere `README.md` per il contesto generale.*  
*Part of the SORTLAB project — see `README.md` for the broader context.*
