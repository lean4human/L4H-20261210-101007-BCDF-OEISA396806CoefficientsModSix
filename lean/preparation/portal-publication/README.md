# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    OEIS A396806 coefficient congruence modulo 6

## Original statement

    Let $A(x)\in\mathbb Q[[x]]$ be the unique formal power series with $A(0)=0$ satisfying
    $$A(x)=x\exp\bigl(A^{\circ 6}(x)\bigr).$$
    Here $A^{\circ 0}(x)=x$ and $A^{\circ(k+1)}(x)=A\bigl(A^{\circ k}(x)\bigr)$. Write $A(x)=\sum_{n\ge 1}a(n)x^n/n!$, so $a(n)=n![x^n]A(x)$. Prove that for every integer $n\ge 1$, the coefficient $a(n)$ is a natural number and
    $$a(n)\equiv n\pmod{6}.$$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A396806 (2026), COMMENTS, third conjecture, and FORMULA, opening sentence and equation (1.b).

## Definitions and assumptions

    The series has rational coefficients and zero constant term. The exponential and composition are formal. The operator $[x^n]$ extracts the ordinary coefficient before multiplication by $n!$.
