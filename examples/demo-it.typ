// examples/demo-it.typ — Documento dimostrativo completo in italiano per Opalith Typst
// Compila dalla root della repo:  typst compile --root . examples/demo-it.typ examples/demo-it.pdf

#import "../lib.typ": *
#import plots: *

#show: opalith.with(
  title: "Trasmissione Numerica e Sistemi Embedded",
  subtitle: "Dai Fondamenti della Teoria dei Segnali al Condizionamento Hardware e Controllo Real-Time",
  author: "Simone Lapomarda",
  professor: "Prof. A. Rossi",
  institution: "Università degli Studi di Padova",
  department: "Dipartimento di Ingegneria dell'Informazione",
  degree: "Corso di Laurea in Ingegneria Informatica",
  course-code: "Codice: IN01123456 · 9 CFU",
  academic-year: "2026/2027",
  date: "Novembre 2026",
  header-title: "Trasmissione Numerica e Sistemi Embedded",
  lang: "it",
  accent: "C09000",     // Oro classico Opalith
  qed: "hollow",        // "hollow" (□) | "square" (■) | "smiley"
  equation-numbering: "chapter",
)

// ==============================================================================
= Fondamenti di Teoria dei Segnali e Campionamento
// ==============================================================================

== Segnali a Banda Limitata e Dominio della Frequenza <sec:segnali_frequenza>

Nei #uline[sistemi di comunicazione numerica], l'obiettivo fondamentale è trasmettere informazione binaria attraverso un canale fisico soggetto a vincoli di banda finita, distorsione lineare e rumore termico additivo.

Si consideri un segnale deterministico a tempo continuo $x(t) in cal(L)^2(RR)$. La sua *trasformata di Fourier* è definita come:
$ X(f) = FF{x(t)} = integral_(-infinity)^(+infinity) x(t) e^(-j 2 pi f t) dd t $ <eq:fourier_def>
con la corrispondente trasformata inversa di sintesi data da:
$ x(t) = invF{X(f)} = integral_(-infinity)^(+infinity) X(f) e^(j 2 pi f t) dd f $

#dfn("Segnale a Banda Limitata")[
  Un segnale a tempo continuo $x(t)$ si dice #uline[strettamente limitato in banda] nel senso di Fourier se esiste una frequenza di taglio finita $B > 0$, detta *banda nominale*, tale che il suo spettro si annulli identicamente al di fuori di $[-B, B]$:
  $ X(f) = 0, #quad forall |f| > B $
]

Per il teorema di conservazione dell'energia di Parseval, l'energia totale $E_x$ di un segnale ad energia finita si conserva identicamente passando dal dominio del tempo a quello della frequenza:
$ E_x = integral_(-infinity)^(+infinity) |x(t)|^2 dd t = integral_(-infinity)^(+infinity) |X(f)|^2 dd f = integral_(-B)^(+B) |X(f)|^2 dd f $

Nei sistemi ingegneristici reali, la limitazione in banda garantisce che $x(t)$ sia una funzione liscia e analitica su $RR$, escludendo discontinuità di salto nel dominio del tempo e assicurando una forte correlazione tra campioni adiacenti.

== Il Teorema del Campionamento di Nyquist-Shannon <sec:nyquist_shannon>

