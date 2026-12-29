---
name: Charging lost recurrent classes under nesting
does: Bound cumulative losses in changing reachability diagrams by twice one exceptional set in the initial diagram.
use_when: The classes merge or disappear and a single initial list controls all replacements.
kind: counting
field: Automata and semigroups
status: proved
checked: CHECKED by Codex — the crossing argument, containment dichotomy and weight accounting by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/An-exponential-state-lower-bound-for-two-way-nondeterministic-complementation-September-25-2026/paper.pdf §§2–4
found: 2026-12-27
---

## Statement

PROVED. A directed segment on $m$ labels per direction has arbitrary through relations $F$ (rightward), $B$ (leftward) and returns $L$ (left bank), $R$ (right bank). Multiply by gluing exits to the next entries with matching labels and taking finite paths up to first exterior exit. Use path order. For an idempotent $e$ put $K_e=(L_e R_e)^*$ (reflexive transitive closure), $P_e=K_eF_eK_e$. Repeat with $R,L,B$ for the other direction. Keep both signs distinct. Let $C_e$ be mutual-reachability classes of points with $xP_ex$. For $z=eze$, $M_e(z)$ consists of classes without $xK_e F_z K_e x$ (respectively $B_z$).

If $b_0,\ldots,b_k$ are idempotent and $b_{j-1}b_j=b_jb_{j-1}=b_j$, and $M_{b_0}(b_j)\subset J$ for all $j$, then
$$\sum_{j=1}^k |M_{b_{j-1}}(b_j)|\le 2|J|.$$
Also if $uev=d$ is idempotent, one $J'\subset C_d$ of size at most $2|J|$ covers $M_d(uzv)$ simultaneously for all $z=eze$ with $M_e(z)\subset J\subset C_e$ and $uzv=d(uzv)d$.

## Why it works

PROVED. $F_eK_eF_e=F_e$ allows repeated factorization until a recurrent label repeats. The resulting through-edge rectangles can be spliced at that class. Fix one loop witness per outer class through $uev$. Mark it if it uses a rectangle indexed in $J$. Two same-sign witnesses sharing a rectangle can exchange tails in both directions, hence represent the same outer class. This pays at most once per sign. Unmarked witnesses survive since the corner retains all returns and the required rectangles.

For a nested step $e\to d$, expand $d=ede$ in a recurrent loop. Factor the two outer through edges at old recurrent points $p,q$. Mixed absorption $P_eP_d,P_dP_e\subset P_d$ and the loop put both old classes inside the new one. If equal, the middle $pK_eF_dK_eq$ closes using $qP_ep$, so the old class survives.

CHECKED. Protect one representative of each initial class not in $J$. Increasing return closures keep these labels recurrent and prevent their classes from being charged. Each unprotected new class therefore consumes either one surviving unprotected old class or two old unprotected classes. Weight each missing class by $1/2$ and each survivor by one. Disjointness gives $s_j\le s_{j-1}-|M_{b_{j-1}}(b_j)|/2$ for unprotected counts, starting at $|J|$.

## Limits

Individual cardinality bounds cannot replace common containment. The paper combines this with the [deleted-vertex construction](hub-rank.md) to obtain $2m\ge2^{\lfloor(h-2)/127\rfloor}$ for an inclusion-reversing multiplicative surjection from a diagram submonoid onto all relations on $h\ge2$ points. I did not rederive every diagram multiplication identity.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. Positive kernels with identical full support can have very different spectra. Replacing a kernel by its reachability relation loses the scale of interest.
