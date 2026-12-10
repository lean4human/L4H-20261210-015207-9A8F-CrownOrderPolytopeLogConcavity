# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Log-Concavity of Crown Order Polytope f-Vectors (Lundström–Leite Conjecture 3.7)

## Original statement

    Prove that for every positive integer $n$, the full $f$-vector $(f_{-1},f_0,\ldots,f_{2n})$ of $\mathcal{O}(C_{2n})$ is log-concave. That is, for every integer $k$ with $1\le k\le 2n$,
    $$
    F_{n,k-1}F_{n,k+1}\le F_{n,k}^2.
    $$

## Source or original work

    Teemu Lundström and Leonardo Saud Maia Leite, Order polytopes of crown posets, arXiv:2504.05123v3 (9 December 2025). Conjecture 3.7 on printed and PDF p. 12. The crown is defined in §1 on p. 2 and the full face-vector and order-polytope conventions are in §2 on pp. 3–4.

## Definitions and assumptions

    Let $n$ be a positive integer. The crown poset $C_{2n}$ has labels $1,\ldots,2n$. Each odd label lies below both of its cyclic neighbors, giving the cover relations $1\prec 2\succ 3\prec\cdots\succ 2n-1\prec 2n\succ 1$. Its order polytope is
    $$
    \mathcal{O}(C_{2n})=\{x\in[0,1]^{2n}\mid x_i\le x_j\text{ whenever }i\preceq j\text{ in }C_{2n}\}.
    $$
    Write $f_d$ for the number of $d$-dimensional faces of this polytope. The empty face gives $f_{-1}=1$ and the whole polytope gives $f_{2n}=1$. Set $F_{n,k}=f_{k-1}$ for $0\le k\le 2n+1$.