Il campionamento rappresenta il ponte fondamentale tra il mondo fisico continuo e l'elaborazione numerica discreta. Nel campionamento uniforme periodico, un segnale continuo $x(t)$ viene valutato a istanti regolari multipli del periodo $T_s$:
$ x[n] defeq x(n T_s), #quad f_s defeq 1 / T_s $
dove $f_s$ è la frequenza di campionamento in Hertz. Se la conversione avviene troppo lentamente, le componenti spettrali ad alta frequenza si sovrappongono in banda base (fenomeno dell'*aliasing*), degradando irreversibilmente il segnale. La domanda centrale risolta da Nyquist (1928) e Shannon (1949) è: _qual è la frequenza minima di campionamento necessaria per ricostruire fedelmente un segnale continuo?_

#pagebreak()

#thm("Teorema del Campionamento (Nyquist-Shannon)")[
  Sia $x(t)$ un segnale a tempo continuo strettamente limitato in banda $[-B, B]$. Se la frequenza di campionamento $f_s$ soddisfa la condizione di non sovrapposizione:
  $ f_s >= 2B $ <eq:nyquist_rate>
  allora il segnale continuo $x(t)$ può essere ricostruito *esattamente e senza distorsione* per ogni $t in RR$ a partire dai soli campioni $x(n T_s)$ tramite interpolazione cardinale:
  $ x(t) = sum_(n=-infinity)^(+infinity) x(n T_s) sinc((t - n T_s) / T_s) $
  dove $sinc(u) defeq sin(pi u) / (pi u)$ per $u != 0$ e $sinc(0) = 1$.
]

#dem("Dimostrazione Spettrale")[
  Il campionamento impulsivo ideale si modella moltiplicando $x(t)$ per un pettine di impulsi di Dirac $p(t) = sum_(n=-infinity)^(+infinity) delta(t - n T_s)$:
  $ x_p (t) = x(t) dot sum_(n=-infinity)^(+infinity) delta(t - n T_s) = sum_(n=-infinity)^(+infinity) x(n T_s) delta(t - n T_s) $
  Applicando la proprietà di Fourier che associa al prodotto nel tempo la convoluzione in frequenza, e ricordando che $FF{p(t)} = f_s sum_(k=-infinity)^(+infinity) delta(f - k f_s)$:
  $ X_p (f) = X(f) * P(f) = f_s sum_(k=-infinity)^(+infinity) X(f - k f_s) $
  Lo spettro campionato $X_p (f)$ è costituito da infinite repliche spettrali centrate nei multipli interi $k f_s$. Quando $f_s - B >= B <==> f_s >= 2B$, le repliche adiacenti non si sovrappongono. La replica in banda base ($k = 0$) può quindi essere isolata tramite un filtro passa-basso ideale:
  $ H_"ric" (f) = T_s rectop(f / (2B)) = cases(T_s & |f| <= B, 0 & |f| > B) $
  Moltiplicando $X(f) = X_p (f) dot H_"ric" (f)$ e antitrasformando nel dominio del tempo si ottiene la serie cardinale di Whittaker-Shannon.
]

#figure(
  plot-canvas(length: 0.72cm, {
    import draw: *
    draw-axes(
      xmin: -8.6, xmax: 8.6,
      ymin: 0, ymax: 1.75,
      xlabel: [$f$ [kHz]],
      ylabel: $X_p (f)$,
      xticks: ((-6, $-f_s$), (-2, $-B$), (0, $0$), (2, $B$), (6, $f_s$)),
      yticks: (),
      show-grid: true,
    )
    plot-polygon(
      ((-2, 0), (-1, 1), (1, 1), (2, 0)),
      fill: rgb("C09000").lighten(78%),
      stroke: (paint: rgb("C09000"), thickness: 1.4pt),
    )
    plot-polygon(
      ((4, 0), (5, 1), (7, 1), (8, 0)),
      fill: teal.lighten(82%),
      stroke: (paint: teal, thickness: 1.2pt),
    )
    plot-polygon(
      ((-8, 0), (-7, 1), (-5, 1), (-4, 0)),
      fill: teal.lighten(82%),
      stroke: (paint: teal, thickness: 1.2pt),
    )
    line(
      (-3, 0), (-3, 1.3), (3, 1.3), (3, 0),
      stroke: (paint: coldef, thickness: 1.1pt, dash: "dashed"),
    )
    line((-0.12, 1), (0.12, 1), stroke: 0.65pt + luma(70))
    content((0, 1.0), box(fill: white.transparentize(15%), inset: 1.5pt, text(size: 7.5pt)[$f_s X_0$]), anchor: "south", padding: 2pt)
    content((3.15, 1.32), text(size: 8pt, fill: coldef)[$H_"ric" (f)$], anchor: "west")
    content((6, 1.12), text(size: 7.5pt, fill: teal)[$k = +1$], anchor: "south")
    content((-6, 1.12), text(size: 7.5pt, fill: teal)[$k = -1$], anchor: "south")
  }),
  caption: [Rappresentazione nel dominio della frequenza del campionamento periodico senza aliasing ($f_s > 2B$).],
) <fig:spettro_campionamento>

