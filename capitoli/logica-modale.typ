#import "../template.typ": *

= La Logica Modale

In questo ultimo capitolo si introduce la _logica modale_, ovvero un'estensione della logica classica mediante nuovi operatori logici, detti _operatori modali_, i quali permettono di esprimere le diverse _modalità_ in cui un enunciato può essere considerato vero. Mentre la logica classica si limita a stabilire se un enunciato sia vero o falso in generale, la logica modale permette di distinguere, ad esempio, tra ciò che è vero _necessariamente_ e ciò che è vero soltanto _possibilmente_, oppure tra ciò che è vero _sempre_ e ciò che è vero soltanto _a volte_. Dunque, in un certo senso, fornisce diverse modalità, o parametrizzazioni, sulla verità di una formula o di un enunciato.

== _Storia e Motivazioni_

La logica modale nasce in ambito filosofico, per trattare concetti come la _conoscenza_ e la _necessità_. Già Aristotele, nel _De Interpretatione_ e negli _Analitici Primi_, aveva studiato gli enunciati della forma "è necessario che" ed "è possibile che", sviluppando una teoria dei _sillogismi modali_, e il tema fu ripreso ampiamente dai logici medievali. La logica modale moderna nasce, invece, all'inizio del XX secolo, con il lavoro di C. I. Lewis, il quale, insoddisfatto dell'implicazione materiale della logica classica, per la quale, ad esempio, una formula falsa implica qualunque formula, introdusse la nozione di _implicazione stretta_, ovvero di un'implicazione che vale _necessariamente_. Nel 1932, Lewis e Langford definirono i sistemi assiomatici $S 1, dots, S 5$, di cui i sistemi $S 4$ e $S 5$ sono ancora oggi tra i più studiati. Nel 1933, Gödel osservò che il sistema $S 4$ può essere letto come una logica della _dimostrabilità_, in cui $square A$ significa "$A$ è dimostrabile", e mostrò che la logica intuizionistica può essere tradotta in $S 4$. Nel 1957, Prior introdusse la _logica temporale_, e negli anni Cinquanta e Sessanta von Wright e Hintikka svilupparono, rispettivamente, la logica _deontica_, che tratta l'obbligo e il permesso, e la logica _epistemica_, che tratta la conoscenza e la credenza. La svolta decisiva, infine, arrivò con Kripke che, tra il 1959 e il 1963, introdusse la _semantica dei mondi possibili_, la stessa che abbiamo visto, in una sua variante, per la logica intuizionistica. Grazie a questa semantica, la logica modale è oggi uno strumento fondamentale anche in informatica, ad esempio per la verifica formale dei programmi e dei sistemi concorrenti, e nell'intelligenza artificiale, per rappresentare la conoscenza e le credenze degli agenti.

La logica modale si ottiene estendendo la logica classica, di qualunque ordine, con due operatori modali unari, detti _box_ ($square$) e _diamond_ ($diamond$). Questi due operatori sono _duali_, nello stesso modo in cui lo sono i quantificatori $forall$ ed $exists$, per cui vale
$
  diamond A equiv not square not A
$
ovvero, $A$ è possibile se e solo se non è necessario che $not A$. Il significato degli operatori modali non è fissato una volta per tutte, ma dipende dall'interpretazione che si sceglie di assegnare loro. Alcuni possibili significati sono i seguenti:

#align(center, block(above: 1.2em, below: 1.2em, table(columns: 3, align: (left, left, left), inset: 7pt, stroke: line-thickness,
  [*Interpretazione*], [*Significato di $square A$*], [*Significato di $diamond A$*],
  [aletica], [$A$ è necessariamente vera], [$A$ è possibilmente vera],
  [epistemica], [un agente crede (o sa) $A$], [un agente ritiene $A$ possibile],
  [temporale], [$A$ è sempre vera], [$A$ è vera a volte],
  [dimostrabilità], [$A$ è dimostrabile], [$A$ non è contraddittoria],
)))

