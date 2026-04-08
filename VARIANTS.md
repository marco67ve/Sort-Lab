# SORTLAB — Varianti a confronto / Algorithm variants compared

*Marco da Venezia, 1987/88*

---

## Panoramica / Overview

**IT** — Questa serie di quattro programmi nasce da una domanda semplice: quanto cambia il comportamento di un algoritmo se gli si apporta una piccola modifica? Tre confrontano un algoritmo con una sua variante; uno mette a confronto due algoritmi imparentati. Tutti usano lo stesso array casuale per entrambe le versioni, così il confronto è diretto.

**EN** — This series of four programs stems from a simple question: how much does a small change affect an algorithm's behaviour? Three compare an algorithm against a variant of itself; one compares two related algorithms. All use the same random array for both versions, making the comparison direct.

---

## File

| File | Confronto / Comparison |
|---|---|
| `BS_VS_BS.BAS` | Bubble Sort con / senza `EXIT FOR` |
| `BS_VS_EX.BAS` | Bubble Sort vs Exchange Sort |
| `CS_VS_CS.BAS` | Count Sort con / senza duplicati |
| `SE_VS_SE.BAS` | Selection Sort standard vs variante senza duplicati |

---

## BS_VS_BS.BAS — Bubble Sort con e senza `EXIT FOR`

**IT** — L'ottimizzazione classica del Bubble Sort consiste nell'interrompere il ciclo esterno se durante una passata non avviene nessuno scambio: se l'array è già ordinato (o quasi), si risparmiano molte iterazioni inutili. Questo programma misura quanto vale concretamente quell'ottimizzazione in termini di tempo e confronti, sullo stesso array casuale.

Il risultato dipende molto dall'input: su un array già quasi ordinato il guadagno è enorme; su un array completamente casuale la differenza è più contenuta ma sempre presente.

**EN** — The classic Bubble Sort optimization consists of breaking the outer loop if no swap occurs during a pass: if the array is already sorted (or nearly so), many useless iterations are saved. This program measures how much that optimization is actually worth in terms of time and comparisons, on the same random array.

The result depends heavily on the input: on a nearly sorted array the gain is dramatic; on a fully random array the difference is smaller but still consistent.

---

## BS_VS_EX.BAS — Bubble Sort vs Exchange Sort

**IT** — Bubble Sort ed Exchange Sort sono spesso confusi o trattati come sinonimi, ma hanno una differenza strutturale: il Bubble Sort confronta sempre elementi adiacenti (`j` e `j+1`), mentre l'Exchange Sort confronta ogni elemento con tutti quelli che lo seguono (`i` con tutti i `j > i`). Il numero di confronti è lo stesso — O(n²) — ma il numero di scambi e il comportamento su array parzialmente ordinati differiscono. Questo programma lo mette in evidenza.

**EN** — Bubble Sort and Exchange Sort are often confused or treated as synonyms, but they have a structural difference: Bubble Sort always compares adjacent elements (`j` and `j+1`), while Exchange Sort compares each element against all following ones (`i` against all `j > i`). The number of comparisons is the same — O(n²) — but the number of swaps and behaviour on partially sorted arrays differ. This program makes that visible.

---

## CS_VS_CS.BAS — Count Sort con e senza duplicati

**IT** — Il Count Sort nella sua forma standard gestisce i duplicati naturalmente, ricostruendo l'array con tante copie di ogni valore quante ne conta. Questa variante esplora cosa succede se invece si vogliono eliminare i duplicati: la fase di conteggio è identica, ma la ricostruzione inserisce ogni valore una sola volta. Il risultato è un array più corto, con i duplicati rimossi. Il programma confronta le due versioni sullo stesso array, mostrando sia l'output che i tempi.

**EN** — Count Sort in its standard form handles duplicates naturally, reconstructing the array with as many copies of each value as counted. This variant explores what happens if duplicates are to be removed instead: the counting phase is identical, but reconstruction inserts each value only once. The result is a shorter array with duplicates removed. The program compares both versions on the same array, showing both output and timing.

---

## SE_VS_SE.BAS — Selection Sort standard vs variante senza duplicati

**IT** — Il Selection Sort standard trova il minimo ad ogni passata e lo scambia in posizione, indipendentemente dai duplicati. La variante implementata qui integra l'eliminazione dei duplicati direttamente nell'algoritmo: usa un array `Used` per marcare gli elementi già sistemati e un array `Dest` per la destinazione, e salta i valori già presenti nel risultato. Nell'output finale, le posizioni "vuote" lasciate dai duplicati eliminati vengono visualizzate in blu.

È un esperimento più che un algoritmo definitivo: dimostra che integrare logica aggiuntiva in un algoritmo O(n²) può aumentare i confronti pur riducendo gli scambi, a seconda della densità dei duplicati nell'input.

**EN** — Standard Selection Sort finds the minimum at each pass and swaps it into position, regardless of duplicates. The variant implemented here integrates duplicate removal directly into the algorithm: it uses a `Used` array to mark already-placed elements and a `Dest` array for the output, skipping values already present in the result. In the final output, "empty" positions left by eliminated duplicates are shown in blue.

It is more of an experiment than a definitive algorithm: it demonstrates that adding extra logic into an O(n²) algorithm can increase comparisons while reducing swaps, depending on duplicate density in the input.

---

## Note generali / General notes

**IT** — In tutti e quattro i programmi, quando la dimensione dell'array è ≤ 100, viene stampato anche il contenuto dell'array ordinato per verifica visiva. È presente anche un controllo di correttezza che segnala eventuali discrepanze tra i due risultati.

Il commento `'FOR n = 2 TO 100` presente in `BS_VS_BS` e `BS_VS_EX` mostra l'intenzione originale di automatizzare confronti multipli su dimensioni crescenti — una modalità batch commentata ma pronta all'uso.

**EN** — In all four programs, when the array size is ≤ 100 (or ≤ 20 in `SE_VS_SE`), the sorted array is also printed for visual verification. A correctness check is also present, flagging any discrepancies between the two results.

The commented `'FOR n = 2 TO 100` loop in `BS_VS_BS` and `BS_VS_EX` shows the original intent to automate multiple comparisons over increasing sizes — a batch mode commented out but ready to use.

---

*Parte del progetto SORTLAB — vedere `README.md` per il contesto generale.*  
*Part of the SORTLAB project — see `README.md` for the broader context.*