#pagebreak()

== Interferenza Inter-Simbolo e Criterio di Nyquist <sec:isi_nyquist>

Quando impulsi modulati si propagano lungo un canale a banda limitata, la dispersione temporale fa sovrapporre le code degli impulsi adiacenti, generando #uline[Interferenza Inter-Simbolo] (ISI).

#frm("Criterio di Nyquist per ISI Nulla")[
  Affinché un filtro sagomatore d'impulso $g(t)$ non introduca interferenza agli istanti ottimi di decisione $t = m T$, la sua risposta in frequenza $G(f)$ deve soddisfare:
  $ sum_(k=-infinity)^(+infinity) G(f - k / T) = T, #quad forall |f| <= 1 / (2T) $ <eq:nyquist_isi>
]

#oss("Efficienza Spettrale vs. Sensibilità al Jitter")[
  L'impulso a banda minima teorica che soddisfa l'@eq:nyquist_isi è l'impulso cardinale $sinc$, che raggiunge $B_min = 1 / (2T) = R_s / 2 " Hz"$. Tuttavia, poiché le code della $sinc$ decadono lentamente come $1 / t$, piccoli errori di sincronismo o jitter di clock producono serie di ISI divergenti.
]

#figure(
  plot-canvas(length: 1.05cm, {
    import draw: *
    draw-axes(
      xmin: -4.2, xmax: 4.2,
      ymin: -0.35, ymax: 1.4,
      xlabel: [$t / T$],
      ylabel: $g(t)$,
      xticks: ((-4, $-4$), (-3, $-3$), (-2, $-2$), (-1, $-1$), (1, $1$), (2, $2$), (3, $3$), (4, $4$)),
      yticks: (),
      show-grid: true,
    )
    line((-4.2, 1), (4.2, 1), stroke: (paint: luma(225), thickness: 0.4pt, dash: "dotted"))
    plot-area(
      t => if calc.abs(t) < 1e-4 { 1.0 } else { calc.sin(calc.pi * t) / (calc.pi * t) },
      -1, 1,
      fill: rgb("C09000").lighten(84%),
    )
    plot-fn(
      t => if calc.abs(t) < 1e-4 { 1.0 } else { calc.sin(calc.pi * t) / (calc.pi * t) },
      -4.2, 4.2,
      samples: 180,
      stroke: (paint: rgb("C09000"), thickness: 1.5pt),
    )
    for k in (-3, -2, -1, 1, 2, 3) {
      circle((k, 0), radius: 0.065, fill: coldef, stroke: none)
    }
    circle((0, 1), radius: 0.065, fill: coldef, stroke: none)
    content((-0.18, 1.06), text(size: 8.5pt)[$1$], anchor: "south-east")
  }),
  caption: [Impulso ideale di Nyquist $g(t) = sinc(t / T)$ con zeri esatti in tutti gli istanti di simbolo $t = m T$ non nulli.],
) <fig:nyquist_sinc>

#ex("Spettro a Coseno Rialzato")[
  Per ottenere un rapido decadimento temporale senza code infinite, i sistemi reali adottano il filtro a *coseno rialzato* con fattore di roll-off $alpha in [0, 1]$. La banda occupata risulta:
  $ B = (1 + alpha) / (2T) = R_s / 2 (1 + alpha) $
  Per un collegamento operante a $R_s = 100 " kbaud"$ con roll-off $alpha = 0.25$, la banda di canale richiesta è $B = 100 / 2 (1.25) = 62.5 " kHz"$.
]

