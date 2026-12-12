# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fractional digits of Euler’s number and regular episturmian words of period greater than two

## Original statement

    Peltomäki conjectures that for every integer $d>2$, every regular episturmian word $t=t_0t_1\cdots$ of period $d$, and every integer base $b\ge 2$, the digit word after the radix point in the base-$b$ expansion of $e=\exp(1)$ differs from every letter-by-letter relabeling of $t$ by distinct digits.
    
    Equivalently, with $A=\{0,\ldots,d-1\}$ as the alphabet of $t$, prove or disprove that every injection $\varphi:A\to\{0,\ldots,b-1\}$ satisfies
    
    $$\sum_{n=0}^{\infty}\frac{\varphi(t_n)}{b^{n+1}}\ne e-\lfloor e\rfloor.$$

## Source or original work

    Jarkko Peltomäki. Initial nonrepetitive complexity of regular episturmian words and their Diophantine exponents. European Journal of Combinatorics 118 (2024), article 103942. Section Seven, page forty-five, first sentence immediately after Corollary Seven dot Nine.

## Definitions and assumptions

    Choose a listing $x_0,\ldots,x_{d-1}$ of the distinct letters of $A$. A regular directive word of period $d$ has the form $\Delta=x_0^{a_0}x_1^{a_1}\cdots$, where the sequence of run letters repeats this listing from the start and every run length $a_k$ is a positive integer. Here $x_k$ for $k\ge d$ denotes $x_{k\bmod d}$. The run lengths are the partial quotients.
    
    Write $\Delta=y_0y_1\cdots$. Starting from the empty word $u_0$, let $u_{k+1}$ be the shortest palindrome having $u_ky_k$ as a prefix. The nested prefixes $u_k$ define the standard episturmian word $c_\Delta$. The word $t$ has directive $\Delta$ if it has exactly the same finite contiguous factors as $c_\Delta$. It is regular of period $d$ if it has a regular directive word of that period.
