// Assignment template: design lives here, writing lives in main.typ
#import "@preview/pergamon:0.7.1": *

// ---------- Theme ----------
#let serif = "Libertinus Serif"
#let sans = ("New Computer Modern Sans", "Libertinus Serif") // second is the fallback
#let link-color = blue.darken(20%)
#let highlight-color = green.darken(20%)

// ---------- Citations and references ----------
#let fcite = format-citation-authoryear()
#let fref = format-reference(
  name-format: "{given} {family}",
  format-quotes: it => it,
  print-date-after-authors: true,
  reference-label: fcite.reference-label,
  suppress-fields: (
    "*": ("month", "day"),
    "inproceedings": ("editor", "publisher", "pages", "location"),
  ),
  bibstring: ("in": "In"),
  bibstring-style: "long",
)

// ---------- Title page ----------
#let title-page(logo, title, authors, details, institution, department, date) = page(
  numbering: none,
  header: none,
  {
    set align(center)
    set par(justify: false)

    if logo != none {
      logo
      v(1em)
    }
    if institution != none {
      text(size: 15pt, institution)
      linebreak()
    }
    if department != none { department }

    v(1fr)
    v(0.8em)
    text(size: 26pt, tracking: 1pt, smallcaps(title))
    v(0.8em)
    v(1.5em)
    for author in authors {
      text(size: 16pt, weight: "bold", author)
      linebreak()
    }
    v(1fr)

    let rows = details.filter(row => row.at(1) != none)
    if rows.len() > 0 {
      grid(
        columns: 2,
        align: (right, left),
        column-gutter: 1em,
        row-gutter: 0.9em,
        ..rows.map(((label, value)) => (strong(label), value)).flatten(),
      )
    }

    v(1fr)
    if date != none [
      Submission date: #date.display("[day padding:none] [month repr:long] [year]")
    ]
  },
)

// ---------- Main template ----------
#let assignment(
  title: [Untitled],
  authors: (),
  logo: none,
  course: none,
  course-code: none,
  instructor: none,
  student-id: none,
  department: none,
  institution: none,
  date: datetime.today(),
  abstract: none,
  show-outline: true,
  bib: none,
  highlight-by: (),
  accent: silver,
  body,
) = {
  // Accept a single name as well as a list
  let authors = if type(authors) == str { (authors,) } else { authors }
  let highlighted = if type(highlight-by) == str { (highlight-by,) } else { highlight-by }

  set document(title: title, author: authors, date: date)
  set text(font: serif, size: 12pt, lang: "en", region: "GB")
  set page(paper: "a4", margin: (x: 2.5cm, y: 3cm))
  set par(justify: true, leading: 0.7em, spacing: 1.4em)

  // Headings
  set heading(numbering: "1.1")
  show heading: set text(font: sans, weight: 500)
  show heading.where(level: 1): set text(size: 15pt)
  show heading.where(level: 1): it => block(
    above: 2em,
    below: 1em,
    sticky: true,
    {
      if it.numbering != none {
        place(dx: -3mm - 1em, dy: -3.5pt, box(
          fill: accent,
          width: 1em,
          height: 1em,
          align(center + horizon, counter(heading).display("1")),
        ))
      }
      it.body
    },
  )
  show heading.where(level: 2): set text(size: 14pt)
  show heading.where(level: 2): set block(above: 1.8em, below: 1em)
  show heading.where(level: 3): set block(above: 1.5em, below: 0.9em)
  show heading.where(level: 4): it => block(
    sticky: true,
    text(size: 12pt, weight: "bold")[#it.body.],
  )

  // Equations, figures, tables
  set math.equation(numbering: "(1)")
  set figure(placement: auto)
  show figure.where(kind: table): set figure.caption(position: top)
  set table(
    align: left,
    inset: (x: 0.8em, y: 0.5em),
    stroke: (_, y) => if y == 0 { (bottom: 0.6pt) },
  )
  show table.cell.where(y: 0): set text(weight: "bold")

  // Links and citations
  show link: set text(link-color)
  show ref: set text(link-color)
  show link: it => if-citation(it, value => {
    let names = family-names(value.reference.fields.labelname)
    set text(highlight-color) if highlighted.any(name => name in names)
    it
  })

  title-page(
    logo,
    title,
    authors,
    (
      ([Course], course),
      ([Course code], course-code),
      ([Instructor], instructor),
      ([Student ID], student-id),
    ),
    institution,
    department,
    date,
  )

  // Everything after the title page
  set page(
    
    header: {
    set text(size: 8pt, fill: luma(90))
    course-code},
    
    numbering: "1",
    footer: context align(right, box(
    fill: silver, inset: (x: 8pt, y: 5pt), radius: 10pt,
    text(fill: black, weight: "bold", counter(page).display()),
    
  )),
  )
  counter(page).update(1)

  refsection(format-citation: fcite.format-citation, {
    if bib != none { add-bib-resource(bib) }

    if abstract != none {
      heading(numbering: none, outlined: false)[Abstract]
      abstract
    }
    if show-outline {
      v(1em)
      outline(depth: 2, indent: auto)
    }
    if abstract != none or show-outline { pagebreak(weak: true) }

    body

    if bib != none {
      print-bibliography(
        format-reference: fref,
        sorting: "nyt",
        label-generator: fcite.label-generator,
      )
    }
  })
}
