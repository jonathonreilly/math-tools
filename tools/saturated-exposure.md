---
name: Minimum detection dimension by repeated face deletion
does: Compute how many linear observations must be fixed to detect a singular infeasibility at every positive cutoff.
use_when: A residual is feasible only in the closure and vanishing coordinates force further deletions.
kind: local-to-global
field: Polyhedral optimization
status: proved
checked: CHECKED by Codex by face inclusion and the nested cube example.
source: https://doi.org/10.5281/zenodo.25650758 §1.3, Lemma 4.2 and Thm 4.4, pp. 24–25
found: 2026-12-26
---

## Statement

**PROVED.** On a nonempty compact polytope $P$ let $g:P\to\mathbb R^m$ be affine and $u_i,v_i$ finitely many nonnegative affine functions with every $v_i$ positive somewhere. Let $P_*=\bigcup_{h>0}\{x\in P:v_i(x)\ge h u_i(x)\ \forall i\}$ and assume $0\in g(P)\setminus g(P_*)$. For an allowed space $E\subseteq\mathbb R^m$ the least dimension of $D\subseteq E$ such that $g(P_*)\cap D^\perp=\varnothing$ equals the following number of tests, infinite on failure.

1. Start at $G=P$. Choose a relative interior element of $\{q\in E:q\cdot g\ge0\text{ on }G\}$. Count one test and keep the face $q\cdot g=0$.
2. While some $v_i$ vanishes identically on the face, require $u_i=0$ there. Repeat to stability, charging no tests for deletions.
3. Stop successfully on the empty face. A nonempty unchanged face gives failure. Otherwise return to step 1.

## Why it works

**PROVED.** A strict separator empties the face if the projected zero slice is empty. Otherwise LP duality produces a test dominating the sum of all defining slacks identically zero on that slice. A relative interior test exposes its smallest containing face. A stable face has feasible relative interior since every non-identically-zero $v_i$ is positive there.

**CHECKED.** The surviving face is contained in the one left by any competing sequence in a subspace of $E$ by restriction of tests and monotonicity of deletion. Every effective new test is independent because earlier tests vanish on the current face. A detecting competitor must terminate, or its slice meets the relative interior of a stable nonempty face. This proves both directions.

## Limits

Count exposures, not powers of the cutoff. On $[0,1]^d$ with $x_i\ge h x_{i+1}$, $x_{d+1}=1$, $g=x_1$, one exposure triggers the whole chain while the minimum residual for $0<h\le1$ is $h^d$. No uniform lower bound on the residual is implied. I did not check the subsequent coefficient algorithms.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open as a diagnostic for finite polyhedral relaxations of moment constraints. Kill the proposal if the projected zero slice meets the stable relative interior. Even a terminating test need not distinguish a defect tending to zero from a uniform one.
