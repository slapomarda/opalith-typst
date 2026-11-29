// Localization dictionary for Opalith (English & Italian)

#let normalize-lang(lang) = {
  let l = lower(str(lang))
  if l == "it" or l == "italian" or l == "italiano" {
    "it"
  } else {
    "en"
  }
}

#let strings = (
  en: (
    theorem: "Theorem",
    corollary: "Corollary",
    lemma: "Lemma",
    proposition: "Proposition",
    definition: "Definition",
    formula: "Formula",
    example: "Example",
    remark: "Remark",
    note: "Note",
    warning: "Warning",
    proof: "Proof",
    exercise: "Exercise",
    solution: "Solution",
    algorithm: "Algorithm",
    chapter: "Chapter",
    contents: "Contents",
    page: "Page",
    academic-year: "Academic Year",
    professor: "Lecturer",
    author: "Author",
    by: "by",
    notes-badge: "COMPREHENSIVE LECTURE NOTES",
    placeholder: "Figure to insert",
  ),
  it: (
    theorem: "Teorema",
    corollary: "Corollario",
    lemma: "Lemma",
    proposition: "Proposizione",
    definition: "Definizione",
    formula: "Formula",
    example: "Esempio",
    remark: "Osservazione",
    note: "Nota",
    warning: "Attenzione",
    proof: "Dimostrazione",
    exercise: "Esercizio",
    solution: "Soluzione",
    algorithm: "Algoritmo",
    chapter: "Capitolo",
    contents: "Indice",
    page: "Pagina",
    academic-year: "Anno Accademico",
    professor: "Docente",
    author: "Autore",
    by: "by",
    notes-badge: "APPUNTI DEL CORSO",
    placeholder: "Figura da inserire",
  ),
)

#let t(lang, key) = {
  let code = normalize-lang(lang)
  strings.at(code).at(key)
}
