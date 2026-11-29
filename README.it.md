# Opalith Typst — Template per Appunti Universitari

**English** ([README.md](README.md)) · **Italiano** (questo file)

[![Typst](https://img.shields.io/badge/Typst-0.13%2B-239DAD.svg)](https://typst.app/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

**Opalith Typst** è la versione nativa in [Typst](https://typst.app/) di [Opalith](https://github.com/slapomarda/opalith) (LaTeX), pensata per appunti universitari, dispense ed eserciziari in ambito STEM.

Unisce un'impaginazione accademica pulita — numeri di capitolo giganti nel colore accento, box chiari con etichetta flottante, indice colorato, listati di codice curati e compilazione istantanea — in un unico pacchetto Typst modulare e portabile.

---

## Anteprima

- **[Apri il PDF dimostrativo in Italiano (`examples/demo-it.pdf`)](examples/demo-it.pdf)** — sorgente in [`examples/demo-it.typ`](examples/demo-it.typ)
- **[Apri il PDF dimostrativo in Inglese (`examples/demo.pdf`)](examples/demo.pdf)** — sorgente in [`examples/demo.typ`](examples/demo.typ)

| Copertina | Indice |
| :---: | :---: |
| ![Copertina](docs/preview/it/cover.png) | ![Indice](docs/preview/it/toc.png) |

| Circuiti e Box Teorici | Algoritmi e Listati di Codice |
| :---: | :---: |
| ![Circuiti e Box](docs/preview/it/circuits.png) | ![Algoritmi e Codice](docs/preview/it/code.png) |

---

## Caratteristiche Principali

- **Box Tematici:** riquadri chiari con titolo flottante per teoremi, definizioni, lemmi, formule, note e avvisi.
- **Numerazione Unificata:** contatore condiviso per sezione per la teoria (`1.2.1`, `1.2.2`, …), contatore separato per gli esercizi.
- **Esercizi, Dimostrazioni e Algoritmi:** barre laterali `#ex`/`#exer`, `#dem`/`#sol` con simbolo QED configurabile e blocchi `#algo` in Typst puro.
- **Blocchi di Codice:** listati con numeri di riga, barra laterale colorata ed etichetta del linguaggio.
- **Moduli STEM Integrati:** schemi circuitali europei (`circuits`) e grafici cartesiani (`plots`) già pronti.
- **Segnaposto a Prova d'Errore:** `#figplaceholder(...)` per le figure da ritagliare dalle slide senza bloccare la compilazione a lezione.
- **Bilingue e Personalizzabile:** italiano/inglese (`lang: "it"` / `"en"`), preset di colore e `#set-accent(...)` a metà documento.
- **Setup Senza Copie:** installi una volta con `./install-local.sh` e importi `@local/opalith:1.0.0` in tutte le materie.

---

## Struttura della Repository

```text
.
├── typst.toml              # Manifest del pacchetto e template (@local/opalith:1.0.0)
├── lib.typ                 # Entrypoint principale (template, ambienti, macro, circuits, plots)
├── install-local.sh        # Collega la repo come pacchetto locale @local/opalith:<versione>
├── src/                    # Sorgenti modulari della libreria
│   ├── template.typ        # Show-rule principale, copertina, indice, header, codice
│   ├── environments.typ    # Box teorici, barre laterali, dimostrazioni, soluzioni, algoritmi
│   ├── macros.typ          # Macro matematiche e tipografiche unificate + booktable
│   ├── palette.typ         # Colori semantici e preset accento
│   ├── i18n.typ            # Localizzazione italiano / inglese
│   ├── state.typ           # Contatori condivisi e stato dinamico (accento/lingua)
│   ├── circuits.typ        # Componenti circuitali europei (@preview/zap + cetz)
│   └── plots.typ           # Helper grafici cartesiani (@preview/cetz)
├── template/
│   └── main.typ            # Starter minimo copiato da `typst init @local/opalith:1.0.0`
├── examples/
│   ├── demo.typ / demo.pdf       # Demo completo in inglese
│   └── demo-it.typ / demo-it.pdf # Demo completo in italiano
├── docs/
│   ├── MACROS.md           # Riferimento completo di opzioni, ambienti, macro, circuits e plots
│   └── preview/            # Immagini di anteprima
├── AI_PROMPT.md            # Prompt AI per trascrizione appunti (inglese)
├── AI_PROMPT.it.md         # Prompt AI per trascrizione appunti (italiano)
├── README.md / README.it.md
└── LICENSE                 # Licenza MIT
```

---

## Avvio Rapido

### Prerequisiti

Puoi usare **[Tinymist](https://myriad-dreamin.github.io/tinymist/)** (estensione VS Code / Neovim con live preview) oppure la **[Typst CLI](https://github.com/typst/typst)** (**0.13+**). Avere **New Computer Modern** installato garantisce il look classico di LaTeX; altrimenti Opalith usa automaticamente **Libertinus Serif** integrato in Typst.

### Opzione A — Pacchetto Locale + `typst init` *(consigliata per più materie)*

1. Clona la repository e collegala una sola volta come pacchetto locale:
   ```bash
   git clone https://github.com/slapomarda/opalith-typst.git
   cd opalith-typst
   ./install-local.sh
   ```
2. Crea una nuova cartella di corso ovunque sul PC (oppure importa direttamente `@local/opalith:1.0.0` nei tuoi file esistenti):
   ```bash
   typst init @local/opalith:1.0.0 mio-corso
   cd mio-corso
   typst watch main.typ
   ```
   *(Funziona nativamente anche in **Tinymist** con live preview e autocompletamento.)*

### Opzione B — Import diretto (progetto autosufficiente)

Copia la repository dentro il tuo progetto e importa `lib.typ`:

```typst
#import "opalith-typst/lib.typ": *

#show: opalith.with(
  title: "Elaborazione Numerica dei Segnali",
  subtitle: "Appunti del Corso",
  author: "Nome Cognome",
  professor: "Prof. Mario Rossi",
  institution: "Università degli Studi di Padova",
  degree: "Corso di Laurea in Ingegneria Informatica",
  academic-year: "2026/2027",
  lang: "it",
  accent: "C09000",
)

= Sistemi Discreti

== Sistemi Lineari Tempo-Invarianti

#dfn("Sistema LTI")[
  Un sistema $cal(H)$ si dice lineare tempo-invariante se soddisfa sia il principio di
  sovrapposizione sia la tempo-invarianza.
]

#thm("Risposta Impulsiva")[
  Ogni sistema LTI discreto è univocamente caratterizzato dalla sua risposta impulsiva $h[n]$:
  $ y[n] = x[n] * h[n] = sum_(k=-infinity)^(+infinity) x[k] h[n - k] $
]

#exer("Calcolo della Convoluzione")[
  Calcolare l'uscita per $x[n] = u[n]$ e $h[n] = 0.5^n u[n]$.
]

#sol[
  Applicando la somma di convoluzione discreta si ottiene...
]
```

---

## Opzioni del Template

Passa le opzioni a `#show: opalith.with(...)` (tutti i campi sono opzionali):

| Opzione | Valori | Default | Descrizione |
|---|---|---|---|
| `lang` | `"it"`, `"en"` (o `"italian"`, `"english"`) | `"en"` | Imposta sillabazione, etichette di copertina, indice e ambienti. |
| `accent` | `rgb(...)`, hex (`"C09000"`), o preset (`"gold"`, `"green"`, `"orange"`, `"navy"`, `"teal"`, `"crimson"`) | `"C09000"` | Colore accento principale (capitoli, badge indice, header, codice). |
| `blue-bold` | `true`, `false` | `true` | Evidenzia il `*grassetto*` in blu (`#0055A4`) per una lettura rapida. |
| `inline-display` | `true`, `false` | `false` | Forza stile display nelle formule inline (frazioni/sommatorie più grandi). |
| `qed` | `"hollow"`, `"square"`, `"smiley"` | `"hollow"` | Simbolo di fine dimostrazione (`□`, `■`, o faccina vettoriale). |
| `equation-numbering` | `none`, `"chapter"`, o pattern Typst | `none` | Numerazione equazioni (`"chapter"` numera come `(1.1)` per capitolo). |
| `show-cover` | `true`, `false` | `true` | Mostra o nasconde la copertina. |
| `show-toc` | `true`, `false` | `true` | Mostra o nasconde l'indice colorato. |
| `toc-depth` | intero (`1`–`4`) | `3` | Profondità massima dei titoli nell'indice. |
| `logo` | `none` o `image(...)` | `none` | Logo universitario opzionale in cima alla copertina. |

*Consiglio: puoi cambiare colore accento a metà documento con `#set-accent("2E7D32")` (o `#set-accent(accents.green)`).*

---

## Ambienti e Utility

Tutti gli ambienti accettano sia `#env("Titolo")[Corpo]` sia `#env[Corpo]` (senza titolo):

| Comando | Alias | Stile | Contatore |
|---|---|---|---|
| `#thm`, `#cor`, `#lem`, `#prp`, `#dfn` | `#mlenma` | Box chiaro con etichetta flottante | Condiviso per sezione |
| `#frm` | — | Box bianco, contenuto centrato | Condiviso per sezione |
| `#oss`, `#nt`, `#warn` | `#remark`, `#note` | Box bianco (bordo nero / rosso) | Condiviso per sezione |
| `#ex` | — | Barra laterale arancio | Condiviso per sezione |
| `#exer` | — | Barra laterale nera | Indipendente per sezione |
| `#dem`, `#sol` | `#proof` | Testo libero, titolo corsivo + QED | Non numerato |
| `#algo(...)` | — | Blocco pseudocodice numerato | Per capitolo |
| `#figplaceholder(...)` | — | Riquadro tratteggiato per figure mancanti | Non numerato |
| `#booktable(...)` | — | Tabella in stile booktabs | — |

**Riferimento completo:** consulta **[`docs/MACROS.md`](docs/MACROS.md)** per l'elenco di tutte le macro matematiche (`RR`, `FF`, `Lap`, `dv`, `pdv`, `sinc`, `rectop`, `#uline`, `#circled`, `#hyper`), i circuiti (`circuits`) e i grafici (`plots`). In VS Code / Neovim, **Tinymist** mostra anche autocompletamento e documentazione al passaggio del mouse.

---

## Appunti Assistiti da AI

È disponibile un prompt di sistema in italiano in **[`AI_PROMPT.it.md`](AI_PROMPT.it.md)** (versione inglese in [`AI_PROMPT.md`](AI_PROMPT.md)): istruisce LLM come Claude, ChatGPT o Gemini a trasformare slide, trascrizioni o appunti grezzi direttamente in codice Typst pronto per Opalith.

---

## Licenza

Distribuito sotto [Licenza MIT](LICENSE). Sei libero di usarlo, modificarlo e condividerlo per uso personale e accademico.
