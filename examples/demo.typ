// examples/demo.typ — Full showcase of Opalith (Typst)
// Compile from repo root with:  typst compile --root . examples/demo.typ examples/demo.pdf

#import "../lib.typ": *
#import "../src/circuits.typ" as cz
#import "../src/plots.typ": *

#show: opalith.with(
  title: "Digital Transmission and Embedded Systems",
  subtitle: "From Theoretical Signal Foundations to Hardware Conditioning and Real-Time Control",
  author: "Simone Lapomarda",
  professor: "Prof. A. Rossi",
  institution: "University of Padua",
  department: "Department of Information Engineering",
  degree: "BSc in Computer Engineering",
  course-code: "Course ID: IN01123456 · 9 CFU",
  academic-year: "2026/2027",
  date: "November 2026",
  header-title: "Digital Transmission and Embedded Systems",
  lang: "en",
  accent: "0055A4",     // Royal Academic Navy Blue
  qed: "smiley",        // Classic smiley QED tombstone ("hollow" | "square" | "smiley")
  equation-numbering: "chapter",
)

// ==============================================================================
= Foundations of Signal Theory and Sampling
// ==============================================================================

== Bandlimited Signals and the Frequency Domain <sec:signals_frequencies>

In #uline[digital communication systems], the fundamental goal is to transmit binary information across a physical communication channel subject to finite bandwidth constraints, linear phase distortion, and additive thermal noise.

Consider a deterministic continuous-time signal $x(t) in cal(L)^2(RR)$. Its *Fourier transform* is conventionally defined as:
$ X(f) = FF{x(t)} = integral_(-infinity)^(+infinity) x(t) e^(-j 2 pi f t) dd t $ <eq:fourier_def>
with the corresponding inverse synthesis transform given by:
$ x(t) = invF{X(f)} = integral_(-infinity)^(+infinity) X(f) e^(j 2 pi f t) dd f $

#dfn("Bandlimited Signal")[
  A continuous-time signal $x(t)$ is said to be #uline[strictly bandlimited] in the Fourier sense if there exists a finite cut-off frequency $B > 0$, termed the *nominal bandwidth*, such that its spectral energy density vanishes identically outside $[-B, B]$:
  $ X(f) = 0, #quad forall |f| > B $
]

By Parseval's energy conservation theorem, the total energy $E_x$ of a finite-energy signal is preserved identically across domains:
$ E_x = integral_(-infinity)^(+infinity) |x(t)|^2 dd t = integral_(-infinity)^(+infinity) |X(f)|^2 dd f = integral_(-B)^(+B) |X(f)|^2 dd f $

In practical engineering systems, strict bandlimiting ensures that $x(t)$ is smooth and analytic over $RR$, precluding sudden jump discontinuities in the time domain and guaranteeing strong temporal correlation between adjacent samples.

== The Nyquist-Shannon Sampling Theorem <sec:nyquist_shannon>

Sampling represents the fundamental bridge between the continuous physical realm and discrete digital processing. In periodic uniform sampling, a continuous signal $x(t)$ is evaluated at fixed temporal intervals $T_s$:
$ x[n] defeq x(n T_s), #quad f_s defeq 1 / T_s $
where $f_s$ is the sampling rate in Hertz. If the conversion process is performed too slowly, high-frequency spectral components alias irreversibly into the baseband, permanently destroying signal fidelity. The central question answered by Harry Nyquist (1928) and formalized by Claude Shannon (1949) is: _what is the minimal sampling frequency required to capture continuous information without irreversible degradation?_

#pagebreak()

#thm("Sampling Theorem (Nyquist-Shannon)")[
  Let $x(t)$ be a continuous-time signal strictly bandlimited to $[-B, B]$. If the sampling frequency $f_s$ satisfies the non-overlapping condition:
  $ f_s >= 2B $ <eq:nyquist_rate>
  then the continuous signal $x(t)$ can be reconstructed *exactly and without distortion* for all $t in RR$ from its discrete samples $x(n T_s)$ via cardinal sinc interpolation:
  $ x(t) = sum_(n=-infinity)^(+infinity) x(n T_s) sinc((t - n T_s) / T_s) $
  where $sinc(u) defeq sin(pi u) / (pi u)$ for $u != 0$ and $sinc(0) = 1$.
]

