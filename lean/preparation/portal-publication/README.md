# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Muney’s interval-complete proportion question for Gilbreath sequences

## Original statement

    Let $p_n=\#\{S\in\mathcal G_n:h(S)=0\}/\#\mathcal G_n$, the proportion of interval-complete sequences when $S$ is sampled uniformly from $\mathcal G_n$. Does $(p_n)_{n\ge 2}$ converge in $\mathbb R$ as $n\to\infty$?

## Source or original work

    Leila Muney, Holes in Valid-Extension Sets of Finite Gilbreath Sequences, arXiv:2606.23721v2, 16 July 2026. §16, Open questions, item (2), first question, “Does $p_n$ tend to a limit?”, printed p. 29 (PDF p. 29).

## Definitions and assumptions

    For an integer sequence $S=(s_1,\ldots,s_n)$, set $s_a^{(0)}=s_a$ and $s_a^{(b)}=\lvert s_{a+1}^{(b-1)}-s_a^{(b-1)}\rvert$ for $1\le b\le n-1$ and $1\le a\le n-b$. The sequence is Gilbreath if $s_1^{(b)}=1$ for every $1\le b\le n-1$. For $n\ge 2$, let $\mathcal G_n$ be the finite nonempty set of strictly increasing Gilbreath integer sequences of length $n$ with $(s_1,s_2)=(2,3)$. For $S\in\mathcal G_n$, let $K_S$ consist of all integers $k$ such that $(s_1,\ldots,s_n,k)$ is Gilbreath. Writing $A(S)=\sum_{i=1}^{n-1}s_{n-i}^{(i)}$, set $C_S=\{k\in\mathbb Z:\lvert k-s_n\rvert\le A(S)+1,\ k\equiv s_n\pmod 2\}$. The defect is $h(S)=\#(C_S\setminus K_S)$. Interval completeness is the condition $h(S)=0$, equivalently $K_S=C_S$, since $K_S\subseteq C_S$.
