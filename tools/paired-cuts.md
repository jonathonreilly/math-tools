---
name: Rigidity of moving rank cuts
does: Bound the motion of each of two nearly complementary step functions by the separation of corresponding cuts.
use_when: Two continuously varying probability lists lie on one affine line and use the same sequence of signs.
kind: rigidity
field: Probability and optimal transport
status: proved
checked: Codex · checked the parity contradiction including zero velocities and coincident cuts
source: https://hexagonmath.org/2612.09419v1 §§3–4, paired cuts lemma
found: 2026-12-29
---

## Statement

PROVED · Let $p(t),q(t)$ be continuous probability vectors on $K$ ordered atoms, all on one fixed affine line, for $t$ in an interval. Form step functions on $[0,1]$ with lengths $p_i(t)$ and $q_i(t)$ and the same fixed signs $s_i\in\{\pm1\}$. Assume their agreement has measure at most $\delta<1/2$ at every $t$. Write $P_i,Q_i$ for cumulative sums. At any two parameters, denote the later lists by primes. Then $p'=p+a(p-q), q'=q+b(p-q)$ with
$$\max(|a|,|b|)\le C_K\delta.$$
In particular each cut moves by at most $C_K\delta |P_i-Q_i|$, including cuts that do not flip signs.

## Why it works

PROVED · Keep the flips, add both endpoints once, sort both sets together, pair neighbors starting at zero. The sum of paired lengths is agreement. Some $|D_i|=|P_i-Q_i|$ is at least $1/(2K)$ because disagreement lies between corresponding cuts.

CHECKED · With fixed ordering suppose $\delta/h\to0$ for $h=\max(|a|,|b|)>0$. Then $h\le2K$. Pass to limits with $|a/h|\to1$. Each pair agrees in position and normalized displacement. For nonzero limit $b/h$, cuts of velocity zero already pair at $D_i=0$, leaving the two distinct endpoints. If $b/h\to0$, moving $P$ cuts pair with identical $P,D$, so their $Q$ partners also cancel in pairs. Again the endpoints cannot pair. Across orders use the connected intersection graph of finitely many closed ordering sets, add the absolute changes, then divide by the largest initial separation.

## Limits

The constant is implicit. The result needs continuity across the parameter interval. The paper uses relative motion to save a Gaussian tail factor. I did not verify the extremal constructions or arithmetic batches.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No current use. Even a finite transfer spectrum varying in coupling lacks the common affine line. Reject an attempted reduction as soon as three normalized histograms have affine rank two. Untested.
