# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erveš, Kraner Šumenjak and Tepeh’s sharp lower bound for four-color rainbow total domination

## Original statement

    For every nonempty finite simple undirected graph $G$, is the following inequality true?
    
    $$\frac{\gamma_{4\mathrm{rt}}(G)}{\gamma(G)}\ge\frac74.$$
    
    The full conjecture also asserts that the bound is attained by some such graph.

## Source or original work

    Rija Erveš, Tadeja Kraner Šumenjak and Aleksandra Tepeh, article on rainbow total domination and a related conjecture. Bulletin of the Malaysian Mathematical Sciences Society, volume 49, article 62, 2026. DOI 10.1007/s40840-026-02060-2. Section Four, Concluding Remarks, Conjecture Fourteen.

## Definitions and assumptions

    A set $D\subseteq V(G)$ is dominating if each vertex outside $D$ has a neighbor in $D$. The domination number $\gamma(G)$ is the minimum of $|D|$ over all dominating sets.
    
    Write $[k]=\{1,\ldots,k\}$ and let $N_G(v)$ be the open neighborhood of $v$. A $k$-rainbow total dominating function assigns a subset $f(v)\subseteq [k]$ to each vertex. If $f(v)=\varnothing$, then $\bigcup_{u\in N_G(v)} f(u)=[k]$. If $f(v)=\{i\}$, there is a neighbor $u\in N_G(v)$ with $i\in f(u)$. A label with at least two colors imposes no further condition. The number $\gamma_{k\mathrm{rt}}(G)$ is the minimum weight $\sum_{v\in V(G)}|f(v)|$ over all such functions. In this question take $k=4$. Nonempty graphs satisfy $\gamma(G)>0$.