L'interpretazione _aletica_, ovvero quella della necessità e della possibilità, è quella originaria, mentre l'interpretazione _epistemica_ è una delle più famose e popolari, siccome permette di ragionare sulla conoscenza degli agenti, ed è dunque particolarmente importante nell'intelligenza artificiale. L'interpretazione come _dimostrabilità_, infine, è quella osservata da Gödel, e possiede anche un significato computazionale. Infatti, attraverso la corrispondenza di Curry-Howard, è possibile associare alle logiche modali dei $lambda$-calcoli tipati, in cui il tipo $square A$ può essere letto, ad esempio, come il tipo dei programmi di tipo $A$ che sono _chiusi_, ovvero che non dipendono da alcuna ipotesi, un significato computazionale che permette loro, dunque, di essere eseguiti in qualunque contesto.

Strettamente collegata alla logica modale è la _logica temporale_, che si ottiene interpretando gli operatori modali in senso temporale, ovvero leggendo i mondi possibili come istanti di tempo, ed eventualmente aggiungendo nuovi operatori. Ad esempio, si possono considerare i seguenti operatori:
- $square A$: la formula $A$ vale sempre, in tutti gli istanti futuri
- $diamond A$: la formula $A$ vale in qualche istante futuro
- $circle.small A$: la formula $A$ vale nell'istante immediatamente successivo
- $A$ _until_ $B$: la formula $A$ deve rimanere vera in tutti gli istanti successivi, finché non diventa vera la formula $B$
L'operatore $circle.small$ (_next_) presuppone che il tempo sia _discreto_, ovvero che ogni istante abbia un istante successivo, mentre l'operatore _until_ è un operatore binario, che non può essere espresso mediante $square$ e $diamond$. La logica temporale è alla base della _verifica formale_ dei sistemi, in cui si vuole dimostrare, ad esempio, che un programma concorrente non raggiungerà _mai_ uno stato di errore, ovvero che vale $square not "errore"$, oppure che ogni richiesta riceverà _prima o poi_ una risposta, ovvero che vale $square ("richiesta" -> diamond "risposta")$.

== _La Sintassi della Logica Modale_

Come per la logica proposizionale, definiamo, innanzitutto, il linguaggio della logica modale. Scegliamo un alfabeto _minimale_, senza i connettivi $and$, $or$ e l'operatore $diamond$, che verranno introdotti come abbreviazioni. L'insieme di connettivi ${->, bot}$ è, infatti, una base completa per la logica proposizionale classica, ovvero ogni altro connettivo può essere definito a partire da essi, e, analogamente, l'operatore $diamond$ si definisce a partire da $square$ e dalla negazione.

#definizione(title: [Alfabeto della logica modale])[
  L'_alfabeto_ della logica modale proposizionale è costituito dai seguenti simboli:
  + i _simboli proposizionali_ $p_0, p_1, p_2, dots$
  + i _connettivi_ $->$ e $bot$
  + l'_operatore modale_ $square$
  + i _simboli ausiliari_ $($ e $)$
  L'insieme delle formule _atomiche_ è $"AT" = {p_0, p_1, p_2, dots} union {bot}$.
]

#definizione(title: [Formule modali ben formate])[
  L'insieme #pb[Wff] delle formule modali _ben formate_ è il più piccolo insieme $X$ tale che:
  + $p_i in X$ per ogni $i in NN$, e $bot in X$
  + se $A, B in X$, allora $(A -> B) in X$
  + se $A in X$, allora $(not A) in X$
  + se $A in X$, allora $(square A) in X$
]

Si noti che, siccome tra i connettivi dell'alfabeto non compare la negazione, la clausola (_iii_) va intesa come l'abbreviazione $not A := A -> bot$, ed è quindi ridondante. La mantieniamo, tuttavia, perché la negazione compare esplicitamente negli assiomi.

A differenza della logica proposizionale classica, non esiste un'unica logica modale, ma un'intera famiglia di logiche modali, che differiscono per i principi che vengono assunti sugli operatori modali. Ad esempio, nell'interpretazione aletica è naturale assumere che ciò che è necessario sia anche vero, ovvero $square A -> A$, mentre nell'interpretazione epistemica un agente potrebbe credere qualcosa di falso, per cui lo stesso principio non è più accettabile. Per questo motivo, le logiche modali vengono definite in modo parametrico rispetto ad un insieme $Z$ di assiomi aggiuntivi, mediante un sistema deduttivo _alla Hilbert_, simile a quello già introdotto per la logica intuizionistica.

