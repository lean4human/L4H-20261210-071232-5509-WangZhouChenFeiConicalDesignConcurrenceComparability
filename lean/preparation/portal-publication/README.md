# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wang–Zhou–Chen–Fei conjecture on comparability of conical 2-design concurrence bounds

## Original statement

    Let $d\ge 2$ be an integer and let $E=(E_i)_{i=1}^m$ and $G=(G_j)_{j=1}^n$ be finite conical 2-designs on $\mathbb C^d$. Thus each $H\in\{E,G\}$ consists of positive semidefinite operators satisfying
    $$
    \sum_i H_i\otimes H_i=\alpha_H I+\beta_H F,\qquad \alpha_H\ge\beta_H>0,
    $$
    where $I$ is the identity on $\mathbb C^d\otimes\mathbb C^d$ and $F(u\otimes v)=v\otimes u$ is the swap. For a density operator $\rho$ on $\mathbb C^d\otimes\mathbb C^d$, define
    $$
    (P_H(\rho))_{ij}=\operatorname{tr}\bigl(\rho(H_i\otimes H_j)\bigr),\qquad
    B_H(\rho)=\sqrt{\frac{2}{d(d-1)}}\,\frac{\lVert P_H(\rho)\rVert_1-\alpha_H-\beta_H}{\beta_H}.
    $$
    Are these two bounds comparable? More precisely, for every such pair $E,G$, must either $B_E(\rho)\ge B_G(\rho)$ hold for every density operator $\rho$, or $B_G(\rho)\ge B_E(\rho)$ hold for every density operator $\rho$?

## Source or original work

    Hao-Fan Wang, Wen Zhou, Lin Chen and Shao-Ming Fei, Estimating the concurrence for quantum states via symmetric measurements, arXiv:2606.31010v2, 2 July 2026. Section IV, p. 8, unnumbered Conjecture after Theorem 2.

## Definitions and assumptions

    A density operator is positive semidefinite and has trace one. Here $\lVert A\rVert_1=\operatorname{tr}\sqrt{A^\dagger A}$ is the trace norm. In $P_H(\rho)$ the same design $H$ is used on both tensor factors. The two designs being compared may have different numbers of operators. Use the untruncated value of $B_H(\rho)$.