#dem("Spectral Proof")[
  Ideal impulse sampling can be modeled as the multiplication of $x(t)$ by a periodic Dirac comb $p(t) = sum_(n=-infinity)^(+infinity) delta(t - n T_s)$:
  $ x_p (t) = x(t) dot sum_(n=-infinity)^(+infinity) delta(t - n T_s) = sum_(n=-infinity)^(+infinity) x(n T_s) delta(t - n T_s) $
  Applying the Fourier property that maps a time-domain product to a spectral convolution, and recalling that $FF{p(t)} = f_s sum_(k=-infinity)^(+infinity) delta(f - k f_s)$:
  $ X_p (f) = X(f) * P(f) = f_s sum_(k=-infinity)^(+infinity) X(f - k f_s) $
  The sampled spectrum $X_p (f)$ consists of an infinite summation of replicas centered at integer multiples $k f_s$. When $f_s - B >= B <==> f_s >= 2B$, adjacent spectral replicas do not overlap. The baseband replica ($k = 0$) can be isolated by applying an ideal low-pass brickwall filter:
  $ H_"rec" (f) = T_s rectop(f / (2B)) = cases(T_s & |f| <= B, 0 & |f| > B) $
  Multiplying $X(f) = X_p (f) dot H_"rec" (f)$ and transforming back to the time domain yields the classical Whittaker-Shannon cardinal series.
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
    // Baseband replica (k = 0)
    plot-polygon(
      ((-2, 0), (-1, 1), (1, 1), (2, 0)),
      fill: rgb("0055A4").lighten(80%),
      stroke: (paint: rgb("0055A4"), thickness: 1.4pt),
    )
    // Periodic replicas (k = ±1)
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
    // Ideal reconstruction low-pass filter
    line(
      (-3, 0), (-3, 1.3), (3, 1.3), (3, 0),
      stroke: (paint: coldef, thickness: 1.1pt, dash: "dashed"),
    )
    // Cleanly positioned amplitude tick and labels
    line((-0.12, 1), (0.12, 1), stroke: 0.65pt + luma(70))
    content((0, 1.0), box(fill: white.transparentize(15%), inset: 1.5pt, text(size: 7.5pt)[$f_s X_0$]), anchor: "south", padding: 2pt)
    content((3.15, 1.32), text(size: 8pt, fill: coldef)[$H_"rec" (f)$], anchor: "west")
    content((6, 1.12), text(size: 7.5pt, fill: teal)[$k = +1$], anchor: "south")
    content((-6, 1.12), text(size: 7.5pt, fill: teal)[$k = -1$], anchor: "south")
  }),
  caption: [Frequency-domain representation of periodic sampling without aliasing ($f_s > 2B$).],
) <fig:sampling_spectrum>

#pagebreak()

== Inter-Symbol Interference and Nyquist's Criterion <sec:isi_nyquist>

When modulated pulses propagate across a bandlimited channel, dispersive spreading causes adjacent pulse tails to overlap, generating #uline[Inter-Symbol Interference] (ISI).

#frm("Nyquist Criterion for Zero ISI")[
  To ensure that a pulse-shaping filter $g(t)$ causes no interference at optimum symbol decision instants $t = m T$, its frequency response $G(f)$ must satisfy:
  $ sum_(k=-infinity)^(+infinity) G(f - k / T) = T, #quad forall |f| <= 1 / (2T) $ <eq:nyquist_isi>
]

#oss("Spectral Efficiency vs. Jitter Sensitivity")[
  The theoretical minimum-bandwidth pulse satisfying @eq:nyquist_isi is the cardinal $sinc$ pulse, achieving $B_min = 1 / (2T) = R_s / 2 " Hz"$. However, because $sinc$ pulses decay as slowly as $1 / t$, small timing offsets or clock jitter induce divergent cumulative ISI series.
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
      fill: rgb("0055A4").lighten(86%),
    )
    plot-fn(
      t => if calc.abs(t) < 1e-4 { 1.0 } else { calc.sin(calc.pi * t) / (calc.pi * t) },
      -4.2, 4.2,
      samples: 180,
      stroke: (paint: rgb("0055A4"), thickness: 1.5pt),
    )
    for k in (-3, -2, -1, 1, 2, 3) {
      circle((k, 0), radius: 0.065, fill: coldef, stroke: none)
    }
    circle((0, 1), radius: 0.065, fill: coldef, stroke: none)
    content((-0.18, 1.06), text(size: 8.5pt)[$1$], anchor: "south-east")
  }),
  caption: [Ideal Nyquist pulse $g(t) = sinc(t / T)$ with zero-crossings at every non-zero symbol instant $t = m T$.],
) <fig:nyquist_sinc>

#ex("Raised Cosine Spectrum")[
  To ensure rapid temporal decay without infinite tails, communication systems employ the *raised cosine* filter with roll-off factor $alpha in [0, 1]$. The total transmission bandwidth is:
  $ B = (1 + alpha) / (2T) = R_s / 2 (1 + alpha) $
  For a link operating at $R_s = 100 " kbaud"$ with roll-off $alpha = 0.25$, the required channel bandwidth is $B = 100 / 2 (1.25) = 62.5 " kHz"$.
]