#definizione(title: [Logica modale normale])[
  Sia $Z$ un insieme di formule modali. La _logica modale normale_ $L[Z]$ è il più piccolo insieme $X$ di formule tale che:
  + $Z subset.eq X$
  + per ogni scelta delle formule $A, B, C$, l'insieme $X$ contiene le seguenti formule, dette _assiomi_:
    - (P1) $A -> (B -> A)$
    - (P2) $(A -> (B -> C)) -> ((A -> B) -> (A -> C))$
    - (P3) $(not B -> not A) -> ((not B -> A) -> B)$
    - (P4) $square (A -> B) -> (square A -> square B)$
  + $X$ è chiuso rispetto alle seguenti operazioni:
    - (#pb[Mp]) se $A in X$ e $A -> B in X$, allora $B in X$
    - (#pb[Nec]) se $A in X$, allora $square A in X$
  Scriviamo $tack_(L[Z]) A$ per indicare che $A in L[Z]$.
]

L'insieme $Z$ è, dunque, l'insieme degli assiomi propri della logica che si vuole considerare. Gli assiomi (P1), (P2) e (P3) sono gli assiomi della logica proposizionale classica alla Hilbert, e sono scritti come _schemi_, ovvero ogni loro istanza, ottenuta sostituendo delle formule qualsiasi ad $A$, $B$ e $C$, è un assioma. Gli assiomi (P1) e (P2) sono gli stessi assiomi utilizzati nella presentazione alla Hilbert della logica intuizionistica. L'assioma (P3), invece, è ciò che rende la logica _classica_, ed è equivalente alla regola #pb[Raa]. Questi tre assiomi sono tutte tautologie, e sono sufficienti a derivare, insieme al _modus ponens_, tutte le tautologie della logica proposizionale classica, anche quelle in cui compaiono formule modali, che vengono trattate come se fossero atomiche. Ad esempio, $square p -> square p$ è derivabile in quanto istanza della tautologia $A -> A$. L'unico assioma propriamente modale è l'assioma (P4), detto _assioma_ #pb[K], che afferma che l'operatore $square$ distribuisce sull'implicazione. Infatti, se è necessario che $A$ implichi $B$, e se $A$ è necessaria, allora anche $B$ è necessaria. Nell'interpretazione epistemica, ad esempio, l'assioma afferma che la conoscenza di un agente è chiusa rispetto al _modus ponens_.

Equivalentemente, la logica $L[Z]$ può essere presentata come un sistema deduttivo, formato da assiomi, regole di inferenza e da una nozione di derivazione. Gli assiomi sono le istanze degli schemi (P1)--(P4), e le formule di $Z$. Le regole di inferenza sono il _modus ponens_ e la necessitazione:
#alberi(rule(name: [#pb[Mp]], $B$, $A$, $A -> B$), rule(name: [#pb[Nec]], $square A$, $A$))

#definizione(title: [Derivazione])[
  Una _derivazione_ in $L[Z]$ è una sequenza finita $A_1, dots, A_n$ di formule tale che, per ogni $i in [1, n]$, vale una delle seguenti condizioni:
  - $A_i$ è un assioma
  - $A_i equiv B$ ed esistono $j, k < i$ tali che $A_j equiv A$ e $A_k equiv A -> B$, ovvero $A_i$ si ottiene mediante #pb[Mp]
  - $A_i equiv square A$ ed esiste $k < i$ tale che $A_k equiv A$, ovvero $A_i$ si ottiene mediante #pb[Nec]
  Scriviamo $tack_(L[Z]) A$ se esiste una derivazione $A_1, dots, A_n$ tale che $A_n equiv A$.
]

#definizione(title: [Derivabilità da ipotesi])[
  Sia $Omega$ un insieme di formule.
  - Se $Omega$ è finito, scriviamo $Omega tack_(L[Z]) A$ per indicare che $tack_(L[Z]) and.big Omega -> A$, dove $and.big Omega$ è la congiunzione di tutte le formule di $Omega$
  - Se $Omega$ è infinito, scriviamo $Omega tack_(L[Z]) A$ per indicare che esiste un sottoinsieme finito $Omega_0 subset.eq Omega$ tale che $Omega_0 tack_(L[Z]) A$
]

Infine, possiamo definire la _logica modale minimale_.

