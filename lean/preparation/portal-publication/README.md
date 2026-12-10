# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s recurrence conjecture for OEIS A181278

## Original statement

    For each positive integer $n$, let $a(n)$ count the $2\times n$ matrices $M$ with entries in $\{0,1\}$ such that the rows of $M$ are in strictly increasing lexicographic order and the rows of $MM^{\mathsf T}\bmod 2$ are in strictly decreasing lexicographic order. Does Barker’s recurrence hold for every integer $n>3$?
    
    $$a(n)=4a(n-1)+4a(n-2)-16a(n-3).$$

## Source or original work

    Colin Barker, The On-Line Encyclopedia of Integer Sequences, A181278, FORMULA, March 27, 2018. The entry’s sequence definition is credited to R. H. Hardin, October 10, 2010.

## Definitions and assumptions

    Compare rows from the first column onward using $0<1$. Reduce each entry of $MM^{\mathsf T}$ modulo $2$ before comparing its rows. The sequence begins at $n=1$. The recurrence is an integer equality among counts.
