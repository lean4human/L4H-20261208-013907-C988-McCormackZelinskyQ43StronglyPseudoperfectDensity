# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do strongly pseudoperfect integers have positive natural density?

## Original statement

    For a positive integer $n$, write $D(n)$ for its positive divisors. Following McCormack and Zelinsky, call $n$ strongly pseudoperfect if both conditions hold.
    
    1. There is a subset $T$ of the positive proper divisors of $n$ with $\sum_{d\in T}d=n$.
    2. There is a subset $S\subseteq D(n)$ with $\sum_{d\in S}d=2n$ such that for every $d\in D(n)$, $d\in S$ if and only if $n/d\in S$. Membership of $1$ and $n$ in $S$ is optional.
    
    Let $SP$ consist of all such positive integers, and set $SP(X)=\#\{n\in SP:1\le n\le X\}$. Does there exist a real $\delta>0$ such that $\lim_{X\to\infty, X\in\mathbb N}SP(X)/X=\delta$?

## Source or original work

    Tim McCormack and Joshua Zelinsky, Weighted Versions of the Arithmetic-Mean-Geometric Mean Inequality and Zaremba’s Function, arXiv:2312.11661v4 (14 September 2026), §4, p. 18, Question 43.

## Definitions and assumptions

    The count includes every positive integer meeting the two defining conditions. The cutoff X tends to infinity through the natural numbers.
