# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is OEIS A359482 a permutation of the positive integers?

## Original statement

    Is the sequence A359482 a permutation of the positive integers? Since its terms are distinct and positive by construction, this asks whether for every positive integer $m$ there is an index $n\ge 1$ such that $a(n)=m$.

## Source or original work

    Eric Angelini and Hans Havermann, OEIS A359482 (3 July 2023), with comments by Maximilian F. Hasler. OEIS A359482, COMMENTS, the permutation question and M. F. Hasler’s comment of 3 July 2023. The entry heading, OFFSET and EXAMPLE define the sequence.

## Definitions and assumptions

    For a positive integer $x$, use its usual base-ten digit string without leading zeros, denoted by $D(x)$. Write $u\mathbin{\Vert}v$ for the concatenation of two strings in that order. The sequence starts at $a(1)=1$. For each $n\ge 1$, $a(n+1)$ is the smallest positive integer $y\notin\{a(1),\ldots,a(n)\}$ for which $D(a(n)+y)$ occurs as a contiguous substring of $D(a(n))\mathbin{\Vert}D(y)$. This is the lexicographically earliest sequence of distinct positive terms with the required adjacency rule, as in the OEIS definition.
