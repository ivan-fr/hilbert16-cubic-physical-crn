# Nine Certified Limit Cycles in a Globally Dissipative Trimolecular Mass-Action Chemical Reaction Network (`M(3) >= 9`, `S(3) >= 9`)

[![CI](https://github.com/ivan-fr/hilbert16-cubic-physical-crn/actions/workflows/ci.yml/badge.svg)](https://github.com/ivan-fr/hilbert16-cubic-physical-crn/actions/workflows/ci.yml)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24984281.svg)](https://doi.org/10.5281/zenodo.24984281)
[![HexagonMath](https://img.shields.io/badge/HexagonMath-2612.00834-purple.svg)](https://hexagonmath.org/2612.00834)
[![Preprint PDF](https://img.shields.io/badge/Preprint-PDF-blue.svg)](paper/main.pdf)

**Author:** Ivan Besevic (Independent Researcher, ORCID: [0009-0004-4124-1465](https://orcid.org/0009-0004-4124-1465))  
**Archive & Preprint:** Zenodo [`10.5281/zenodo.24984281`](https://zenodo.org/records/24984281) (Concept DOI [`10.5281/zenodo.24984280`](https://doi.org/10.5281/zenodo.24984280)) | HexagonMath [`hexagon:2612.00834`](https://hexagonmath.org/2612.00834) | [paper/main.pdf](paper/main.pdf)  
**Acknowledgments:** Developed with research, formalization, and verification assistance from **Google Gemini Neon**.

---

## Main Result

We construct and **triple-certify** an explicit two-species, **15-reaction** mass-action Chemical Reaction Network (CRN) in which **every elementary reaction is strictly trimolecular** — both reactant molecularity $\le 3$ and product molecularity $\le 3$ (strict class $M(3)$ of Craciun & Erban, *J. Math. Biol.* 2025) — with strictly positive exact rational rate constants (dynamic range only **$372.21\times$**), **global dissipativity** proved via an explicit Sum-of-Squares (SOS) quadratic Lyapunov trapping region ($X^2 + Y^2 \le 85^2$), and **9 strictly hyperbolic, minimal-period, pairwise-disjoint limit cycles strictly inside the positive concentration orthant $\mathbb{R}_{>0}^2$** ($X \ge 0.954$, $Y \ge 0.938$):

| Quantity | Standing World Record (Craciun & Erban, *J. Math. Biol.* 2025) | This Work (Triple-Certified) | Improvement |
| --- | --- | --- | --- |
| **$M(3)$** (reactant & product mol. $\le 3$) | $\ge 3$ | **$\ge 9$** | **$3\times$ (+6 cycles)** |
| **$S(3)$** (third-order cubic mass-action CRN) | $\ge 6$ | **$\ge 9$** | **$+50\%$ (+3 cycles)** |
| **$H_{\mathrm{CRN}}^{\mathrm{diss}}(3)$** (globally dissipative $M(3)$) | $\ge 3$ | **$\ge 9$** (exact $R_* = 85$ SOS disk) | **$3\times$** |

We also prove an **exact Affine Poincare-Equator Obstruction Theorem** (`affine_equator_hars_toth_obstruction` and `no_affine_hars_toth_of_definite_G4` in Lean 4): under any invertible affine map $M = A^{-1} = [v_1, v_2]$, the transformed cubic cross-effect coefficients satisfy
$$\tilde{p}_{0,3}\tilde{q}_{3,0} = -\frac{G_4(v_1)G_4(v_2)}{(\det M)^2}.$$
Hence no invertible affine coordinate change of any planar cubic with sign-definite equator form $G_4$ — including the unconstrained 16-cycle record [`ivan-fr/hilbert16-cubic-16`](https://github.com/ivan-fr/hilbert16-cubic-16) ($H(3) \ge 16$, where $G_4 > 0$ everywhere) — can ever satisfy the Hars–Toth mass-action realizability condition.

---

## The 15 Elementary Strictly Trimolecular `M(3)` Reactions

Every reaction satisfies $\alpha_r + \beta_r \le 3$, $\alpha'_r + \beta'_r \le 3$, and $k_r \in \mathbb{Q}_{>0}$ (exact numerators/denominators in [`data/witness_crn.json`](data/witness_crn.json)):

| ID | Reaction | React Mol | Prod Mol | Rate $k_r$ (approx.) |
| --- | --- | :---: | :---: | ---: |
| `R01` | $\varnothing \to X$ | 0 | 1 | `0.0312500000` ($= 1/32$) |
| `R02` | $X \to Y$ | 1 | 1 | `1.3430448235` |
| `R03` | $X \to \varnothing$ | 1 | 0 | `4.9811641375` |
| `R04` | $Y \to \varnothing$ | 1 | 0 | `11.6314092458` |
| `R05` | $2X \to 3X$ | 2 | 3 | `7.4128831995` |
| `R06` | $2X \to 2X + Y$ | 2 | 3 | `0.1700411060` |
| `R07` | $X + Y \to 2Y$ | 2 | 2 | `1.0650023571` |
| `R08` | $X + Y \to Y$ | 2 | 1 | `0.3184553800` |
| `R09` | $2Y \to 3Y$ | 2 | 3 | `10.9997640751` |
| `R10` | $3X \to 2X$ | 3 | 2 | `1.8743539579` |
| `R11` | $2X + Y \to X + 2Y$ | 3 | 3 | `0.1718527323` |
| `R12` | $X + 2Y \to 2X + Y$ | 3 | 3 | `0.6381001000` |
| `R13` | $X + 2Y \to X + Y$ | 3 | 2 | `0.9280324564` |
| `R14` | $3Y \to X + 2Y$ | 3 | 3 | `0.0974131616` |
| `R15` | $3Y \to 2Y$ | 3 | 2 | `2.1814022475` |

---

## Nine Certified Positive-Orthant Limit Cycles (`5 + 4`)

- **5 nested cycles around repelling focus $F_1 = (1, 71/32)$:** `F1_1 (S)`, `F1_2 (U)`, `F1_3 (S)`, `F1_4 (U)`, `F1_5 (S)`
- **4 nested cycles around repelling focus $F_2 = (31/16, 31/32)$:** `F2_1 (U)`, `F2_2 (S)`, `F2_3 (U)`, `F2_4 (S)`
- **Global strict positive-orthant clearance:** $X_{\mathrm{lo}} \ge 0.954 > 0$, $Y_{\mathrm{lo}} \ge 0.938 > 0$ across every certified 2D Picard–Lindelof tube box of all 9 cycles.
- **Global pairwise 2D disjointness:** all $\binom{9}{2} = 36$ pairs strictly disjoint.

---

## Triple Independent Verification Architecture

All three independent verification engines share the single SHA-256-locked exact rational witness file [`data/witness_crn.json`](data/witness_crn.json) (checksum in [`data/SHA256SUMS`](data/SHA256SUMS)):

1. **Engine 1 — Pure-Kernel Lean 4.36.0 (`lean/`):**
   - [`lean/PhysicalCubicCrn/System.lean`](lean/PhysicalCubicCrn/System.lean): exact degree 3, exact positive equilibria $F_1, F_2$, analytic `HasDerivAt` partials, strictly repelling focus Jacobians.
   - [`lean/PhysicalCubicCrn/HarsTothCRN.lean`](lean/PhysicalCubicCrn/HarsTothCRN.lean): strict $M(3)$ molecularity and rate positivity of all 15 reactions, exact algebraic mass-action ODE identity, Hars–Toth boundary inwardness, exact 3-square SOS global Lyapunov trapping theorem ($\dot{V}(X,Y) < 0$ for $X^2 + Y^2 \ge 85^2$), and the Affine Equator Obstruction Theorem.
   - [`lean/PhysicalCubicCrn/KrawczykBridge.lean`](lean/PhysicalCubicCrn/KrawczykBridge.lean): general-$d$ Krawczyk–Banach existence, uniqueness, and Jacobian regularity theorem.
   - [`lean/CheckAxioms.lean`](lean/CheckAxioms.lean): verifies all 12 master theorems depend strictly on `[propext, Classical.choice, Quot.sound]` (zero `sorry`, zero `native_decide`).

2. **Engine 2 — Independent Julia 1.11 + `Arblib.jl` (FLINT-Arb, `julia/`):**
   ```bash
   (cd data && sha256sum -c SHA256SUMS)
   julia --project=julia -e 'using Pkg; Pkg.instantiate()'
   julia --project=julia julia/scripts/audit_witness.jl data/witness_crn.json
   julia --project=julia julia/scripts/verify_cycle.jl --witness data/witness_crn.json --all
   ```

3. **Engine 3 — Independent Pure-Python `mpmath.iv` (`python/`):**
   ```bash
   (cd data && sha256sum -c SHA256SUMS)
   pip install mpmath
   python3 python/verify_crn_cycles.py data/witness_crn.json --workers 4
   ```

## Paper

The full mathematical paper is in [`paper/main.tex`](paper/main.tex) (pure 7-bit ASCII) with compiled PDF at [`paper/main.pdf`](paper/main.pdf).

## License

MIT License — see [`LICENSE`](LICENSE).
