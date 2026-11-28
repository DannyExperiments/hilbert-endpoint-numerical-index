# Numerical indices with a fixed complex Hilbert endpoint

[![Repository verification](https://github.com/DannyExperiments/hilbert-endpoint-numerical-index/actions/workflows/verify.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/hilbert-endpoint-numerical-index/actions/workflows/verify.yml) [![Exact example replay](https://github.com/DannyExperiments/hilbert-endpoint-numerical-index/actions/workflows/replay.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/hilbert-endpoint-numerical-index/actions/workflows/replay.yml) [![PDF build](https://github.com/DannyExperiments/hilbert-endpoint-numerical-index/actions/workflows/pdf.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/hilbert-endpoint-numerical-index/actions/workflows/pdf.yml) [![Version DOI](visualization/version-doi.svg)](https://doi.org/10.5281/zenodo.24628274)
[![Partial Lean verification](https://github.com/DannyExperiments/hilbert-endpoint-numerical-index/actions/workflows/lean.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/hilbert-endpoint-numerical-index/actions/workflows/lean.yml)

If one endpoint of a norm-one operator is a complex Hilbert space, can its numerical index lie strictly between 0 and ½? **Yes. Every value in [0, ½] occurs.** Fix any complex Hilbert space of dimension at least two. It can serve as either the domain or the codomain. The other space is obtained by changing its norm, and the operator can be chosen to be a linear isomorphism. [Original question, Problem 5 in Alicia Quero de la Rosa’s thesis](https://digibug.ugr.es/handle/10481/85066)

[**Read the full proof**](PROOF.md) · [Paper (PDF)](paper/manuscript.pdf) · [LaTeX source](paper/manuscript.tex) · [Bibliography](paper/references.bib)

## How changing the norm fills the interval

Choose two orthonormal directions. A unit vector is an admissible probe if at least one of its two coordinate moduli is at most a threshold $s$. Measure a vector by its largest absolute inner product against these probes. At $s=0$, a rank-one operator escapes every diagonal probe, so the index vanishes. At $s=1/\sqrt2$, every unit vector is a probe and the usual Hilbert-space index is ½. The proof bounds how much the index can change as the threshold moves, including in infinite dimension. Continuity then supplies every intermediate value.

![Rotating geometric illustration of the admissible Hilbert-space probes](visualization/probes.gif)

At $s=1/\sqrt5$ the proof traps the index between **2/17 and 2/5**, giving one concrete operator whose index is strictly intermediate. The width of this interval records the precision of the bounds. The illustration shows the coordinate geometry underlying the probes. [Download the offline explorer](https://raw.githubusercontent.com/DannyExperiments/hilbert-endpoint-numerical-index/v1.0.0/visualization/explorer.zip)

[Claims and evidence](CLAIMS_EVIDENCE_MATRIX.md) · [Mathematical audit](audits/MATHEMATICAL_AUDIT.md) · [Literature audit](audits/LITERATURE.md) · [Reproduce the checks](REPRODUCIBILITY.md) · [Citation](CITATION.cff)

Internally reviewed, not peer reviewed.

## Partial Lean verification

The cap projection has squared displacement at most twice the squared change in the probe parameter. The kernel also proves the uniform six-Lipschitz estimate for the numerical-radius-to-operator-norm quotient from the paper’s probe increment and denominator bounds. The operator probe formula, its Hilbert-space realization, the passage to the infimum, the endpoint values and the adjoint transfer are in the manuscript. [Formal statement and replay](formal/closing/README.md)
