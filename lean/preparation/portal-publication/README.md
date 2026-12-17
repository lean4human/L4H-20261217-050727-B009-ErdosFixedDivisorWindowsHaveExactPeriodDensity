# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact period-density criterion for uniform window counts at a fixed divisor scale in Erdős Problem 450

## Original statement

    For every fixed integer $n\ge 2$ and every real $\varepsilon>0$, prove that $\varepsilon>\rho_n$ is equivalent to the existence of a nonnegative integer threshold $Y$ such that
    $$
    A_n(x,y)\le \varepsilon y
    $$
    for every natural length $y\ge Y$ and every natural starting point $x$.

## Source or original work

    Colin Snyder, A Linear-Scale Solution to Erdős Problem 450, Star Fleet Math, 2026. The fixed-scale dichotomy appears in the section Where the earlier routes stalled.

## Definitions and assumptions

    Let $\mathbb{N}=\{0,1,2,\ldots\}$. For $n\in\mathbb{N}$ with $n\ge 2$, let
    $$
    P_n=\operatorname{lcm}(n+1,\ldots,2n-1).
    $$
    Let $C_n$ be the number of residues $r\in\mathbb{N}$ with $0\le r<P_n$ for which some $d\in\mathbb{N}$ satisfies $n<d<2n$ and $d\mid r$. Define $\rho_n=C_n/P_n$ in $\mathbb{R}$.
    
    For $x,y\in\mathbb{N}$, let $A_n(x,y)$ count the integers $m$ in the open interval $(x,x+y)$ with at least one integer divisor in the open interval $(n,2n)$. Count each qualifying integer once.