// ==============================================================================
= Condizionamento Analogico e Front-End Elettronico
// ==============================================================================

== Progetto di un Filtro Anti-Aliasing Attivo <sec:filtro_attivo>

Prima che un segnale analogico possa essere convertito in sicurezza da un ADC, un #uline[filtro anti-aliasing] analogico deve attenuare il rumore spettrale e i disturbi oltre la frequenza di Nyquist $f_s / 2$.

#figure(
  circuits.circuit({
    import circuits: *
    opamp("oa", (3.8, 0))
    wire("oa.plus", (2.5, -0.415), (2.5, -1.05))
    earth("g", (2.5, -1.05))
    node("in", (-0.6, 0.415), label: $v_"in" (t)$)
    resistor("r1", (-0.6, 0.415), (1.6, 0.415), label: $R_1$)
    wire((1.6, 0.415), "oa.minus")
    node("jn", (1.6, 0.415))
    wire((1.6, 0.415), (1.6, 1.7))
    resistor("r2", (1.6, 1.7), (5.3, 1.7), label: $R_2$)
    wire((5.3, 1.7), (5.3, 0))
    wire((1.6, 1.7), (1.6, 3.2))
    capacitor("c1", (1.6, 3.2), (5.3, 3.2), label: $C_1$)
    wire((5.3, 3.2), (5.3, 1.7))
    node("jr1", (1.6, 1.7))
    node("jr2", (5.3, 1.7))
    wire("oa.out", (5.3, 0))
    node("jo", (5.3, 0))
    wire((5.3, 0), (6.2, 0))
    node("out", (6.2, 0), label: $v_"out" (t)$)
  }),
  caption: [Stadio filtro passa-basso attivo invertente del primo ordine per interfaccia ADC.],
) <fig:passabasso_attivo>

L'analisi nodale sulla massa virtuale al morsetto invertente fornisce la funzione di trasferimento di Laplace:
$ W(s) = (V_"out" (s)) / (V_"in" (s)) = -(Z_2(s)) / (Z_1(s)) = -(R_2 parallel 1 / (s C_1)) / R_1 = -R_2 / R_1 dot 1 / (1 + s R_2 C_1) $

#prp("Frequenza di Taglio e Guadagno in Banda Passante")[
  Definendo $A_0 defeq -R_2 / R_1$ (guadagno in continua) e $omega_H defeq 1 / (R_2 C_1)$, il modulo della risposta in frequenza vale:
  $ |W(j omega)| = (|A_0|) / sqrt(1 + (omega / omega_H)^2) $
  Alla pulsazione di taglio $omega = omega_H$, il guadagno si riduce di un fattore $sqrt(2)$, corrispondente alla convenzionale attenuazione di $-3 " dB"$.
]

#warn("Saturazione e Binari di Alimentazione")[
  Un amplificatore operazionale reale non può superare le proprie tensioni di alimentazione:
  $ V_(E E) + V_"sat" <= v_"out" (t) <= V_(C C) - V_"sat" $
  Pilotare l'amplificatore oltre questi limiti provoca un severo #uline[clipping armonico], generando armoniche spurie ad alta frequenza che rientrano in banda base come aliasing.
]

#nt("Polarizzazione DC a Singola Alimentazione")[
  Nei moderni sistemi embedded unipolari (microcontrollori a $0$–$3.3 " V"$), il morsetto non invertente va polarizzato a $V_"ref" = V_(D D) / 2 = 1.65 " V"$ tramite un partitore resistivo disaccoppiato per centrare la dinamica d'uscita.
]

#pagebreak()

== Segnaposto per Schemi Complessi da Slide

