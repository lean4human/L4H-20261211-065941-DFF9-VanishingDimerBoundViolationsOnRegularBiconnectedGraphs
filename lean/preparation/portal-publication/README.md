# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vanishing frequency of dimer bound violations on regular biconnected graphs

## Original statement

    For each integer $v\ge 3$, let $\mathcal G_v$ be the set of isomorphism classes of regular biconnected simple graphs on $v$ vertices. Let $\mathcal B_v\subseteq\mathcal G_v$ consist of the classes whose representatives $G$ satisfy
    $$
    \Delta^k\ln\!\bigl(i!(n-i)!\,N_G(i)\bigr)>0
    \qquad\text{for some integers }k\ge 2,\ i\ge 0,\ i+k\le \nu(G),
    $$
    where $n=\lfloor v/2\rfloor$, $N_G(i)$ is the number of $i$-edge matchings, and $\nu(G)$ is the matching number. The conjecture is that
    $$
    \lim_{v\to\infty}\frac{|\mathcal B_v|}{|\mathcal G_v|}=0.
    $$

## Source or original work

    Paolo Butera, Paul Federbush and Mario Pernici, Positivity of the virial coefficients in lattice dimer models and upper bounds on the number of matchings on graphs. Physica A, volume 437, pages 278 through 294, 2015. ArXiv version, page nine, Section Three, subsection B, in the paragraph beginning with the second-order case of the Heilmann–Lieb inequality.

## Definitions and assumptions

    A graph is regular if all its vertices have the same degree. It is biconnected if it is connected and remains connected after any single vertex is deleted. The count includes every degree and each isomorphism class has weight one. A matching is a set of pairwise vertex-disjoint edges. The operator $\Delta$ is the unit forward difference, $(\Delta f)(i)=f(i+1)-f(i)$, and $\ln$ is the natural logarithm. The condition $i+k\le\nu(G)$ ensures that each matching count entering the difference is positive. The complete graph shows that $\mathcal G_v$ is nonempty for every $v\ge 3$.
