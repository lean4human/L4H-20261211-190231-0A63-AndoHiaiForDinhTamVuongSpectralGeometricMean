# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Ando–Hiai implication for the Dinh–Tam–Vuong weighted spectral geometric mean

## Original statement

    Let $H$ be any complex Hilbert space and let $A,B$ be bounded strictly positive operators on $H$. For $0<k<1$, write $\#_k$ for the weighted geometric mean, defined for bounded operators $X>0$ and $Y\ge 0$ on $H$. The Dinh–Tam–Vuong weighted spectral geometric mean is $F_{k,1/2}$.
    
    $$
    \begin{aligned}
    X\mathbin{\#_k}Y
    &= X^{1/2}\bigl(X^{-1/2}YX^{-1/2}\bigr)^k X^{1/2},\\
    S_k(A,B)&=\bigl(A^{-1}\mathbin{\#_k}B\bigr)^{1/2},\\
    F_{k,1/2}(A,B)&=S_k(A,B)\,A^{2(1-k)}\,S_k(A,B).
    \end{aligned}
    $$
    
    Does the following implication hold for every such $H,A,B$, every $0<k\le \tfrac12$ and every $2k<q<1$?
    
    $$
    F_{k,1/2}(A,B)\le I
    \quad\Longrightarrow\quad
    F_{k,1/2}(A^q,B^q)\le I.
    $$

## Source or original work

    Yuki Seo, Shuhei Wada, and Takeaki Yamazaki, On the Ando–Hiai Property for Spectral Geometric Means. Section Three, page ten, the unnumbered paragraph immediately after Theorem Three dot Twelve, referring to Equation Three dot Four.

## Definitions and assumptions

    Strict positivity means positivity and bounded invertibility. All real powers are defined by spectral functional calculus. The inequalities use the Löwner order, and $I$ is the identity operator on $H$.