Le slide del docente e i datasheet contengono spesso diagrammi a blocchi complessi da ritagliare e inserire in fase di revisione. Usando `#figplaceholder(...)` la compilazione non si blocca mai durante la lezione:

#figplaceholder("Slide 22 (Prof. Rossi): Schema a blocchi del ricevitore supereterodina con mixer I/Q e amplificatore a guadagno programmabile (PGA)")

== Esercizio di Dimensionamento

#exer("Dimensionamento del Filtro Anti-Aliasing")[
  Dimensionare il filtro passa-basso attivo del primo ordine in @fig:passabasso_attivo per interfacciare un sensore sismico a un ADC operante a $f_s = 20 " kHz"$. Specifiche di progetto:
  + Banda a $-3 " dB"$ (frequenza di taglio) pari a $f_H = 4 " kHz"$.
  + Guadagno in banda passante in modulo $|A_0| = 5$ ($14 " dB"$).
  + Resistenza d'ingresso $R_1 >= 10 " k"Omega$ per non caricare il trasduttore.

  Scegliere valori commerciali standard (serie E12) per $R_1$, $R_2$ e $C_1$.
]

#sol[
  + *Scelta di $R_1$ e $R_2$:* fissando $R_1 = 10 " k"Omega$ per rispettare il vincolo sulla resistenza d'ingresso, la resistenza di retroazione necessaria per $|A_0| = R_2 / R_1 = 5$ è:
    $ R_2 = 5 dot 10 " k"Omega = 50 " k"Omega #quad arrow.r.long^"E12" #quad R_2 = 47 " k"Omega $
    ottenendo un guadagno effettivo $|A_(0,"eff")| = 4.7$ (scostamento inferiore al $6%$).
  + *Calcolo della capacità $C_1$:* dalla relazione $omega_H = 2 pi f_H = 1 / (R_2 C_1)$ si ricava:
    $ C_1 = 1 / (2 pi f_H R_2) = 1 / (2 pi dot 4000 dot 47 times 10^3) approx 846 " pF" #quad arrow.r.long^"E12" #quad C_1 = 820 " pF" $
]

// ==============================================================================
= Elaborazione Numerica e Implementazione Real-Time
// ==============================================================================

== Algoritmo di Acquisizione con Buffer Circolare <sec:buffer_circolare>

Nelle architetture a microcontrollore real-time (es. ARM Cortex-M o RISC-V), le conversioni ADC sono innescate da timer hardware periodici e trasferite in memoria via DMA o interrupt veloci. Per disaccoppiare acquisizione ed elaborazione evitando #link(<sec:nyquist_shannon>)[aliasing o data race], si utilizza un #uline[buffer circolare lock-free].

