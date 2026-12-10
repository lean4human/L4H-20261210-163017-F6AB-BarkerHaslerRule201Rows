# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker's and Hasler's conjectures for the rows of Rule 201

## Original statement

    Prove all five conjectured identities for these sequences.
    
    1. Hasler's closed form for A267681 holds for every $n\in\mathbb N$, where $\mathbf{1}_{n>0}$ is one for $n>0$ and zero for $n=0$, and $\max(n-1,0)$ is the natural-number predecessor exponent.
    $$a_n=2\cdot4^n-\bigl(2(n\bmod 2)+5\mathbf{1}_{n>0}\bigr)2^{\max(n-1,0)}-1.$$
    
    2. Barker's recurrence for A267681 holds for every natural number $n>4$.
    $$a_n=5a_{n-1}-20a_{n-3}+16a_{n-4}.$$
    
    3. Barker's ordinary generating function for A267681 is
    $$A(x)=\frac{1-5x+21x^2+14x^3-40x^4}{(1-x)(1-2x)(1+2x)(1-4x)}.$$
    
    4. Barker's recurrence for A267680 holds for every natural number $n>4$.
    $$b_n=101b_{n-1}-10100b_{n-3}+10000b_{n-4}.$$
    
    5. Barker's ordinary generating function for A267680 is
    $$B(x)=\frac{1-101x+10101x^2+89910x^3-101000x^4}{(1-x)(1-10x)(1+10x)(1-100x)}.$$

## Source or original work

    Robert Price, OEIS A267681 and A267680 (19 January 2016), FORMULA. Conjectures by Colin Barker (2016 and 2019) and M. F. Hasler (2018).

## Definitions and assumptions

    Let $c_n(i)\in\{0,1\}$ be the state at site $i\in\mathbb Z$ at time $n\in\mathbb N$ of the elementary cellular automaton with Wolfram rule 201. Start with $c_0(0)=1$ and $c_0(i)=0$ for $i\ne 0$. At each time step update every site simultaneously. The output for a neighborhood $(l,c,r)\in\{0,1\}^3$ is bit $4l+2c+r$ of the integer 201, counting bits from zero at the least significant bit.
    
    Read the sites $-n,-n+1,\ldots,n$ from left to right as digits, with the leftmost digit most significant. Define the two sequences by
    $$a_n=\sum_{j=0}^{2n}c_n(n-j)2^j,\qquad b_n=\sum_{j=0}^{2n}c_n(n-j)10^j.$$
    These are OEIS A267681 and A267680, respectively. Both start at index zero. Write $A(x)=\sum_{n\ge0}a_nx^n$ and $B(x)=\sum_{n\ge0}b_nx^n$. Interpret generating functions as identities of formal power series over the integers after multiplying by the displayed denominators, each of which has constant coefficient one.
