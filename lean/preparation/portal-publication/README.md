# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fannes–de Melo–Roga–Życzkowski Conjecture 1 on the three-state root-fidelity Holevo bound

## Original statement

    For every three-state ensemble $\mathcal E_3=\{(p_i,\rho_i)\}_{i=1}^3$, form the weighted root-fidelity matrix
    
    $$[C_{\sqrt F}(\mathcal E_3)]_{ij}=\sqrt{p_i p_j}\,\lVert\sqrt{\rho_i}\sqrt{\rho_j}\rVert_1,$$
    
    where $\lVert A\rVert_1=\operatorname{Tr}\sqrt{A^\dagger A}$ is the trace norm. The von Neumann entropy is $S(X)=-\operatorname{Tr}(X\log X)$, with the natural logarithm and $0\log 0=0$. Prove that
    
    $$\chi(\mathcal E_3)=S\!\left(\sum_{i=1}^3 p_i\rho_i\right)-\sum_{i=1}^3 p_i S(\rho_i)\le S(C_{\sqrt F}(\mathcal E_3)).$$

## Source or original work

    Mark Fannes, Fernando de Melo, Wojciech Roga and Karol Życzkowski, Matrices of fidelities for ensembles of quantum states and the Holevo quantity, arXiv:1104.2271v1 (12 April 2011). §3, Conjecture 1, printed and PDF p. 10. Eq. (16) defines the matrix and Eq. (17) states the bound. See Eq. (2), p. 3, for the entropy and Holevo quantity, and Eq. (8), p. 4, for fidelity.

## Definitions and assumptions

    The three $\rho_i$ are positive semidefinite complex matrices of trace one on a common space $\mathbb C^d$ of arbitrary finite dimension $d\ge 1$. The real weights satisfy $p_i\ge 0$ and $\sum_{i=1}^3p_i=1$. Singular states and zero weights are allowed.