#algo(
  "Filtraggio FIR causale real-time su buffer circolare",
  input: [Nuovo campione ADC `x_new`, indice di scrittura `w_idx`],
  output: [Buffer aggiornato `B[0...N-1]`, uscita filtrata `y`],
  lines: (
    [`B[w_idx]` $<-$ `x_new`],
    [`w_idx` $<-$ `(w_idx + 1) mod N`],
    [`acc` $<-$ `0`],
    [*for* `k` $<-$ `0` *to* `M - 1` *do*],
    [#h(1.4em)`idx` $<-$ `(w_idx - 1 - k + N) mod N`],
    [#h(1.4em)`acc` $<-$ `acc + h[k] * B[idx]`],
    [*end for*],
    [*return* `acc`],
  ),
)

== Implementazione in C Embedded <sec:codice_c>

Il listato seguente mostra la Interrupt Service Routine (ISR) in C eseguita su un target embedded a 32 bit, con accesso diretto ai registri `ADC1->DR` e `DAC1->DHR12R1`:

```c
#include <stdint.h>
#define BUFFER_SIZE   64
#define TAPS_COUNT    8

static volatile uint16_t adc_buffer[BUFFER_SIZE];
static volatile uint8_t  head_idx = 0;

// Coefficienti FIR simmetrici (rappresentazione fixed-point Q15)
static const int16_t fir_coeffs[TAPS_COUNT] = {
    1024, 3450, 7812, 11420, 11420, 7812, 3450, 1024
};

void ADC_Timer_IRQHandler(void) {
    // 1. Acquisizione campione e inserimento nel buffer circolare
    adc_buffer[head_idx] = ADC1->DR;
    head_idx = (head_idx + 1) & (BUFFER_SIZE - 1);

    // 2. Calcolo della somma di convoluzione discreta
    int32_t accumulator = 0;
    for (int k = 0; k < TAPS_COUNT; ++k) {
        uint8_t sample_idx = (head_idx - 1 - k) & (BUFFER_SIZE - 1);
        accumulator += (int32_t)fir_coeffs[k] * adc_buffer[sample_idx];
    }

    // 3. Scalatura dell'uscita per il DAC unipolare a 12 bit
    int16_t filtered = (int16_t)(accumulator >> 15);
    DAC1->DHR12R1 = (uint16_t)(filtered + 2048);
}
```

== Confronto delle Prestazioni tra Topologie di Filtri <sec:tabella_benchmark>

La @tab:confronto_filtri riassume il compromesso computazionale misurato su un microcontrollore ARM Cortex-M4 a $168 " MHz"$ al variare della topologia di filtro digitale.

#figure(
  booktable(
    columns: (auto, auto, auto, auto, auto),
    align: (left, center, center, center, center),
    header: ([Architettura Filtro], [Ordine], [Cicli CPU / Campione], [Latenza [$mu$s]], [Stabilità]),
    [Media Mobile Semplice (SMA)], [8], [18], [0.11], [Incondizionata],
    [FIR a Coseno Rialzato], [16], [42], [0.25], [Incondizionata],
    [FIR a Coseno Rialzato], [32], [85], [0.51], [Incondizionata],
    [Butterworth IIR (Biquad)], [4 (2 biquad)], [24], [0.14], [Condizionata],
    [Chebyshev Tipo I IIR], [4 (2 biquad)], [26], [0.15], [Condizionata],
  ),
  caption: [Complessità e latenza di esecuzione delle principali topologie di filtri digitali.],
) <tab:confronto_filtri>

== Verifica di Schedulabilità Real-Time

#exer("Analisi di Schedulabilità delle Deadline")[
  Si consideri la ISR definita nella @sec:codice_c eseguita su un processore con clock $f_"cpu" = 48 " MHz"$, sotto i seguenti vincoli:
  - #uline[Frequenza di campionamento]: $f_s = 50 " kHz"$.
  - #uline[Costo del filtraggio]: $140$ cicli CPU.
  - #uline[Overhead dell'interrupt]: $24$ cicli hardware (prologo ed epilogo).

  Calcolare il #uline[fattore di utilizzo della CPU] ($U$) e verificare se la deadline hard real-time è rispettata.
]

#sol[
  Il periodo disponibile tra due interrupt successivi del timer è:
  $ T_s = 1 / f_s = 1 / (50000 " Hz") = 20 mu"s" $
  Il numero totale di cicli per campione vale $C_"tot" = C_"calc" + C_"overhead" = 140 + 24 = 164 " cicli"$, corrispondenti a un tempo di esecuzione:
  $ T_"exe" = C_"tot" / f_"cpu" = 164 / (48 times 10^6 " s"^(-1)) approx 3.417 mu"s" $
  Il fattore di utilizzo della CPU risulta pertanto:
  $ U = T_"exe" / T_s = (3.417 mu"s") / (20 mu"s") approx 0.1708 arrow.r.double 17.08% $
  Poiché $U < 100%$ (e ben al di sotto del limite di Liu–Layland del $69%$), il sistema è *pienamente schedulabile*, lasciando oltre l'$82%$ della banda CPU libera per i task in background.
]
