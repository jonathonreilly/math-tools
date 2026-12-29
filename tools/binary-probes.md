---
name: Moving one bit at either end of a Hamming layer
does: Compares simultaneous fixed-weight subtraction failures to one-power failures by a delayed dyadic count.
use_when: The middle weights are already controlled but summing losses over the end layers costs too much.
kind: comparison
field: Additive number theory
status: conditional
checked: Codex checked the embeddings, common-residue symmetries and delayed summation. Central and labelled sieve estimates remain inputs here.
source: https://doi.org/10.5281/zenodo.25648385 pp. 1–2 and EndCounts archive, ProbeEdges, ProbeSymmetry, ProbeSides, PairEndExceptions.one_band
found: 2026-12-26
---

## Statement

**PROVED** transfer by the paper. **CHECKED** conditional version. Count odd \(1\le n\le X\), putting \(L=\lfloor\log_2 n\rfloor\). Let \(E\) count inputs for which no power \(2^e<n\), \(e\ge0\), leaves a positive squarefree remainder. Let \(A\) count those failing for at least one weight \(1\le k\le L-2\) when subtracting exactly \(k\) distinct positive powers (exponents at least one) with sum below \(n\). Then \(E(X)\le A(X)+1\) and \(A(X)\le G E(X)+O_\epsilon(X^{5/8+\epsilon})\) with \(G\) absolute.

For the second inequality the following suffice for some fixed integer \(K\ge1\), every \(\epsilon>0\) and large \(W\). In the band \(2^{W+K}<n\le2^{W+K+1}\), failures with \(K<k<W\) cost \(O_\epsilon(2^{(5/8+\epsilon)W})\) in total. Assume the same error for replacing counts of odd inputs blocked on each probe list below by the odd population times the common independent odd-prime residue-model probability, and for the one-power reference list \(2,\ldots,2^W\) (powers only) among \(n\equiv1\bmod4\) in the band of exponent \(W\). Use all odd primes or a common truncation including all possible square divisors.

## Why it works

**CHECKED.** Put \(L=W+K\). For \(k\le K\) fix exponents \(W+1,\ldots,W+k-1\) and add \(2^e,\ 1\le e\le W\). For \(W\le k\le L-2\) take the sum on exponents \(1,\ldots,k+1\) and subtract \(2^e\). Both lists have weight \(k\) and use only exponents below \(L\). Failure of a weight blocks every member of its list. Each is a common translate or reflected translate of the reference powers. At each odd prime use a single uniform residue modulo its square, translating or reflecting the whole draw. This preserves joint collisions.

The earlier reference band supplies at least its \(1\bmod4\) blocked inputs to \(E\), since subtracting 1 also fails there. The odd-population ratio to that quarter-band is \(2^{K+1}\). Union bound over at most \(2K\) lists. For a partially included last band, charging the whole band still uses an earlier reference band inside \([1,X]\) since \(K\ge1\). Sum geometric errors. The other inequality uses \(k=1\) for \(n\ge8\) and checks \(1,3,5,7\).

## Limits

The archive uses a separate central estimate with exponent \(423/709\) plus slack. Treating failures on distinct shifts as independent would break the symmetry. The factor must be fixed before the error slack.

## Tried on

- **PROVED · Erdős problem 11 (2026-12-26), worked for comparing exponents above \(5/8\).** This does not prove that all odd inputs above one succeed.
- **ARGUED · Yang–Mills (2026-12-26), no use identified.** No fixed-width endpoint layers with a common invariant failure law are known here.