#definizione(title: [Logica modale minimale])[
  La logica $L[emptyset]$ è detta _logica modale normale minimale_, ed è indicata semplicemente con #pb[K].
]

La logica #pb[K] utilizza, dunque, soltanto l'assioma #pb[K], ovvero l'assioma (P4), oltre agli assiomi proposizionali, ed è la più debole tra le logiche modali normali, ovvero è contenuta in ognuna di esse. Successivamente, le diverse logiche modali normali si ottengono aggiungendo a #pb[K] degli _schemi_ di assiomi. Se $N_1, dots, N_k$ sono nomi di schemi di formule, indichiamo con $N_1 dots N_k$ l'insieme
$
  N_1^* union dots union N_k^*, quad "dove" quad N_i^* = {A | A "è un'istanza dello schema" N_i}
$
Ad esempio, $L[T 4]$ è la logica modale normale in cui sono assiomi tutte le istanze degli schemi $T$ e $4$. Alcuni degli schemi più importanti sono i seguenti:
- (D) $square A -> diamond A$
- (T) $square A -> A$
- (4) $square A -> square square A$
- (B/5) $A -> square diamond A$
- (.2) $diamond square A -> square diamond A$

Il significato di ognuno di questi schemi dipende dall'interpretazione considerata.
- Lo schema (D) afferma che ciò che è necessario è anche possibile, ovvero che ciò che è necessariamente vero, è anche possibilmente vero.
- Lo schema (T) afferma che ciò che è necessario è anche vero. Nell'interpretazione epistemica, esso afferma che un agente può sapere soltanto ciò che è vero. Nell'interpretazione come dimostrabilità, esso esprime una forma di _correttezza_, ovvero, se $A$ è dimostrabile, allora $A$ è vera.
- Lo schema (4) afferma che ciò che è necessario è necessariamente necessario. Nell'interpretazione epistemica, esso è l'assioma di _introspezione positiva_, ovvero, se un agente conosce $A$, allora sa di conoscere $A$.
- Lo schema (B) afferma che ciò che è vero è necessariamente possibile.
- Lo schema (.2) afferma che, se è possibile che $A$ diventi necessaria, allora è necessario che $A$ rimanga possibile. Esso è un principio di potenza espressiva intermedia tra gli schemi (4) e (5).

A partire da questi schemi, si definiscono alcune delle logiche modali più studiate:
$
  D := L[D], quad T := L[T], quad K 4 := L[4], quad S 4 := L[T 4], quad S 4.2 := L[T 4 .2], quad S 5 := L[T 4 B]
$
Si noti che la logica $S 5$ può essere definita, equivalentemente, come $L[T 5]$, poiché gli schemi (4) e (B) possono essere sostituiti dal solo schema (5), in presenza dello shcema (T).

Queste logiche formano una _gerarchia_ rispetto alla derivabilità, ovvero alcune di esse derivano tutti i teoremi di altre logiche. Ad esempio, ogni teorema di #pb[K] è un teorema di qualunque altra logica normale, e ogni teorema di $T$ è un teorema di $S 4$, poiché $S 4$ contiene tutti gli assiomi di $T$. Meno banalmente, ogni teorema di $D$ è un teorema di $T$, poiché lo schema (D) è derivabile in $T$. Infatti, l'istanza $square not A -> not A$ dello schema (T), per contrapposizione, dà la formula $A -> not square not A$, ovvero $A -> diamond A$. Componendola con l'istanza $square A -> A$ dello schema (T), si ottiene $square A -> diamond A$. Analogamente, lo schema (.2) è derivabile in $S 5$, per cui $S 4 subset.eq S 4.2 subset.eq S 5$, ed è in questo senso che il principio (.2) è intermedio tra (4) e (5). La gerarchia è rappresentata nel seguente diagramma, in cui ogni logica contiene tutte le logiche che si trovano più in basso e sono collegate ad essa:

#grafo(larghezza: 200pt, altezza: 190pt,
  nodi: (
    (100, 10, [], $S 5$),
    (100, 50, [], $S 4.2$),
    (100, 90, [], $S 4$),
    (60, 130, $T$, []),
    (150, 130, [], $K 4$),
    (60, 160, $D$, []),
    (100, 185, [], $bold(K)$),
  ),
  archi: ((0, 1), (1, 2), (2, 3), (2, 4), (3, 5), (5, 6), (4, 6)))

