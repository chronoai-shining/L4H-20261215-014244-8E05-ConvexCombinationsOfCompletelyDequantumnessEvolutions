# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are completely dequantumness evolutions closed under convex combinations?

## Original statement

    Let $\mathcal E=((p_i,\rho_i))_{i=1}^n$ be any finite single-qubit ensemble. The weights satisfy $p_i\geq 0$ and $\sum_i p_i=1$, and the states $\rho_i$ are positive semidefinite complex matrices of trace one. Define its quantumness by
    
    $$
    Q(\mathcal E)=-\sum_{i,j=1}^n p_i p_j\,\operatorname{tr}\bigl([\rho_i,\rho_j]^2\bigr),
    \qquad [A,B]=AB-BA.
    $$
    
    At each time $t\geq 0$, an evolution $\Lambda=(\Lambda_t)_{t\geq 0}$ gives a complex-linear, completely positive, trace-preserving map from $M_2(\mathbb C)$ to itself. It acts on the ensemble by $\Lambda_t(\mathcal E)=((p_i,\Lambda_t(\rho_i)))_{i=1}^n$. The evolution is completely dequantumness if, for every finite ensemble and every $t\geq 0$, the derivative $\frac{d}{dt}Q(\Lambda_t(\mathcal E))$ exists and is nonpositive, with the right derivative at time zero.
    
    For every pair of completely dequantumness evolutions $\Lambda,\Phi$ and every fixed weight $\alpha\in[0,1]$, is the evolution given by the pointwise mixture $\Psi_t=\alpha\Lambda_t+(1-\alpha)\Phi_t$ also completely dequantumness?

## Source or original work

    Hongting Song and Nan Li, Quantumness and Dequantumness Power of Quantum Channels, Entropy, volume 24, issue 8, article 1146 (18 August 2022). DOI 10.3390/e24081146. Section Five, page ten of the journal PDF, the second numbered question in the paragraph on problems for further investigation and the following sentence specifying the mixture.

## Definitions and assumptions

    Complete positivity means that $\Lambda_t\otimes\operatorname{id}_{M_m(\mathbb C)}$ preserves positive semidefiniteness for every finite ancillary dimension $m\geq 1$. Terms of zero weight may be removed from the ensemble. For density matrices the commutator is anti-Hermitian, so the trace of its square is real. The derivative condition applies to the real-valued ensemble quantumness trajectory.