// ==============================================================================
= Analog Conditioning and Electronic Front-End
// ==============================================================================

== Active Anti-Aliasing Filter Design <sec:active_filter>

Before an analog signal can be safely converted by an ADC, an analog #uline[anti-aliasing filter] must attenuate spectral noise and high-frequency interferers above the Nyquist frequency $f_s / 2$.

#figure(
  cz.circuit({
    import cz: *
    opamp("oa", (3.8, 0))
    // Cleanly route non-inverting terminal outside the triangle before grounding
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
  caption: [First-order inverting active low-pass filter stage for ADC interface (drawn with Opalith `circuits`).],
) <fig:active_lowpass>

Nodal analysis at the inverting virtual ground yields the Laplace transfer function:
$ W(s) = (V_"out" (s)) / (V_"in" (s)) = -(Z_2(s)) / (Z_1(s)) = -(R_2 parallel 1 / (s C_1)) / R_1 = -R_2 / R_1 dot 1 / (1 + s R_2 C_1) $

#prp("Cut-Off Frequency and Passband Gain")[
  Defining $A_0 defeq -R_2 / R_1$ (DC passband gain) and $omega_H defeq 1 / (R_2 C_1)$, the frequency response magnitude is:
  $ |W(j omega)| = (|A_0|) / sqrt(1 + (omega / omega_H)^2) $
  At the cut-off angular frequency $omega = omega_H$, the gain drops by $sqrt(2)$, corresponding to the conventional $-3 " dB"$ attenuation threshold.
]

#warn("Saturation and Supply Rails")[
  Real operational amplifiers cannot swing beyond their power supply voltages:
  $ V_(E E) + V_"sat" <= v_"out" (t) <= V_(C C) - V_"sat" $
  Driving the amplifier beyond these limits induces severe #uline[harmonic clipping], producing spurious high-frequency harmonics that fold back into the baseband spectrum as in-band aliasing.
]

#nt("Single-Supply DC Biasing")[
  In modern unipolar embedded systems ($0$–$3.3 " V"$ microcontrollers), the non-inverting terminal must be biased at $V_"ref" = V_(D D) / 2 = 1.65 " V"$ via a decoupled resistive voltage divider to center the dynamic range.
]

#pagebreak()

== Placeholder for High-Frequency Front-End Schematic

Lecture slides and hardware datasheets often contain complex multi-stage diagrams that must be cropped and integrated during revision. Use `#figplaceholder(...)` so compilation never stalls during lectures:

#figplaceholder("Slide 22 (Prof. Rossi): Superheterodyne receiver front-end block diagram with I/Q demodulation mixer and Programmable Gain Amplifier (PGA)")

== Practical Component Sizing Exercise

#exer("Anti-Aliasing Filter Component Sizing")[
  Design the active first-order low-pass filter shown in @fig:active_lowpass to interface a seismic sensor to an ADC running at $f_s = 20 " kHz"$. The design specifications are:
  + Half-power bandwidth ($-3 " dB"$ cut-off) at $f_H = 4 " kHz"$.
  + In-band passband voltage gain magnitude $|A_0| = 5$ ($14 " dB"$).
  + Input resistance $R_1 >= 10 " k"Omega$ to prevent loading effects on the transducer.

  Select standard commercial values (E12 series) for $R_1$, $R_2$, and $C_1$.
]

#sol[
  + *Selection of $R_1$ and $R_2$*: Setting the input resistance to $R_1 = 10 " k"Omega$ to satisfy the source loading constraint, the feedback resistance required for $|A_0| = R_2 / R_1 = 5$ is:
    $ R_2 = 5 dot 10 " k"Omega = 50 " k"Omega #quad arrow.r.long^"E12" #quad R_2 = 47 " k"Omega $
    giving an effective passband gain $|A_(0,"eff")| = 4.7$ (less than $6%$ design deviation).
  + *Capacitance Calculation for $C_1$*: From the cut-off frequency relationship $omega_H = 2 pi f_H = 1 / (R_2 C_1)$:
    $ C_1 = 1 / (2 pi f_H R_2) = 1 / (2 pi dot 4000 dot 47 times 10^3) approx 846 " pF" #quad arrow.r.long^"E12" #quad C_1 = 820 " pF" $
]

// ==============================================================================
= Digital Processing and Embedded Real-Time Implementation
// ==============================================================================