Tutte le inclusioni del diagramma sono strette, ovvero ogni logica deriva teoremi che le logiche più in basso non derivano. Ad esempio, lo schema (T) non è derivabile in $D$, e lo schema (4) non è derivabile in $T$. Dimostrare che una formula _non_ è derivabile in una logica, tuttavia, richiede una semantica, e questo sarà possibile mediante la _semantica di Kripke_, nella quale gli schemi visti corrispondono a proprietà della relazione di accessibilità tra i mondi. Ad esempio, come vedremo, lo schema (T) corrisponde alla riflessività della relazione, lo schema (4) alla transitività, lo schema (B) alla simmetria e lo schema (D) alla serialità, ovvero al fatto che da ogni mondo sia accessibile almeno un altro mondo. In particolare, i modelli di $S 4$ sono quelli la cui relazione di accessibilità è un preordine, esattamente come nei modelli di Kripke per la logica intuizionistica, ed è questa la ragione profonda per cui la logica intuizionistica può essere tradotta nella logica $S 4$.

== _La Semantica di Kripke per la Logica Modale_

La semantica dei mondi possibili, o _semantica di Kripke_, è una delle semantiche più intuitive e popolari per la logica modale, ed è la stessa semantica che abbiamo precedentemente studiato, in una sua variante, cotruita per la logica intuizionistica. L'idea è di valutare le formule non in un'unica situazione, ma in un insieme di _mondi possibili_, collegati tra loro da una relazione di _accessibilità_. Sia $#pb[Prop]$ l'insieme dei simboli proposizionali.

#definizione(title: [Frame e modello di Kripke])[
  - Un _frame_ è una struttura $F = ⟨U, R⟩$, dove $U$ è un insieme non vuoto, i cui elementi sono detti _mondi_, ed $R subset.eq U times U$ è una relazione binaria su $U$, detta _relazione di accessibilità_. In altre parole, un frame è un grafo orientato.
  - Una _valutazione_ su un frame $F = ⟨U, R⟩$ è una funzione $V : U -> 2^#pb[Prop]$.
  - Un _modello di Kripke_ è un frame dotato di una valutazione, ovvero una tripla $cal(M) = ⟨U, R, V⟩$.
]

La valutazione $V$ specifica, per ogni mondo, quali simboli proposizionali sono veri in quel mondo, ovvero, nell'interpretazione epistemica, la conoscenza di un agente in quel mondo. A differenza dei modelli di Kripke per la logica intuizionistica, la relazione $R$ è del tutto arbitraria, e la valutazione non deve essere monotona. Il significato della relazione $R$ dipende dal contesto in cui si utilizza la semantica. Infatti, $w R u$ può significare, ad esempio, che dal mondo $w$ si può transitare nel mondo $u$, che l'istante $u$ segue l'istante $w$, oppure che l'agente, trovandosi nel mondo $w$, considera il mondo $u$ come possibile. Alternativamente, che da una dimostrazione di $u$ è possibile derivare una dimostrazione di $w$.

#definizione(title: [Soddisfacibilità])[
  Sia $cal(M) = ⟨U, R, V⟩$ un modello di Kripke. La relazione di _soddisfacibilità_ $cal(M), w tack.rr A$, per $w in U$ e $A in #pb[Wff]$, è definita induttivamente come segue:
  + $cal(M), w tack.rr p$ se e solo se $p in V(w)$, per $p$ atomica
  + $cal(M), w tack.rr.not bot$
  + $cal(M), w tack.rr not A$ se e solo se $cal(M), w tack.rr.not A$
  + $cal(M), w tack.rr A and B$ se e solo se $cal(M), w tack.rr A$ e $cal(M), w tack.rr B$
  + $cal(M), w tack.rr A or B$ se e solo se $cal(M), w tack.rr A$ oppure $cal(M), w tack.rr B$
  + $cal(M), w tack.rr A -> B$ se e solo se $cal(M), w tack.rr A$ implica $cal(M), w tack.rr B$
  + $cal(M), w tack.rr square A$ se e solo se, per ogni $u$ tale che $w R u$, vale $cal(M), u tack.rr A$
  + $cal(M), w tack.rr diamond A$ se e solo se esiste $u$ tale che $w R u$ e $cal(M), u tack.rr A$
]

