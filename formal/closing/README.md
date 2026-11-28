# Distance and Lipschitz bounds for Hilbert probes

The cap projection has squared displacement at most twice the squared change in the probe parameter. The kernel also proves the uniform six-Lipschitz estimate for the numerical-radius-to-operator-norm quotient from the paper’s probe increment and denominator bounds.

The operator probe formula, its Hilbert-space realization, the passage to the infimum, the endpoint values and the adjoint transfer are in the manuscript.

[Lean proof](Certificate.lean) · [Paper](../../paper/manuscript.pdf)

Run `python3 formal/closing/verify.py` from the repository root with the pinned Lean toolchain and mathlib dependencies available. The workflow sets up those versions, compiles the proof, and checks the names and axioms of the public declarations printed by the file.
