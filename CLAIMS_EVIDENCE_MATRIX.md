# Claims and evidence

| Claim | Status | Evidence and dependency |
|---|---|---|
| Every index in [0, ½] occurs for any fixed complex Hilbert domain of dimension at least two | Analytic theorem, internally reviewed | The probe formula, uniform Lipschitz estimate and the two endpoint computations imply the claim by the intermediate value theorem. [Proof](PROOF.md) |
| The same interval occurs with the fixed Hilbert space as codomain, using norm-one isomorphisms | Analytic theorem, internally reviewed | Reflexivity identifies the full operator space in the reverse direction with the space of Banach adjoints. [Proof](PROOF.md) |
| A specific renorming at $s=1/\sqrt5$ has index between 2/17 and 2/5 | Analytic estimate, internally reviewed | A rank-one test gives the upper bound. Compressions and four relative phases give the lower bound. [Proof](PROOF.md) |
| The entire attainable set is contained in [0, ½] | Published prior result | Kadets, Martín, Merí, Pérez and Quero, Proposition 4.13. [Journal record](https://doi.org/10.4064/dm805-9-2019) |
| Finite identities and example constants replay exactly | Computational cross-check | [Standard-library verifier](verification/check.py). The article proves the theorem independently of the finite replay. |
| Earlier coverage of the fixed-endpoint question | Literature assessment | [Prior-art report](audits/LITERATURE.md). Priority is a separate historical question. |

**Partial formalization.** The cap projection has squared displacement at most twice the squared change in the probe parameter. The kernel also proves the uniform six-Lipschitz estimate for the numerical-radius-to-operator-norm quotient from the paper’s probe increment and denominator bounds. The operator probe formula, its Hilbert-space realization, the passage to the infimum, the endpoint values and the adjoint transfer are in the manuscript. [Lean source](formal/closing/Certificate.lean)