I connettivi proposizionali vengono, quindi, valutati in modo classico, mondo per mondo, e le clausole per $not$, $and$ e $or$ sono coerenti con le abbreviazioni introdotte nella sezione precedente. Gli operatori modali, invece, riguardano i mondi accessibili. Infatti, $square A$ è vera in $w$ se $A$ è vera in _tutti_ i mondi accessibili da $w$, mentre $diamond A$ è vera in $w$ se $A$ è vera in _almeno un_ mondo accessibile da $w$. Si noti che la clausola per $diamond$ non è indipendente, ma segue da quella per $square$ e dall'abbreviazione $diamond A := not square not A$. Infatti, $w tack.rr not square not A$ se e solo se non è vero che tutti i mondi accessibili da $w$ soddisfano $not A$, ovvero se e solo se esiste un mondo accessibile da $w$ che soddisfa $A$. Si noti, inoltre, che se da un mondo $w$ non è accessibile alcun mondo, allora $w tack.rr square A$ per ogni formula $A$, poiché la condizione è vacuamente vera, mentre $w tack.rr.not diamond A$ per ogni formula $A$.

#esempio[
  Si consideri il seguente modello, in cui ogni mondo è etichettato con i letterali che vi sono veri:
  #align(center, cetz.canvas(length: 1cm, {
    import cetz.draw: *
    set-style(stroke: line-thickness + black)
    let r = 0.55
    let pos = (w1: (0, 2), w3: (3, 2), w2: (0, 0), w4: (3, 0))
    let lab = (w1: $P, Q$, w3: $P, not Q$, w2: $not P, Q$, w4: $not P, Q$)
    for (k, p) in pos {
      circle(p, radius: r)
      content(p, lab.at(k))
    }
    content((-1, 2), $w_1$)
    content((4, 2), $w_3$)
    content((-1, 0), $w_2$)
    content((4, 0), $w_4$)
    let m = (mark: (end: ">", fill: black))
    line((r, 2), (3 - r, 2), ..m)
    line((3, 2 - r), (3, r), ..m)
    line((0, r), (0, 2 - r), ..m)
    line((r, 0), (3 - r, 0), ..m)
    line((2.6, 1.6), (0.4, 0.4), ..m)
    line((0.45, 0.25), (2.65, 1.45), ..m)
    bezier((-0.3, 2 + r - 0.05), (0.3, 2 + r - 0.05), (-0.6, 3.3), (0.6, 3.3), ..m)
    bezier((-0.3, -r + 0.05), (0.3, -r + 0.05), (-0.6, -1.3), (0.6, -1.3), ..m)
  }))
  ovvero $R = {(w_1, w_1), (w_1, w_3), (w_2, w_1), (w_2, w_2), (w_2, w_3), (w_2, w_4), (w_3, w_2), (w_3, w_4)}$. Valgono le seguenti affermazioni:
  + $cal(M), w_1 tack.rr P and square P$, poiché $P$ è vera in $w_1$ e nei mondi accessibili da $w_1$, ovvero $w_1$ stesso e $w_3$. Senza il cappio su $w_1$, per verificare $square P$ non si dovrebbe controllare che $P$ valga in $w_1$.
  + $cal(M), w_1 tack.rr Q and diamond Q$, poiché $Q$ è vera in $w_1$, che è accessibile da sé stesso. Senza il cappio, l'affermazione non varrebbe, poiché l'unico altro mondo accessibile da $w_1$ è $w_3$, in cui $Q$ è falsa.
  + $cal(M), w_1 tack.rr not square Q$, poiché $w_1 R w_3$ e $Q$ è falsa in $w_3$.
  + $cal(M), w_2 tack.rr Q and diamond not Q$, poiché $Q$ è vera in $w_2$, e $w_2 R w_3$, con $Q$ falsa in $w_3$.
  + $cal(M), w_3 tack.rr P$.
  + $cal(M), w_3 tack.rr square not P$, poiché i mondi accessibili da $w_3$ sono $w_2$ e $w_4$, in cui $P$ è falsa.
  + $cal(M), w_4 tack.rr square P and not diamond P$, poiché da $w_4$ non è accessibile alcun mondo, per cui $square P$ è vacuamente vera e $diamond P$ è falsa.
]

