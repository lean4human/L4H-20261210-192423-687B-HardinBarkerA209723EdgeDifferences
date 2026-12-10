# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin–Barker formulas for five-column arrays (OEIS A209723)

## Original statement

    Does the array count $a(n)$ satisfy both formulas below for all integers $n\ge 1$?
    
    $$a(n)=\begin{cases}3\cdot 2^{n/2-1}+4 & n\text{ even},\\2^{(n+1)/2}+4 & n\text{ odd}.\end{cases}$$
    
    Does it satisfy the recurrence below for every integer $n\ge 4$?
    
    $$a(n)=a(n-1)+2a(n-2)-2a(n-3).$$
    
    Does its ordinary generating function have the following expression in $\mathbb{Q}[[x]]$?
    
    $$\sum_{n\ge 1}a(n)x^n=\frac{x(6+x-11x^2)}{(1-x)(1-2x^2)}.$$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A209723 (12 March 2012), revision 11 (15 July 2022). The array count is in NAME and OFFSET. FORMULA records the empirical recurrence and Colin Barker’s conjectures dated 12 July 2018.

## Definitions and assumptions

    For each integer $n\ge 1$, consider $(n+1)\times 5$ arrays with entries in $\{0,1,2\}$. Each contiguous $2\times 2$ subarray with top row $(u,v)$ and bottom row $(w,z)$ must have pairwise distinct signed integer differences $v-u$, $z-v$, $w-z$, and $u-w$, in clockwise order. Let $a(n)$ be one quarter of the number of such arrays, counting each distinct assignment to the indexed cells separately. The generating series has constant coefficient zero. Its displayed denominator has constant coefficient one and is invertible in $\mathbb{Q}[[x]]$.
