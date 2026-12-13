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

## Source attribution

Authors: Colin Barker, M. F. Hasler

Location: FORMULA, the two conjectures by Colin Barker dated January 19, 2016 and the closed form conjectured by M. F. Hasler on July 28, 2018. OFFSET, COMMENTS and MATHEMATICA give the indexing and row window. FORMULA, two conjectures credited to Colin Barker and dated January 19, 2016 and April 20, 2019. The block gives the recurrence for indices greater than four and the rational ordinary generating function.

Colin Barker posed the two A267681 conjectures on January 19, 2016. M. F. Hasler posed the A267681 closed form on July 28, 2018. The A267680 FORMULA block credits Colin Barker for its recurrence and generating function, listing January 19, 2016 and April 20, 2019 together. The cited fixed Trureturing theorem proves the five claims for synchronous cell updates.

Previous manuscript commit: `87ab420e0c9ccfea09e3986e3580a6d41b36aa95`

## 中文题名

Barker 和 Hasler 关于 201 号规则元胞自动机各行的猜想

## 中文题面

证明关于这两个数列的下列五条猜想恒等式。

1. Hasler 关于 A267681 的闭式对每个 $n\in\mathbb N$ 成立。其中 $\mathbf{1}_{n>0}$ 在 $n>0$ 时为一，在 $n=0$ 时为零，指数 $\max(n-1,0)$ 表示自然数的截断减法。
$$a_n=2\cdot4^n-\bigl(2(n\bmod 2)+5\mathbf{1}_{n>0}\bigr)2^{\max(n-1,0)}-1.$$

2. Barker 关于 A267681 的递推关系对每个自然数 $n>4$ 成立。
$$a_n=5a_{n-1}-20a_{n-3}+16a_{n-4}.$$

3. Barker 关于 A267681 的普通生成函数为
$$A(x)=\frac{1-5x+21x^2+14x^3-40x^4}{(1-x)(1-2x)(1+2x)(1-4x)}.$$

4. Barker 关于 A267680 的递推关系对每个自然数 $n>4$ 成立。
$$b_n=101b_{n-1}-10100b_{n-3}+10000b_{n-4}.$$

5. Barker 关于 A267680 的普通生成函数为
$$B(x)=\frac{1-101x+10101x^2+89910x^3-101000x^4}{(1-x)(1-10x)(1+10x)(1-100x)}.$$

## 中文假设

设 $c_n(i)\in\{0,1\}$ 为采用 Wolfram 201 号规则的初等元胞自动机在时刻 $n\in\mathbb N$、位置 $i\in\mathbb Z$ 的状态。初始时 $c_0(0)=1$，对于 $i\ne0$ 有 $c_0(i)=0$。每一步同步更新整数格点上的所有元胞。邻域 $(l,c,r)\in\{0,1\}^3$ 的输出为整数 201 的第 $4l+2c+r$ 个二进制位，最低有效位的编号为零。

从左到右读取位置 $-n,-n+1,\ldots,n$ 上的状态，以最左一位为最高有效位，定义
$$a_n=\sum_{j=0}^{2n}c_n(n-j)2^j,\qquad b_n=\sum_{j=0}^{2n}c_n(n-j)10^j.$$
二者分别为 OEIS A267681 和 A267680，均从下标零开始。记 $A(x)=\sum_{n\ge0}a_nx^n$ 和 $B(x)=\sum_{n\ge0}b_nx^n$。生成函数等式在整数系数形式幂级数环中理解，即乘以所列分母得到的恒等式。各分母的常数项均为一。

## 中文来源说明

Robert Price，OEIS A267681 与 A267680（2016 年 1 月 19 日），FORMULA 栏。猜想提出者为 Colin Barker（2016、2019 年）与 M. F. Hasler（2018 年）。
