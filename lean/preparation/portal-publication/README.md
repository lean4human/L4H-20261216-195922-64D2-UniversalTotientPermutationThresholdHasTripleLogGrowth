# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Triple-logarithmic growth of the universal totient permutation threshold (Erdős Problem 415)

## Original statement

    Does there exist a real constant $c>0$ such that
    $$
    F(n)=c\log\log\log n+o(\log\log\log n)\qquad(n\to\infty)?
    $$
    Equivalently, $F(n)/(\log\log\log n)$ tends to $c$.

## Source or original work

    Paul Erdős and Ronald L. Graham, Old and new problems and results in combinatorial number theory, Monographies de L’Enseignement Mathématique 28 (1980). Section 9, printed p. 82 (PDF p. 78), the paragraph on orderings of consecutive totients immediately before the definition of the totient counting function. The proposed asymptotic threshold immediately before the parenthetical bounded error.

## Definitions and assumptions

    Let $\phi$ be Euler’s totient function. For positive integers $n,k$, a permutation $p$ of $\{1,\ldots,k\}$ occurs below $n$ if there is a nonnegative integer $u$ with $u+k<n$ such that
    $$
    \phi(u+i)<\phi(u+j)\quad\Longleftrightarrow\quad p(i)<p(j)
    \qquad (1\le i,j\le k).
    $$
    Each permutation may use its own block. Equal values cannot realize a strict permutation. Let $F(n)$ be the largest positive length $k<n$ at which every permutation occurs below $n$, with value $0$ if there is no such length. The logarithm is natural.