== Circular Buffer Acquisition Algorithm <sec:circular_buffer>

In real-time microcontroller architectures (e.g., ARM Cortex-M or RISC-V), ADC conversions are triggered by periodic hardware timers and transferred into memory via DMA or fast interrupts. To decouple acquisition rates from computation deadlines without introducing #link(<sec:nyquist_shannon>)[aliasing or data races], a #uline[lock-free circular ring buffer] is utilized.

#algo(
  "Real-time causal FIR filtering on a circular ring buffer",
  input: [New ADC sample `x_new`, write index pointer `w_idx`],
  output: [Updated buffer `B[0...N-1]`, computed filter output `y`],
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

== Embedded C Implementation <sec:c_code>

The listing below illustrates the production C Interrupt Service Routine (ISR) executing on a 32-bit embedded target, using inline identifiers such as `ADC1->DR` and `DAC1->DHR12R1`:

```c
#include <stdint.h>
#define BUFFER_SIZE   64
#define TAPS_COUNT    8

static volatile uint16_t adc_buffer[BUFFER_SIZE];
static volatile uint8_t  head_idx = 0;

// Symmetric FIR coefficients (fixed-point Q15 representation)
static const int16_t fir_coeffs[TAPS_COUNT] = {
    1024, 3450, 7812, 11420, 11420, 7812, 3450, 1024
};

void ADC_Timer_IRQHandler(void) {
    // 1. Hardware sample acquisition & circular buffer insert
    adc_buffer[head_idx] = ADC1->DR;
    head_idx = (head_idx + 1) & (BUFFER_SIZE - 1);

    // 2. Compute discrete convolution sum
    int32_t accumulator = 0;
    for (int k = 0; k < TAPS_COUNT; ++k) {
        uint8_t sample_idx = (head_idx - 1 - k) & (BUFFER_SIZE - 1);
        accumulator += (int32_t)fir_coeffs[k] * adc_buffer[sample_idx];
    }

    // 3. Output scaling to unipolar DAC range
    int16_t filtered = (int16_t)(accumulator >> 15);
    DAC1->DHR12R1 = (uint16_t)(filtered + 2048);
}
```

== Comparative Filter Performance Benchmark <sec:benchmark_table>

@tab:filter_comparison summarizes the computational trade-offs measured on an ARM Cortex-M4 microcontroller running at $168 " MHz"$ across digital filter topologies.

#figure(
  booktable(
    columns: (auto, auto, auto, auto, auto),
    align: (left, center, center, center, center),
    header: ([Filter Architecture], [Order], [CPU Cycles/Sample], [Latency [$mu$s]], [Stability]),
    [Simple Moving Average (SMA)], [8], [18], [0.11], [Unconditional],
    [Raised Cosine FIR], [16], [42], [0.25], [Unconditional],
    [Raised Cosine FIR], [32], [85], [0.51], [Unconditional],
    [Butterworth IIR (Biquad)], [4 (2 biquads)], [24], [0.14], [Conditional],
    [Chebyshev Type I IIR], [4 (2 biquads)], [26], [0.15], [Conditional],
  ),
  caption: [Complexity and execution latency across digital filter topologies.],
) <tab:filter_comparison>

== Real-Time Schedulability Verification Exercise

#exer("Real-Time Deadline Schedulability Analysis")[
  Consider the embedded ISR routine from @sec:c_code executing on a processor clocked at $f_"cpu" = 48 " MHz"$. Given the following system constraints:
  - #uline[Sampling frequency]: $f_s = 50 " kHz"$.
  - #uline[Filtering cost]: $140$ core CPU execution cycles.
  - #uline[Interrupt overhead]: $24$ cycles for hardware prologue and epilogue.

  Compute the #uline[CPU utilization factor] ($U$) and determine whether the hard real-time deadline is strictly met.
]

#sol[
  The total period available between successive timer interrupts is:
  $ T_s = 1 / f_s = 1 / (50000 " Hz") = 20 mu"s" $
  The total cycle count consumed per sample is $C_"tot" = C_"calc" + C_"overhead" = 140 + 24 = 164 " cycles"$, yielding an execution time of:
  $ T_"exe" = C_"tot" / f_"cpu" = 164 / (48 times 10^6 " s"^(-1)) approx 3.417 mu"s" $
  The CPU utilization factor is therefore:
  $ U = T_"exe" / T_s = (3.417 mu"s") / (20 mu"s") approx 0.1708 arrow.r.double 17.08% $
  Because $U < 100%$ (and well below the Liu–Layland bound of $69%$), the system is *fully schedulable*, leaving more than $82%$ of CPU bandwidth available for background application tasks.
]
