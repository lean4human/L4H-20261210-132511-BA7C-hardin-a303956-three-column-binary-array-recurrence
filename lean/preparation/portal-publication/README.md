# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s OEIS A303956 Conjecture on Three-Column Binary Arrays

## Original statement

    Prove that the following equality holds for every integer $n>8$.
    
    $$
    \begin{aligned}
    a(n) &= a(n-1)+2a(n-2)+3a(n-3)+2a(n-4) \\
    &\quad -2a(n-5)-6a(n-6)-4a(n-7).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A303956 (2018). A303956, FORMULA, the sentence beginning “Empirical”. NAME defines the arrays, OFFSET starts at 1, and AUTHOR gives the attribution.

## Definitions and assumptions

    For a positive integer $n$, consider $n\times 3$ arrays with entries in $\{0,1\}$ and upper-left entry $0$. Two distinct cells are king-move neighbors when their row indices differ by at most $1$ and their column indices differ by at most $1$. For every cell, the number of its neighbors with a different entry must belong to $\{0,1,2,5\}$. Let $a(n)$ count these arrays by their entries at fixed row and column positions.

## Source attribution

Authors: R. H. Hardin

Location: A303956, FORMULA, the sentence beginning “Empirical”. NAME defines the arrays, OFFSET starts at 1, and AUTHOR gives the attribution.

R. H. Hardin’s OEIS entry presents the recurrence as empirical. The cited TrureTuring Lean theorem proves it for all heights in the stated range using the count of arrays defined by their local constraints.

Previous manuscript commit: `4ad7d9305504f09af16f317e2dac6578cbedb877`

## 中文题面

证明对每个整数 $n>8$，下列等式成立。

$$
\begin{aligned}
a(n) &= a(n-1)+2a(n-2)+3a(n-3)+2a(n-4) \\
&\quad -2a(n-5)-6a(n-6)-4a(n-7).
\end{aligned}
$$

## Mathematical value

Starting at height nine, the recurrence gives each count from the counts at the seven preceding heights.

## 中文价值说明

从高度九起，该递推式用前七个高度的同类数组计数给出每一项。