La soddisfacibilità in un mondo si estende, come di consueto, alle nozioni di verità in un modello e di validità. In logica modale, tuttavia, è importante distinguere anche la validità in un _frame_, che non dipende dalla valutazione scelta.

#definizione(title: [Verità e validità])[
  - $cal(M) tack.rr A$, ovvero $A$ è _vera nel modello_ $cal(M)$, se $cal(M), u tack.rr A$ per ogni mondo $u in U$, e $cal(M) tack.rr Sigma$ se $cal(M) tack.rr A$ per ogni $A in Sigma$
  - $tack.rr A$, ovvero $A$ è _valida_, se $cal(M) tack.rr A$ per ogni modello $cal(M)$
  - $F tack.rr A$, ovvero $A$ è _valida nel frame_ $F$, se $⟨F, V⟩ tack.rr A$ per ogni valutazione $V$ su $F$
  - $F, w tack.rr A$ se $⟨F, V⟩, w tack.rr A$ per ogni valutazione $V$ su $F$
]

La validità in un frame quantifica su _tutte_ le valutazioni, e dipende, dunque, soltanto dalla struttura del grafo $⟨U, R⟩$. È proprio questa nozione che permette di collegare gli schemi di assiomi alle proprietà della relazione di accessibilità.

== _Definibilità Modale_

Sebbene si possa dimostrare che l'assioma #pb[K] sia valido in ogni frame, gli altri schemi di assiomi, invece, sono validi soltanto nei frame la cui relazione di accessibilità $R$ soddisfa delle opportune proprietà, che possono essere espresse nel linguaggio del primo ordine con il simbolo di relazione $R$ e l'uguaglianza, interpretando il frame $⟨U, R⟩$ come una struttura del primo ordine.

#definizione(title: [Definibilità])[
  Sia $A$ una formula modale, e sia $Phi$ una proprietà del primo ordine nel linguaggio con $R$ e $=$. Si dice che $A$ _definisce_ $Phi$ se, per ogni frame $F$,
  $
    F tack.rr A quad <==> quad F tack.rr Phi
  $
  Analogamente, un insieme di formule $Sigma$ definisce $Phi$ se, per ogni frame $F$, vale $F tack.rr Sigma$ se e solo se $F tack.rr Phi$. In tal caso, si dice anche che la logica $L[Sigma]$ definisce $Phi$. Questa nozione ci permette di codificare e tradurre un opportuno schema di assiomi della logica modale in logica classica del primo ordine.
]

Gli schemi visti nella sezione precedente definiscono le seguenti proprietà del primo ordine:

#align(center, block(above: 1.2em, below: 1.2em, table(columns: 3, align: (center, left, left), inset: 7pt, stroke: line-thickness,
  [*Schema*], [*Formula*], [*Proprietà di $R$*],
  [(D)], [$square A -> diamond A$], [_serialità_: $forall x exists y. x R y$],
  [(T)], [$square A -> A$], [_riflessività_: $forall x. x R x$],
  [(4)], [$square A -> square square A$], [_transitività_: $forall x y z. (x R y and y R z -> x R z)$],
  [(B)], [$diamond square A -> A$], [_simmetria_: $forall x y. (x R y -> y R x)$],
  [(.2)], [$diamond square A -> square diamond A$], [_direzionalità_: $forall x y z. (x R y and x R z -> exists w. (y R w and z R w))$],
)))

La serialità afferma che ogni mondo ha almeno un successore, mentre la riflessività afferma che ogni mondo è accessibile da sé stesso. Lo schema (B) è scritto nella forma $diamond square A -> A$, che è equivalente alla forma $A -> square diamond A$ vista in precedenza. Infatti, sostituendo $not A$ ad $A$ in quest'ultima, e contrapponendo, si ottiene $not square diamond not A -> A$ e, siccome $diamond not A$ equivale a $not square A$, si ha $not square diamond not A equiv not square not square A equiv diamond square A$. La direzionalità, infine, è esattamente la proprietà di _confluenza_ già incontrata nel teorema di Church-Rosser. Dunque, per relazioni $R$ tali che da qualunque $x$ si possono raggiungere due mondi $y$ e $z$, allora esiste un mondo $w$ raggiungibile sia da $y$ che da $z$. Dimostriamo, ad esempio, la corrispondenza per lo schema (4). Gli altri casi si dimostrano in modo analogo.

