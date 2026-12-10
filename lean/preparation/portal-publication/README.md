# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Clergyman’s Conjecture for positive-coefficient anti-recurrence sequences

## Original statement

    Let $k>1$ be an integer and let $a=(a_1,\ldots,a_k)$ have positive integer entries. Let $A=(A_n)_{n\ge 1}$ and $B=(B_n)_{n\ge 1}$ be the complementary pair determined by the linear form $f(x)=a\cdot x$. Thus $A$ and $B$ are strictly increasing sequences of positive integers, every positive integer occurs in exactly one of them, and for every $n\ge 1$,
    $$
    A_n=\sum_{j=1}^{k}a_j B_{k(n-1)+j}.
    $$
    
    Put $\tau=\sum_{j=1}^{k}a_j$ and $\kappa=k\tau+1$. For every such coefficient vector $a$, is the integer-valued sequence $(A_n-\kappa n)_{n\ge 1}$ $\tau$-automatic?

## Source or original work

    Robbert Fokkink and Gandhar Joshi, Anti-Recurrence Sequences, arXiv:2506.13337v1 (16 June 2025). Conjecture 4, printed and PDF p. 6. See §1, equation (3) on p. 3, Lemma 3 on p. 4, and the definition of a DFAO on p. 5.

## Definitions and assumptions

    The pair $A,B$ exists and is unique by Lemma 3 of the source. Here $\tau$-automatic means that a deterministic finite automaton with integer outputs reads the standard base-$\tau$ expansion of each positive integer $n$, most significant digit first, and outputs $A_n-\kappa n$. The Lean representation uses auxiliary values $A_0=B_0=0$.
