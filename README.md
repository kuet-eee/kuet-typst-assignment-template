# KUET Typst Assignment Template

A simple Typst template for KUET assignments.

## Previews

<p align="center">
  <img src="assets/previews/kuet-typst-template-page-1.svg" alt="Cover page" width="24%">
  <img src="assets/previews/kuet-typst-template-page-2.svg" alt="Abstract and contents" width="24%">
  <img src="assets/previews/kuet-typst-template-page-3.svg" alt="Assignment content" width="24%">
  <img src="assets/previews/kuet-typst-template-page-4.svg" alt="Conclusion and references" width="24%">
</p>

## Get your PDF

1. Download or clone this repository.
2. Edit `main.typ` with your details and assignment content. Add sources to `refs.bib`.
3. Push your changes to GitHub. The **Compile Typst assignment** workflow will run automatically.
4. Open **Actions**, select the latest successful run, and download the `kuet-typst-assignment-pdf` artifact. It is available for 14 days.

You need access to this repository to use its GitHub Actions workflow. The repository owner can grant access.

## Compile locally (optional)

Install [Typst](https://typst.app/open-source/), open a terminal in the project folder, and run:

```sh
typst compile main.typ assignment.pdf
```

Edit `main.typ` for your assignment. `template.typ` controls the layout and styling.
