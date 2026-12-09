# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Andoyo Question 5.2 on Infinitely Many k-Pisano–Legendre Primes

## Original statement

    Define the Fibonacci sequence with initial values $a$ and $b$ by
    $$
    F_0=a,\qquad F_1=b,\qquad F_{n+2}=F_{n+1}+F_n\quad(n\ge 0).
    $$
    For each odd prime $p$, let $\pi_p(a,b)$ be the least positive integer $t$ such that $F_{n+t}\equiv F_n\pmod p$ for every $n\ge 0$. For $j\in\{-1,0,1\}$, define
    $$
    N_j(p,a,b)=\#\left\{n:0\le n<\pi_p(a,b),\ \left(\frac{F_n}{p}\right)=j\right\},
    \qquad
    K(p,a,b)=N_1(p,a,b)-N_{-1}(p,a,b)-N_0(p,a,b).
    $$
    The counts are counts of indices, so a repeated residue contributes at each occurrence. The subtractions are in the integers. Define the prime fiber and the Pisano set by
    $$
    \vartheta_{(a,b)}(k)=\{p:p\text{ is an odd prime},\ K(p,a,b)=k\},
    \qquad
    \chi(a,b)=\{K(p,a,b):p\text{ is an odd prime}\}.
    $$
    
    For every such pair $(a,b)$ and every $k\in\chi(a,b)$, is $\vartheta_{(a,b)}(k)$ countably infinite?

## Source or original work

    Jason D. Andoyo, (a,b)-Fibonacci-Legendre Cordial Graphs and k-Pisano-Legendre Primes, arXiv:2601.10561v1 (15 January 2026). Section 5, p. 23, Question 5.2.

## Definitions and assumptions

    Let $a,b\in\mathbb{Z}$ with $(a,b)\ne(0,0)$. The odd primes include any odd prime dividing both initial values.
