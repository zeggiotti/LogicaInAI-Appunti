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
