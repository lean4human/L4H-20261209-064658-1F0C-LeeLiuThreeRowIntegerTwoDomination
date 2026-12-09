# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lee–Liu Conjecture 2.5 on the integer {2}-domination number of three-row grids

## Original statement

    Prove that for every positive integer $n$, the integer $\{2\}$-domination number of the three-row grid satisfies
    
    $$\gamma_{\{2\}}(G_{3,n})=\left\lfloor\frac{3n}{2}\right\rfloor+1.$$

## Source or original work

    Jia-Ying Lee and Chia-An Liu, The integer {2}-domination number of grids, arXiv:2502.00134v1 (31 January 2025). Conjecture 2.5, printed p. 11. Theorem 2.4 proves the upper bound, and Remark 2.6 describes the algorithmic evidence.

## Definitions and assumptions

    Let $G_{3,n}=P_3\square P_n$, where $P_k$ is the path on $k$ vertices and $\square$ is the Cartesian product of graphs. For each vertex $v$, let $N[v]$ denote its closed neighborhood, consisting of $v$ and every vertex adjacent to $v$. An integer $\{2\}$-dominating function is a map $f\colon V(G_{3,n})\to\{0,1,2\}$ such that $\sum_{u\in N[v]}f(u)\ge 2$ for every vertex $v$. The number $\gamma_{\{2\}}(G_{3,n})$ is the minimum of $\sum_{v\in V(G_{3,n})} f(v)$ over these functions.
