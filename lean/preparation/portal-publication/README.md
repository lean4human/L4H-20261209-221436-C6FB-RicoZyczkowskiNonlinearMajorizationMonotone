# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rico–Życzkowski Conjecture 1 on nonlinear majorization of quantum measurements

## Original statement

    Let $P,Q\in\Delta_{n,d}$ be two quantum measurements with $n$ outcomes in dimension $d\ge 2$. Suppose there is a blockwise bistochastic matrix $B\in\mathcal B_{n,d}$ such that $Q=B\ast P$. For every permutation $\sigma$ of the outcomes of $Q$, does there exist a permutation $\pi$ of the outcomes of $P$ such that the following inequality holds for every integer $1\le k\le n$?
    
    $$
    \left\|\sum_{i=1}^{k}\left(P_{\pi(i)}-\frac{I_d}{n}\right)\right\|_2
    \ge
    \left\|\sum_{i=1}^{k}\left(Q_{\sigma(i)}-\frac{I_d}{n}\right)\right\|_2.
    $$

## Source or original work

    Albert Rico and Karol Życzkowski, “Discrete dynamics in the set of quantum measurements,” J. Phys. A: Math. Theor. 57 (2024), 435302. DOI 10.1088/1751-8121/ad7dc2. Referenced version arXiv:2308.05835v2. Appendix C.1, Conjecture 1, Eq. (C.1), printed and PDF p. 28. The objects are defined in Definition 1 and Eq. (5) (p. 4), Definition 3 and Eqs. (19)–(20) (p. 8), and Definition 5 and Eq. (36) (p. 12).

## Definitions and assumptions

    Take $n\ge 1$. In $\Delta_{n,d}$ each effect is a positive semidefinite complex $d\times d$ matrix and the effects sum to the identity $I_d$. A matrix in $\mathcal B_{n,d}$ has $n\times n$ blocks of size $d\times d$. Each block is positive semidefinite and each block row and column sums to $I_d$. The product $Q=B\ast P$ is defined componentwise by
    
    $$Q_i=\sum_{j=1}^n \sqrt{P_j}\,B_{ij}\,\sqrt{P_j}.$$
    
    Here $\sqrt{P_j}$ is the positive semidefinite square root and $\|A\|_2=\sqrt{\operatorname{tr}(A^\dagger A)}$ is the Hilbert–Schmidt norm.