#proposizione[
  Lo schema $square alpha -> square square alpha$ definisce la transitività $forall x y z. (x R y and y R z -> x R z)$.
]

#dimostrazione[
  Dimostriamo le due implicazioni.
  - ($==>$) Supponiamo che $R$ sia transitiva, e siano $V$ una valutazione e $w$ un mondo tali che $w tack.rr square alpha$. Siano $w'$ e $w''$ tali che $w R w'$ e $w' R w''$. Per transitività vale $w R w''$, e quindi $w'' tack.rr alpha$. Siccome $w''$ è un qualunque successore di $w'$, vale $w' tack.rr square alpha$, e, siccome $w'$ è un qualunque successore di $w$, vale $w tack.rr square square alpha$.
  - ($<==$) Supponiamo che $F tack.rr square alpha -> square square alpha$, e siano $w, v, u$ tali che $w R v$ e $v R u$. Vogliamo mostrare che $w R u$. Siccome lo schema è valido nel frame _per ogni valutazione_, possiamo scegliere la valutazione che rende $alpha$ vera esattamente nei successori di $w$, ovvero $V(alpha) = {x | w R x}$. Con questa valutazione, vale $w tack.rr square alpha$ per costruzione, e quindi, per ipotesi, $w tack.rr square square alpha$. Siccome $w R v$, segue che $v tack.rr square alpha$ e, siccome $v R u$, che $u tack.rr alpha$, ovvero $u in V(alpha)$, cioè $w R u$.
]

Il punto chiave della seconda implicazione è la scelta della valutazione, siccome la validità nel frame permette di scegliere la valutazione più conveniente, e quella scelta fa sì che la formula $alpha$ _descriva_ l'insieme dei successori di $w$.

Combinando le corrispondenze della tabella, si ottiene la caratterizzazione, in logica classica del primo ordine, dei frame che validano le principali logiche modali. Un frame $⟨U, R⟩$ valida tutti i teoremi della logica:
- #pb[K], qualunque sia la relazione $R$, come abbiamo visto
- $K D$, se e solo se $R$ è seriale, ovvero ogni mondo ha almeno un successore. Questa è un'ipotesi utile in molte logiche, ad esempio in quelle deontiche ed epistemiche, perché garantisce che le credenze o gli obblighi non siano contraddittori
- $K T$, se e solo se $R$ è riflessiva
- $S 4 = K T 4$, se e solo se $R$ è un preordine, ovvero è riflessiva e transitiva. Si noti che non è necessario aggiungere lo schema (D), poiché una relazione riflessiva è, in particolare, seriale, e infatti lo schema (D) è derivabile da (T)
- $S 4.2 = S 4 + .2$, se e solo se $R$ è un preordine direzionale. La logica $S 4.2$ è una logica intermedia tra $S 4$ ed $S 5$, ovvero $S 4 subset.neq S 4.2 subset.neq S 5$, ed è utilizzata principalmente per descrivere la conoscenza acquisita in un certo _mondo_
- $S 5 = S 4 + B$, se e solo se $R$ è una relazione di equivalenza, ovvero è riflessiva, transitiva e simmetrica

Più in generale, quindi, ogni formula modale può essere tradotta in una formula del primo ordine, mediante la cosiddetta _traduzione standard_, che associa ad ogni simbolo proposizionale $p$ un predicato unario $P(x)$, che afferma che $p$ è vero nel mondo $x$, e che traduce $square A$ in $forall y. (x R y -> A(y))$. Per tutte le logiche modali la cui relazione di accessibilità è descritta da una proprietà del primo ordine, come quelle viste, è quindi possibile tradurre la logica modale nella logica classica del primo ordine. Ci si può chiedere, allora, che senso abbia utilizzare la logica modale, se essa può essere codificata nella logica classica. La risposta è che la logica modale è più semplice, intuitiva e concreta. Infatti, le sue formule non menzionano esplicitamente i mondi né la relazione $R$, e si prestano meglio a descrivere ragionamenti sulla necessità, sulla conoscenza o sul tempo. Inoltre, a differenza della più generica logica del primo ordine, molte logiche modali proposizionali, tra cui #pb[K], $S 4$ ed $S 5$, sono _decidibili_.
