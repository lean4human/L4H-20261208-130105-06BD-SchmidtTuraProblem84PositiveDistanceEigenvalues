# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Schmidt–Tura Problem 8.4 on positive distance eigenvalues of threshold graphs

## Original statement

    Let $G$ be a finite connected threshold graph on $n\ge 2$ vertices, and let $D(G)=(d_G(u,v))_{u,v\in V(G)}$ be its real distance matrix, where $d_G(u,v)$ is the shortest-path length from $u$ to $v$. Write $i_+(D(G))$ for the number of strictly positive eigenvalues of $D(G)$, counted with multiplicity. Does every such graph satisfy the following inequality?
    
    $$i_+(D(G))\le \left\lfloor\frac{n+4}{6}\right\rfloor$$

## Source or original work

    Dionatan R. Schmidt and Fernando C. Tura, The inertia of the distance matrix of threshold graphs, arXiv:2612.02794v1 (1 December 2026), DOI 10.48550/arXiv.2612.02794. §8, p. 19, Problem 8.4, under “The maximum number of positive eigenvalues”.

## Definitions and assumptions

    Graphs are finite, simple and undirected. A threshold graph is built from one vertex by adding one vertex at a time, either adjacent to none of the existing vertices or adjacent to all of them. For $n\ge 2$, the graph is connected exactly when the last vertex is adjacent to all earlier vertices. Distances are measured in edges and $d_G(u,u)=0$.
