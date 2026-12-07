# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kaygorodov–Martín González–Viruel Conjecture 5 on semisimple derivation algebras

## Original statement

    Let $k$ be an algebraically closed field of characteristic zero, and let $A$ be a finite-dimensional evolution algebra over $k$. If the Lie algebra $\operatorname{Der}_k(A)$ is semisimple, prove that there exist an integer $r\geq 0$ and integers $m_1,\ldots,m_r\geq 3$ such that
    $$
    \operatorname{Der}_k(A)\cong\bigoplus_{i=1}^{r}\mathfrak{so}_{m_i}(k)
    $$
    as Lie algebras over $k$. Here $\mathfrak{so}_{m}(k)$ consists of the $m\times m$ matrices $X$ over $k$ satisfying $X^{\mathsf T}=-X$, with the commutator bracket. The empty direct sum is the zero Lie algebra.

## Source or original work

    Ivan Kaygorodov, Cándido Martín González and Antonio Viruel, Evolution algebras: a survey of results and a list of open problems, arXiv:2610.22248v1 (2026), §2.3, Conjecture 5 (Semisimple derivation algebras), p. 28.

## Definitions and assumptions

    An evolution algebra here has a commutative bilinear product and a natural basis $(e_i)$ with $e_i e_j=0$ whenever $i\ne j$. A derivation is a $k$-linear map $D\colon A\to A$ with $D(xy)=D(x)y+xD(y)$. The bracket on derivations is $[D,E]=D\circ E-E\circ D$. Semisimplicity means that the solvable radical of this finite-dimensional Lie algebra is zero.
