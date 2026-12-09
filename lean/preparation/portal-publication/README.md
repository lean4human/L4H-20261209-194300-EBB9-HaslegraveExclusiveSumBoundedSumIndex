# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Haslegrave’s Question 5.4 on the exclusive sum number and bounded sum index

## Original statement

    Determine whether there is a fixed natural number $K$ such that for every $N\in\mathbb N$ there is a finite simple graph $G$ with $\operatorname{sum}(G)\le K$ and $\epsilon(G)>N$. Equivalently, can the exclusive sum number grow without bound while the sum index stays bounded?

## Source or original work

    John Haslegrave, Sum index, difference index and exclusive sum number of graphs, arXiv:2104.06959v3 (6 February 2023), §5, Question 5.4, p. 9.

## Definitions and assumptions

    For a finite simple graph $G$, the sum index $\operatorname{sum}(G)$ is the minimum, over all injective integer labellings $f\colon V(G)\to\mathbb Z$, of the number of distinct values $f(u)+f(v)$ on edges $uv\in E(G)$.
    
    For $r\in\mathbb N$, adjoin $r$ isolated vertices to form $H=G\sqcup\overline{K_r}$. An exclusive sum labelling of $H$ is an injection $g\colon V(H)\to\mathbb Z_{>0}$ such that, for distinct $x,y\in V(H)$, $xy\in E(H)$ if and only if $g(x)+g(y)=g(z)$ for some $z\in V(H)$. Every such vertex $z$ witnessing an edge sum must be one of the added isolated vertices. The exclusive sum number $\epsilon(G)$ is the least $r$ for which such a labelling exists. Any unused added isolate can be deleted, so a minimum uses every added isolate.
    
    The question ranges over finite simple graphs, represented in Lean by `SimpleGraph (Fin n)` for arbitrary $n\in\mathbb N$. In the Lean target, $\operatorname{sum}(G)\le K$ is expressed by the existence of a labelling with at most $K$ distinct edge sums, and $\epsilon(G)>N$ is expressed by requiring $r>N$ for every exclusive sum labelling with $r$ added isolates.
