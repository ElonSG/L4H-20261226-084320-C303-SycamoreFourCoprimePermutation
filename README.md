# Does Sycamore’s sequence with one coprime term in every four contain every positive integer

## Original statement

Consider infinite sequences of distinct positive integers. In every block of four consecutive terms, one term must be coprime to each of the other three, and each pair among those three must have greatest common divisor greater than one. Compare two different sequences at the first position where they differ. The one with the smaller entry there comes first.

Is there a lexicographically first sequence satisfying this rule, and does that sequence contain every positive integer? Equivalently, is the first such sequence a permutation of the positive integers?

## Source or original work

David James Sycamore proposed the permutation conjecture in June 2022. Michael De Vlieger supplied numerical data. Open Math Agents records a statement by max-otc, an existence and prefix extension result by jh005479-sudo and further conditional results by qtyan0721.

## Definitions and assumptions

Consider infinite sequences of distinct positive integers. In every block of four consecutive terms, one term must be coprime to each of the other three, and each pair among those three must have greatest common divisor greater than one. Compare two different sequences at the first position where they differ. The one with the smaller entry there comes first.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

David James Sycamore on the term coprime to the other three in every block of four

https://raw.githubusercontent.com/oeis/oeisdata/faa633fea89877e0ae9f325dad0f9609bc33431e/seq/A354/A354717.seq

Paper 6b2f6fcefe0c2a492ddaab06 / 3 / root

SHA-256: 3fa344c48f9ca4f2de1dc4d70acf2a23a583d86dd6ccff234c7d70a55871f5a0

David James Sycamore, OEIS A354717, revision thirty, lines five and nine, the four-term rule and the permutation conjecture.

%N A354717 Lexicographically earliest infinite sequence of distinct positive integers such that in any run of four consecutive terms there is one term which is prime to the other three, none of which are pairwise coprime.
%C A354717 Can be regarded as the reverse of A354732, which has the opposite coprime relations to those defined here. Records tend to be nonprime, but not all nonprimes are records.
%C A354717 The primes do not appear in natural order (5 and 7 precede 3).
%C A354717 Open question: Is it true that in any run of four consecutive terms there is always a prime or prime power (this being the term prime to the other three)?
%C A354717 Conjecture: Sequence is a permutation of the positive integers.
