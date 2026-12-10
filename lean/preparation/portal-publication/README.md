# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Plus-count sufficiency for universal QRAM bias discrimination

## Original statement

    Let $n,t\ge 1$ be integers and let $m_0,m_1\in\{0,\ldots,2^n\}$ be the two exact weights, with prior probability $1/2$ for each hypothesis. Given any binary quantum test $\{E,I-E\}$ on the $t$ address registers with $0\le E\le I$, use the first outcome to decide for $m_0$ and the second for $m_1$. Its success probability is
    
    $$
    P_{\mathrm{succ}}(E)=\tfrac12\operatorname{Tr}(\rho_{m_0}^{(t)}E)
    +\tfrac12\operatorname{Tr}(\rho_{m_1}^{(t)}(I-E)).
    $$
    
    Does every such test admit a deterministic decision rule $g\colon\{0,\ldots,t\}\to\{0,1\}$ using only the number of plus outcomes and achieving $P_{\mathrm{succ}}(E_g)\ge P_{\mathrm{succ}}(E)$, where $g(k)=1$ decides for $m_0$?

## Source or original work

    Leonardo Bohac, Bias-Class Discrimination of Universal QRAM Boolean Memories, arXiv:2512.17503v1 (19 December 2025), Remark 5.3, p. 8, the question on the sufficiency of the plus count.

## Definitions and assumptions

    Write $N=2^n$. Under hypothesis $m$, draw a function $f\colon\{0,\ldots,N-1\}\to\{0,1\}$ uniformly from the set $F_m$ of functions taking value $1$ at exactly $m$ addresses. The same $f$ is used for all $t$ queries. Set
    
    $$
    |\psi_f\rangle=N^{-1/2}\sum_{a=0}^{N-1}(-1)^{f(a)}|a\rangle,\qquad
    \rho_m^{(t)}=\frac{1}{|F_m|}\sum_{f\in F_m}(|\psi_f\rangle\langle\psi_f|)^{\otimes t}.
    $$
    
    Let $P_+=|+\rangle\langle+|$, where $|+\rangle=N^{-1/2}\sum_{a=0}^{N-1}|a\rangle$. Measure $\{P_+,I-P_+\}$ on each register. The effect $C_k$ for exactly $k$ plus outcomes sums all tensor-product effects with $P_+$ in $k$ positions and $I-P_+$ in the rest. The rule $g$ has acceptance effect $E_g=\sum_{k:\,g(k)=1}C_k$.
