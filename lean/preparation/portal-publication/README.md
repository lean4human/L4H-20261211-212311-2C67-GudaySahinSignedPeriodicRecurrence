# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Güday–Sahin Conjecture 1 on the signed formula for linear recurrences with periodic coefficients

## Original statement

    Can one choose signs $\varepsilon_{\boldsymbol d}\in\{-1,1\}$ independently for the lag tuples $\boldsymbol d=(d_1,\ldots,d_r)$, and use a single choice for all sequence indices, so that the following recurrence holds?
    $$
    q_n=\sum_{j=1}^{m} A_{jr}\,q_{n-jr}\qquad(n\ge mr).
    $$
    For each $d\in\{0,r,2r,\ldots,mr\}$, the coefficient is the prescribed signed sum
    $$
    A_d=\sum_{\boldsymbol d}\varepsilon_{\boldsymbol d}\prod_{i=0}^{r-1}a_{i,d_{i+1}},
    $$
    where the sum ranges over integer tuples with $0\le d_k\le m$ for every $1\le k\le r$, $\sum_{k=1}^{r}d_k=d$, and
    $$
    d_{i+1}\not\equiv d_1+i\pmod r\qquad(1\le i<r).
    $$

## Source or original work

    Emre Güday and Murat Sahin, Linear Recurrence Relations Satisfied by the General Conditional Sequences, INTEGERS, volume 26, article A5 (2026). Page sixteen, Conjecture One, on the signed coefficient formula for general conditional sequences.

## Definitions and assumptions

    Let $r,m$ be integers with $0<r<m$. Take arbitrary real coefficients $a_{i,j}$ for $0\le i<r$ and $1\le j\le m$, and set $a_{i,0}=1$ for every row $i$. Take arbitrary real initial values $q_0,\ldots,q_{m-1}$ and define the real sequence $(q_n)_{n\ge0}$ by
    $$
    q_n=\sum_{j=1}^{m} a_{n\bmod r,j}\,q_{n-j}\qquad(n\ge m).
    $$
