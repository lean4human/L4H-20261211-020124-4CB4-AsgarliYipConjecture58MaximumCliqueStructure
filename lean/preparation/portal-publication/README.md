# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum cliques in pseudo-Paley graphs in Asgarli–Yip Conjecture 5.8

## Original statement

    Let $p$ be an odd prime, let $g$ generate $\mathbb{F}_{p^4}^{\times}$, and let $I\subseteq\{0,1,\ldots,p\}$ satisfy $0\in I$ and $|I|=(p+1)/2$. If $\omega(\operatorname{PP}(p^4,p+1,I))=p^2$, then every maximum clique $A$ in this graph containing both $0$ and $1$ has the form
    $$
    A=\mathbb{F}_p\oplus a\mathbb{F}_p,\qquad a=g^{(p+1)k}
    $$
    for some odd integer $k$.

## Source or original work

    Shamil Asgarli and Chi Hoi Yip. The subspace structure of maximum cliques in pseudo-Paley graphs from unions of cyclotomic classes. arXiv:2110.07176v5, 22 July 2024. Section 5.3, Conjecture 5.8, second sentence, page 17.

## Definitions and assumptions

    Identify $\mathbb{F}_p$ with the prime subfield of $\mathbb{F}_{p^4}$. For $0\le j\le p$, put $C_j=g^j\langle g^{p+1}\rangle$ and $D_I=\bigcup_{j\in I}C_j$. The graph $\operatorname{PP}(p^4,p+1,I)$ has vertex set $\mathbb{F}_{p^4}$, with distinct vertices $x,y$ adjacent exactly when $y-x\in D_I$. The clique number $\omega$ is the largest cardinality of a clique. The symbol $\oplus$ denotes the internal direct sum over $\mathbb{F}_p$.
