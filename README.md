# Spectral and Simplicial Bounds

Certified proofs, sharp thresholds, and explicit counterexamples in spectral graph theory, simplicial complexes, and Steklov eigenvalue problems. Each directory contains the LaTeX manuscript, compiled PDF, and a standalone standard-library Python certificate (`python3 -I -S`)—plus C++17 twins for papers 01–02 and Lean 4.33.1 formalizations for papers 07–08.

Directories are ordered from fastest to verify by hand (`01`) to highest technical and computational depth (`08`).

## Start Here — Human Verification Matrix

**Verification Coverage Summary:** **2 of 8** manuscripts (`07`, `08`) include Lean 4.33.1 formalizations (`0 sorry`): `Lean 4 + Exact Verifier + LaTeX PDF`. The remaining **6 of 8** manuscripts (`01`–`06`) use **`Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)`**.

| Paper | Difficulty | Parts Completed (Full vs Partial) | Verification Coverage | Verification Method | Est. Human Audit Time | Zenodo DOI |
|---|---|---|---|---|---|---|
| [`01-cazenave-643/`](01-cazenave-643/) — **Cazenave #643 (Randić Spectral Bound)** | Elementary / Short | **Full Resolution** — complete 4-line proof + exact barbell identities | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | By hand + Python `-I -S` (+ C++17 twin) | ~5 min by hand | [10.5281/zenodo.24669202](https://doi.org/10.5281/zenodo.24669202) |
| [`02-lew-signless-disproof/`](02-lew-signless-disproof/) — **Lew §7.2 Signless Brouwer Disproof** | Medium | **Full Disproof (all $r \ge 2$)** — explicit 10-facet counterexample family | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | By hand + Python `-I -S` (+ C++17 twin) | ~15 min + exact Python check | [10.5281/zenodo.24669953](https://doi.org/10.5281/zenodo.24669953) |
| [`03-nikiforov-aalpha-variance/`](03-nikiforov-aalpha-variance/) — **Nikiforov $A_\alpha$ Nordhaus–Gaddum Degree-Variance Bound** | Medium | **Full Theorem + Equality Trichotomy** — $S(S+(1-\alpha)n) \ge 4V$, optimal constant $4$ | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | By hand + Python `-I -S` | ~20 min + exact Python check | [10.5281/zenodo.24679485](https://doi.org/10.5281/zenodo.24679485) |
| [`04-distance-laplacian-brouwer/`](04-distance-laplacian-brouwer/) — **Distance-Laplacian Brouwer Rank Transition** | Medium-High | **Full Resolution** — sharp threshold $3 - \sqrt{6} \approx 55.05\%$ + 16-vertex tree witness | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | By hand + Python `-I -S` | ~20 min + exact Python check | [10.5281/zenodo.24679026](https://doi.org/10.5281/zenodo.24679026) |
| [`05-distance-signless-laplacian/`](05-distance-signless-laplacian/) — **Distance Signless Laplacian Rank Transitions** | Medium-High | **Full Resolution** — sharp thresholds $3 - \sqrt{6}$ & $(9-\sqrt{69})/4 \approx 17.33\%$, 124-vertex exact witness | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | By hand + Python `-I -S` | ~20 min + exact Python check | [10.5281/zenodo.24680588](https://doi.org/10.5281/zenodo.24680588) |
| [`06-duval-reiner-min-vertices/`](06-duval-reiner-min-vertices/) — **Duval–Reiner Minimum Vertex Counts** | High (Combinatorial Exhaustion) | **Full Classification in dims 2–4** — exact minima `7, 7, 8` across `3.18M` families + `32,767` proper subfamilies | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | By hand + Python `-I -S` | ~25 min + exact Python check | [10.5281/zenodo.24679331](https://doi.org/10.5281/zenodo.24679331) |
| [`07-steklov-annulus-eighth-order/`](07-steklov-annulus-eighth-order/) — **Eighth-Order Steklov Spectral Gap on Perturbed Annuli** | High (Spectral PDE + Lean 4) | **Full Asymptotic Expansion + Collision Witness** — $\sigma_4 - \sigma_3 = Ce^8 + O(e^{10})$, exact collision at $e = 1/64$ | `Lean 4 + Exact Verifier + LaTeX PDF` | By hand + Python `-I -S` + Lean 4.33.1 | ~30 min + Lean 4 & Python | [10.5281/zenodo.24679937](https://doi.org/10.5281/zenodo.24679937) |
| [`08-distance-aalpha-universality/`](08-distance-aalpha-universality/) — **Distance $A_\alpha$ Rank-Transition Universality & Monotone Nesting** | High (Spectral Algebra + Lean 4) | **Full Extension ($\alpha \in (0,1)$, modulo $bn^2/4$ discretization bound)** — $\alpha$-free limiting thresholds $[c(b), b]$, $O(1/\alpha)$ window scaling, strict nesting $V(\alpha') \subseteq V(\alpha)$ | `Lean 4 + Exact Verifier + LaTeX PDF` | By hand + Python `-I -S` (`--mutate`) + Lean 4.33.1 (30 thms) | ~35 min + Lean 4 & Python | [10.5281/zenodo.24694537](https://doi.org/10.5281/zenodo.24694537) |

## Quickstart — Run All Verifiers

Run the entire suite in isolated Python standard-library mode (`-I -S`, zero third-party packages):

```sh
./verify_all.sh
```

## Individual 1-Line Replay Commands

Run any certificate directly from the repository root:

```sh
# 01 — Cazenave #643 (Randić Spectral Bound)
python3 -I -S 01-cazenave-643/verification/verify.py

# 02 — Lew §7.2 Signless Brouwer Disproof (imports sibling modules census.py, spectral.py)
python3 -S -B 02-lew-signless-disproof/verification/verify.py

# 03 — Nikiforov A_alpha Nordhaus–Gaddum Degree-Variance Bound
python3 -I -S 03-nikiforov-aalpha-variance/verify_net.py

# 04 — Distance-Laplacian Brouwer Rank Transition
python3 -I -S 04-distance-laplacian-brouwer/verify_spectral.py

# 05 — Distance Signless Laplacian Rank Transitions
python3 -I -S 05-distance-signless-laplacian/verify_fusion_spectral.py

# 06 — Duval–Reiner Minimum Vertex Counts (dims 2–4)
python3 -I -S 06-duval-reiner-min-vertices/verify_duval_reiner.py

# 07 — Eighth-Order Steklov Spectral Gap on Perturbed Annuli (Python + Lean 4.33.1)
python3 -I -S 07-steklov-annulus-eighth-order/verify_pde.py
lean +leanprover/lean4:v4.33.1 -j2 -DwarningAsError=true 07-steklov-annulus-eighth-order/AnnulusGap.lean

# 08 — Distance A_alpha Rank-Transition Universality & Monotone Nesting (Python + Lean 4.33.1)
python3 -I -S 08-distance-aalpha-universality/verify_distance_aalpha.py
python3 -I -S 08-distance-aalpha-universality/verify_distance_aalpha.py --mutate
```

### Optional C++17 Twin Checks (Papers 01 & 02)

Papers `01` and `02` also include independent C++17 verifiers compiled with `-fsanitize=undefined` and compared byte-for-byte against the Python certificates:

```sh
01-cazenave-643/verification/check.sh
02-lew-signless-disproof/verification/verify.sh
```

## Repository Layout

- `01-cazenave-643/` — `main.tex`, `main.pdf`, `verification/` (`verify.py`, `verify.cpp`, `check.sh`, `receipt.txt`, `summary.md`, `CAZENAVE_SEC7_REPORT.md`)
- `02-lew-signless-disproof/` — `main.tex`, `main.pdf`, `verification/` (`verify.py`, `verify.cpp`, `verify.sh`, `census.py`, `spectral.py`, `receipt.txt`, `summary.md`, `SIGNLESS_R2_REPORT.md`)
- `03-nikiforov-aalpha-variance/` — `paper.tex`, `paper.pdf`, `verify_net.py`, `VERIFY.md`, `README.md`
- `04-distance-laplacian-brouwer/` — `paper.tex`, `paper.pdf`, `verify_spectral.py`, `VERIFY.md`, `README.md`
- `05-distance-signless-laplacian/` — `paper.tex`, `paper.pdf`, `verify_fusion_spectral.py`, `VERIFY.md`, `README.md`
- `06-duval-reiner-min-vertices/` — `paper.tex`, `paper.pdf`, `verify_duval_reiner.py`, `VERIFY.md`, `README.md`
- `07-steklov-annulus-eighth-order/` — `paper.tex`, `paper.pdf`, `verify_pde.py`, `AnnulusGap.lean`, `VERIFY.md`, `README.md`
- `08-distance-aalpha-universality/` — `paper.tex`, `paper.pdf`, `verify_distance_aalpha.py`, `Challenge/Basic.lean`, `LEAN_AXIOMS.txt`, `DISTANCE_AALPHA_REPORT.md`, `VERIFY.md`, `README.md`
- `verify_all.sh` — top-level runner for all 8 Python `-I -S` certificates + negative control (plus optional Lean 4 check)

---

## Quick Facts & Verification

| Field | Value |
|---|---|
| **MSC2020** | `05C50` (Graphs and linear algebra), `05E45` (Simplicial complexes), `05C12` (Distance in graphs), `35P15` (PDE eigenvalue estimates), `68V20` (Formalization of mathematics) |
| **Scope of Collection** | 8 Zenodo-archived manuscripts: Cazenave `#643` Randić–spectral bound (`01`), Lew §7.2 signless higher-dimensional Brouwer disproof (`02`), Nikiforov $A_\alpha$ Nordhaus–Gaddum variance bound (`03`), distance-Laplacian and distance signless Laplacian Brouwer rank transitions (`04–05`), Duval–Reiner minimum vertex counts in dims 2–4 (`06`), eighth-order Steklov spectral gap on perturbed annuli (`07`), and distance $A_\alpha$ rank-transition universality (`08`) |
| **Scope Boundaries** | Papers `01–07` are complete resolutions on their stated domains; paper `08` holds for all $\alpha \in (0,1)$ modulo the explicit $bn^2/4$ discretization bound stated in the manuscript |
| **Formal & Exact Verification** | Isolated stdlib `python3 -I -S` exact-arithmetic verifiers across all 8 papers, dual UBSan C++17 verifiers (`01–02`), and Lean 4.33.1 formalizations (`07–08`, `-DwarningAsError=true`, `0 sorry`, standard axioms `{propext, Classical.choice, Quot.sound}`) |
| **One-Command Check** | `./verify_all.sh` |

---

## For Mathematicians & Referees — Independent Validation

Independent verification, certificate audits, and counterexample reports are welcomed.

- **Report issues or counterexamples:** Open a [GitHub Issue](https://github.com/BeaconLight-Research/spectral-graph-and-simplicial-theorems/issues) or email **Drew Garman** at `dru@drewgarman.dev`.
- **2027 Lean 4 Preprints Hub:** [BeaconLight-Research/beaconlight-lean4-preprints-2027](https://github.com/BeaconLight-Research/beaconlight-lean4-preprints-2027)
- **Sibling Mathematical Repositories:**
  - [idirectships/solved-conjectures](https://github.com/idirectships/solved-conjectures) — Archival monorepo across 51 open-problem bundles
  - [BeaconLight-Research/alan-lew-conjecture-1-5](https://github.com/BeaconLight-Research/alan-lew-conjecture-1-5) — Alan Lew's Conjecture 1.5 (Lean 4.33.1 + 12 exact certificates)
  - [BeaconLight-Research/erdos-170-19-610-certified-proofs](https://github.com/BeaconLight-Research/erdos-170-19-610-certified-proofs) — Open Erdős problems (`#128`, `#170`, `#19`, `#610`)
  - [BeaconLight-Research/general-relativity-black-hole-theorems](https://github.com/BeaconLight-Research/general-relativity-black-hole-theorems) — 15 black-hole theorems in mathematical general relativity
  - [BeaconLight-Research/quantum-mub10-ame84-and-borsuk4](https://github.com/BeaconLight-Research/quantum-mub10-ame84-and-borsuk4) — Discrete geometry (Borsuk $d=4,5,6$), quantum information (`AME(8,4)`, $\mathbb{C}^{10}$ MUBs), and $\mathrm{CAT}(0)$ tensor rank
