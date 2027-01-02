---
name: Charging repeated parity errors modulo carrier boundaries
does: Exclude a hidden parity flip by reducing the overlap of a syndrome representative modulo free boundary changes.
use_when: Several rounds share one data error budget and only the class of a check pattern matters.
kind: bound
field: Quantum error correction
status: proved
checked: Codex checked the parity reduction and the amortized Hamming weight inequality.
source: https://arxiv.org/pdf/2612.37575v1 Appendix C, pp. 32–35, Definitions 20–22, Proposition 3 and Lemma 11, (C15)–(C34)
found: 2026-12-31
---

## Statement

PROVED parity part, stated as a binary matrix test. All spaces are finite coordinate spaces over $\mathbb F_2$, $|\cdot|$ is Hamming weight, and parities take values in $\mathbb F_2$. Let
$$H:V\to U,\quad G:V\to A,\quad B:C\to A,\quad J:A\to Y,\quad K:U\to Y,\quad JG=KH,\quad JB=0.$$
Choose a linear parity $h$ on $A$ killing $\mathrm{im}\,B$ and set $L=hG$. For positive integers $r,d,d_A$ assume $rd_A\ge d$. Require
- $Hx=0,\ Lx=1\Rightarrow |x|\ge d$ and $Jz=0,\ hz=1\Rightarrow |z|\ge d_A$.
- For every syndrome $k$ with $|k|<d$ in the image of $H$ and every lightest $q$ solving $Hq=k$,
$$\eta(q)=\min_c|Gq+Bc|\le 2|q|/r+|Hq|.$$

In each round $i=1,\dots,r$ suppose $Hu_i=Hv_i=k_i$, $Ja_i=Kk_i$, $Lu_i+ha_i=1$ and $|u_i|+|v_i|\le D$. Then
$$D+\sum_i(|k_i|+|a_i|)\ge d.$$

## Why it works

CHECKED. Suppose the total is smaller. Pick a lightest $q_i$ with syndrome $k_i$. Both sides cost at least $|q_i|$, so $2|q_i|\le D$. The cycle $u_i+q_i$ weighs at most $D$ and thus has parity zero. Every $a_i+Gq_i+Bc$ is a cycle of parity one. Consequently $|a_i|\ge d_A-\eta(q_i)$ and each round costs at least $d_A-D/r$. Summing pays back the shared budget exactly.

CHECKED in [Lean](../work/2026-12-23/b21/Checks.lean). The lemma `parityCharge` verifies the single-round arithmetic with denominators cleared. The cycle and parity arguments are by hand.

## Limits

The paper uses $G=\Gamma_3^\top$, $B=(\partial^A_3)^\top$ and soundness to restrict the search for $q$. This test concerns a requested outcome. Spectator errors and noisy boundary rounds need other arguments. No device simulation or gadget search was replayed.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no direct use. Center flux gives a parity, but there is no comparable distance constraint on all neutral excitations.
- Constant-overhead fault tolerance (2026-12-31). ARGUED, test a proposed family at fixed $r$ by minimizing carrier overlap on the smallest syndromes. One violation rules out this certificate.
