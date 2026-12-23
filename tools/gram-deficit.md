---
name: Rank recognition from spectral squared deficit
does: Force all target directions to occur in a single realization of a Gram matrix.
use_when: The mean matrix has high rank but samples might concentrate on random subspaces.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: none
source: [M12:926–1056](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L926-L1056), [Methods L121–125](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L121-L125)
found: 2026-12-19
---

## Statement

Let $G$ be random positive semidefinite of rank at most $4r$, $r\ge1$ integral. Pad its nonzero eigenvalues with zeros to length $4r$. If $E[\operatorname{tr}(G^2)-\operatorname{tr}(G)/2]+r/4\le C/n$, then $P(\mathrm{rank}\,G<4r)\le16C/n$. In the application $G$ is the Gram matrix on $n\ge4r$ rows divided by $n$.

## Why it works

Realize all mixed terms on the same sample. For a unit quaternion $\gamma$ of mean zero with $E\gamma\gamma^\top=I_4/4$, use the profile $P=e^{-x/2}1_I(x)(B+4\langle\gamma,q\rangle)/|I|$, $B\ge8|q|$, on a bounded interval $|I|\ge1$. Both scalar integrals of $EP$ against $dx,e^x dx$ are independent of $q$, while $\int e^{x/2}E[\gamma P]dx=q$. Polarize simultaneous variations to recover inner products. The trace expression is $E\sum_i(\lambda_i-1/4)^2$, so each missing direction costs $1/16$.

## Limits

The mean of $\xi\xi^\top$ for independent fair signs is the identity despite sample rank one. Recognizing the resulting directions as rational points still needs local kernels, short jets and arithmetic descent.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Apply the second moment separately to each posterior outcome before averaging. The resulting logarithmic return can be much smaller than the log trace.
