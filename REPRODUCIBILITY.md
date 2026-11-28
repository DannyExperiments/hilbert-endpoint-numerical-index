# Reproducibility

The proof is analytic. Read the argument and check its inequalities for arbitrary bounded operators before consulting the examples. [Full proof](PROOF.md)

From a fresh release checkout with Python 3 run:

```sh
python3 scripts/verify_repository.py
python3 scripts/check_presentation.py
python3 verification/check.py
```

The first check compares the working tree to the file inventory and SHA-256 ledger, then scans text for private markers. The second checks the manuscript build receipt, bibliography, local documentation links and archived interactive illustration. The third tests the finite identities and constants implemented in the example replay. Infinite-dimensional statements and the intermediate value argument are established in the proof.

To rebuild the PDF with an installed TeX distribution and BibTeX, run the following from the repository root:

```sh
cd paper
latexmk -g -pdf -interaction=nonstopmode -halt-on-error -file-line-error manuscript.tex
```

The PDF workflow rebuilds from source on a clean checkout using pinned GitHub actions. [Paper](paper/manuscript.pdf) · [Build workflow](.github/workflows/pdf.yml) · [Complete inventory](MANIFEST.md)

Run `python3 formal/closing/verify.py` with the versions pinned in `formal/closing/` to replay the partial Lean proof. [Declarations and scope](formal/closing/README.md)
