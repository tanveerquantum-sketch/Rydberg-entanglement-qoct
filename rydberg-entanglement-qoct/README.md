# Rydberg Entanglement via Quantum Optimal Control

[![arXiv](https://img.shields.io/badge/arXiv-2604.12361-b31b1b.svg)](https://arxiv.org/abs/2604.12361)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![MATLAB](https://img.shields.io/badge/MATLAB-R2019b%2B-orange.svg)](https://www.mathworks.com/products/matlab.html)
[![Python](https://img.shields.io/badge/Python-3.9%2B-blue.svg)](https://www.python.org/)
[![QuTiP](https://img.shields.io/badge/QuTiP-4.7%2B-4f9e77.svg)](https://qutip.org/)

Public numerical demonstrations accompanying the preprint
**"Optimal and robust generation of entanglement between two
Rydberg atoms via constrained ultrafast quantum control"**,
[arXiv:2604.12361](https://arxiv.org/abs/2604.12361).

The repository provides a MATLAB implementation of the forward
entangling dynamics in the effective three-level Rydberg ladder of
two Rb-87 atoms, together with a Python/QuTiP notebook that
reproduces the same physics in an open-source stack and
cross-validates the two implementations.

> **Author.** Tanveer Ahmad — M.S. in Physics (Quantum Optimal
> Control and Ultrafast Quantum Optics), Central South University
> (CSU), Changsha, China.
> Contact: [tanveerahmad@qq.com](mailto:tanveerahmad@qq.com).

---

## At a glance

- **Physical system:** two Rb-87 atoms in a symmetric Rydberg-blockade
  ladder $\{|gg\rangle,\,(|gr\rangle+|rg\rangle)/\sqrt{2},\,|rr\rangle\}$.
- **Target state:** the collective Rydberg excitation
  $(|gr\rangle+|rg\rangle)/\sqrt{2}$, a Bell-like state in the
  two-qubit logical subspace.
- **Methods demonstrated here:** exact unitary propagation by
  matrix exponentiation; closed-form rotating-frame analytics;
  cross-platform validation (MATLAB ↔ Python/QuTiP).
- **Scope:** forward dynamics only. The constrained D-MORPH
  optimisation pipeline used in the preprint is kept separate;
  see [Scope](#scope-of-this-repository) below.

---

## Physical system

Two Rb-87 atoms prepared at a fixed separation experience a
dipole-dipole shift $V_{\mathrm{dd}}$ on their doubly-excited
Rydberg state $|rr\rangle$. In the symmetric two-atom subspace this
reduces to an effective three-level ladder

$$
|g\rangle = |gg\rangle,\qquad
|s\rangle = \frac{|gr\rangle + |rg\rangle}{\sqrt{2}},\qquad
|e\rangle = |rr\rangle,
$$

with transition matrix elements on the $|g\rangle$-$|s\rangle$ and
$|s\rangle$-$|e\rangle$ legs enhanced by $\sqrt{2}$ relative to
the single-atom value. The target state $|s\rangle$ is a
collective symmetric Rydberg excitation — a Bell-like state in
the logical $\{|gg\rangle,|gr\rangle,|rg\rangle,|rr\rangle\}$
subspace of the two-qubit register. The blockade mechanism that
enables this reduction is described in
[[1](#ref1)–[3](#ref3),[6](#ref6)].

### Physical parameters (Rb-87)

| Quantity | Symbol | Value | Source |
|---|---|---|---|
| $\|g\rangle$-$\|s\rangle$ transition frequency | $\omega_0$ | 12578.95 cm<sup>-1</sup> | [[7](#ref7)] |
| Single-atom transition dipole | $\mu$ | 7.61 D | [[7](#ref7)] |
| Collective dipole (enhanced) | $\mu_d$ | $\sqrt{2}\,\mu$ | [[1](#ref1)] |
| Blockade (dipole-dipole) shift | $V_{\mathrm{dd}}$ | 12.35 cm<sup>-1</sup> | [[7](#ref7)] |

All calculations use atomic units.

---

## Demonstrations

Each script in [`matlab/`](matlab/) is self-contained and reproduces
one figure in [`figures/`](figures/). The Python notebook in
[`python/`](python/) reimplements Demo 1 in QuTiP [[14](#ref14)] for
cross-validation.

| # | File | What it shows |
|---|---|---|
| **1** | [`matlab/demo1_gaussian_pulse_dynamics.m`](matlab/demo1_gaussian_pulse_dynamics.m) | Population dynamics under a Gaussian $\pi$-pulse at $\tau = 100$ fs; leakage to $\|e\rangle$ when the pulse bandwidth approaches $V_{\mathrm{dd}}$. |
| **2** | [`matlab/demo2_analytical_vs_numerical.m`](matlab/demo2_analytical_vs_numerical.m) | Comparison of full 3-level numerics (3LN), rotating-frame 3-level analytics (3LA), and two-level analytics (2LA) at $\tau \in \{100,\,250,\,400\}$ fs; quantifies when reduced models fail. |
| **3** | [`python/rydberg_qutip_demo.ipynb`](python/rydberg_qutip_demo.ipynb) | QuTiP reimplementation of Demo 1 in the open-source Python stack, with direct cross-validation against the MATLAB result (agreement better than $3\times10^{-4}$). |

### Figure 1 — Demo 1 output

![Demo 1: Gaussian pulse dynamics](figures/demo1_gaussian_pulse_dynamics.png)

A Gaussian carrier-envelope pulse of area $\pi$ on the $|g\rangle$-$|s\rangle$
leg drives the system initialised in $|g\rangle = |gg\rangle$. At
$\tau = 100$ fs the pulse bandwidth is comparable to
$V_{\mathrm{dd}}$, the blockade is incomplete, and a substantial
population ($\sim 0.55$) leaks into the doubly-excited Rydberg state
$|e\rangle = |rr\rangle$. The target-state fidelity is limited to
$\approx 0.41$. This motivates the constrained optimal-control
problem addressed in the preprint.

### Figure 2 — Demo 2 output

![Demo 2: Analytical vs numerical comparison](figures/demo2_analytical_vs_numerical.png)

Three models of $P_s(t)$ compared across $\tau \in \{100,\,250,\,400\}$ fs:

- **3LN** — full three-level numerical TDSE solution (ground truth).
- **3LA** — three-level analytical solution in the rotating frame,
  using the accumulated coupling angles $\theta_{sg}(t)$ and
  $\theta_{es}(t)$.
- **2LA** — two-level analytical result, obtained by projecting
  3LA onto the $\{|g\rangle,\,|s\rangle\}$ subspace (i.e.,
  assuming a perfect blockade).

At $\tau = 100$ fs the 2-level approximation is quantitatively
wrong ($P_s^{\mathrm{2LA}} \approx 0.94$ vs.
$P_s^{\mathrm{3LN}} \approx 0.41$), while the 3-level analytics
agree with the numerics. As $\tau$ increases the pulse bandwidth
$\Delta\omega \sim 1/\tau$ falls below $V_{\mathrm{dd}}$, the
blockade becomes effective, and all three models converge. This
demonstration delineates the pulse-duration regime in which a
two-level model is trustworthy and the regime in which the full
three-level treatment is mandatory.

### Demo 3 — Cross-platform reimplementation in QuTiP

The notebook
[`python/rydberg_qutip_demo.ipynb`](python/rydberg_qutip_demo.ipynb)
reimplements Demo 1 in the open-source Python/QuTiP stack
[[14](#ref14)] and cross-validates it against the MATLAB reference.
Using an independent ODE solver (QuTiP's `sesolve`, based on
SciPy's adaptive `zvode` integrator), the final populations agree
with the MATLAB fixed-step matrix-exponentiation result to better
than $3\times10^{-4}$ in each component. The notebook ships
**pre-executed**, so its figures render directly on GitHub.

---

## Scope of this repository

This repository is a **public demonstration layer**. It covers the
forward physics — Hamiltonian construction, unitary propagation by
matrix exponentiation, and analytical reductions in the
rotating-frame limit.

The **constrained D-MORPH optimisation pipeline** of the preprint —
including the simultaneous pulse-area, fluence, and spectral-area
equality constraints implemented through the
$\Gamma$-matrix projection of [[8](#ref8), [9](#ref9)] — is kept
separate from this public layer and is available for academic use
upon reasonable request. The same applies to the noise-sensitivity
analyses reported in the preprint.

See [arXiv:2604.12361](https://arxiv.org/abs/2604.12361) for the
complete theoretical and numerical treatment.

---

## Installation and usage

### MATLAB

Requires MATLAB R2019b or later. No toolboxes beyond the base
installation. From the repository root:

```matlab
cd matlab
demo1_gaussian_pulse_dynamics   % -> figures/demo1_gaussian_pulse_dynamics.png
demo2_analytical_vs_numerical   % -> figures/demo2_analytical_vs_numerical.png
```

Each script writes its figure to [`figures/`](figures/) at 300 dpi.

### Python / QuTiP

Requires Python $\geq$ 3.9. Dependencies are pinned in
[`python/requirements.txt`](python/requirements.txt):

```bash
pip install -r python/requirements.txt
jupyter notebook python/rydberg_qutip_demo.ipynb
```

The notebook ships **pre-executed** with all outputs rendered, so
it can be read directly on GitHub without installing anything.

---

## Repository layout

```
rydberg-entanglement-qoct/
├── README.md
├── LICENSE
├── CITATION.cff
├── references.bib
├── matlab/
│   ├── physical_parameters.m
│   ├── demo1_gaussian_pulse_dynamics.m
│   └── demo2_analytical_vs_numerical.m
├── python/
│   ├── requirements.txt
│   └── rydberg_qutip_demo.ipynb
├── figures/
│   ├── demo1_gaussian_pulse_dynamics.png
│   └── demo2_analytical_vs_numerical.png
└── docs/
    └── notes.md
```

---

## How to cite

If this code contributes to academic work, please cite the
accompanying preprint. A [`CITATION.cff`](CITATION.cff) file is
included in the repository root; GitHub renders a "Cite this
repository" shortcut next to the repo header automatically.

**BibTeX:**

```bibtex
@misc{Ahmad2026Rydberg,
  author        = {Ahmad, Tanveer},
  title         = {{Optimal and robust generation of entanglement
                   between two Rydberg atoms via constrained
                   ultrafast quantum control}},
  year          = {2026},
  eprint        = {2604.12361},
  archivePrefix = {arXiv},
  primaryClass  = {quant-ph},
  url           = {https://arxiv.org/abs/2604.12361}
}
```

---

## Acknowledgments

This work was carried out at the Department of Physics, Central
South University. The author thanks Prof. Chuan-Cun Shu and the
members of the Ultrafast Quantum Control group for guidance and
discussions during the preparation of the manuscript.

---

## References

<a id="ref1"></a>[1] D. Jaksch, J. I. Cirac, P. Zoller, S. L. Rolston,
R. Côté, and M. D. Lukin, *Fast quantum gates for neutral atoms*,
Phys. Rev. Lett. **85**, 2208 (2000).

<a id="ref2"></a>[2] M. D. Lukin, M. Fleischhauer, R. Côté, L. M. Duan,
D. Jaksch, J. I. Cirac, and P. Zoller, *Dipole blockade and quantum
information processing in mesoscopic atomic ensembles*,
Phys. Rev. Lett. **87**, 037901 (2001).

<a id="ref3"></a>[3] M. Saffman, T. G. Walker, and K. Mølmer,
*Quantum information with Rydberg atoms*, Rev. Mod. Phys. **82**,
2313 (2010).

<a id="ref4"></a>[4] E. Urban, T. A. Johnson, T. Henage, L. Isenhower,
D. D. Yavuz, T. G. Walker, and M. Saffman, *Observation of Rydberg
blockade between two atoms*, Nat. Phys. **5**, 110 (2009).

<a id="ref5"></a>[5] A. Gaëtan, Y. Miroshnychenko, T. Wilk, A. Chotia,
M. Viteau, D. Comparat, P. Pillet, A. Browaeys, and P. Grangier,
*Observation of collective excitation of two individual atoms in
the Rydberg blockade regime*, Nat. Phys. **5**, 115 (2009).

<a id="ref6"></a>[6] T. Wilk, A. Gaëtan, C. Evellin, J. Wolters,
Y. Miroshnychenko, P. Grangier, and A. Browaeys, *Entanglement of
two individual neutral atoms using Rydberg blockade*,
Phys. Rev. Lett. **104**, 010502 (2010).

<a id="ref7"></a>[7] X.-F. Guo, C.-C. Shu, D. Dong, and F. Nori,
*Optimal and robust generation of entanglement between two atoms
via coherent excitation of Rydberg states*,
Phys. Rev. A **100**, 023409 (2019).

<a id="ref8"></a>[8] D. M. Rothman, T.-S. Ho, and H. Rabitz,
*Observable-preserving control of quantum dynamics over a family
of related systems*, Phys. Rev. A **72**, 023416 (2005).

<a id="ref9"></a>[9] C.-C. Shu, T.-S. Ho, X. Xing, and H. Rabitz,
*Frequency domain quantum optimal control under multiple
constraints*, Phys. Rev. A **93**, 033417 (2016).

<a id="ref10"></a>[10] N. Khaneja, T. Reiss, C. Kehlet,
T. Schulte-Herbrüggen, and S. J. Glaser, *Optimal control of
coupled spin dynamics: design of NMR pulse sequences by gradient
ascent algorithms*, J. Magn. Reson. **172**, 296 (2005).

<a id="ref11"></a>[11] S. J. Glaser *et al.*, *Training Schrödinger's
cat: quantum optimal control*, Eur. Phys. J. D **69**, 279 (2015).

<a id="ref12"></a>[12] C. P. Koch *et al.*, *Quantum optimal control
in quantum technologies. Strategic report on current status,
visions and goals for research in Europe*, EPJ Quantum Technol.
**9**, 19 (2022).

<a id="ref13"></a>[13] H. Levine, A. Keesling, G. Semeghini, A. Omran,
T. T. Wang, S. Ebadi, H. Bernien, M. Greiner, V. Vuletić, H. Pichler,
and M. D. Lukin, *Parallel implementation of high-fidelity
multiqubit gates with neutral atoms*, Phys. Rev. Lett. **123**,
170503 (2019).

<a id="ref14"></a>[14] J. R. Johansson, P. D. Nation, and F. Nori,
*QuTiP 2: A Python framework for the dynamics of open quantum
systems*, Comput. Phys. Commun. **184**, 1234 (2013).

<a id="ref15"></a>[15] A. M. Weiner, *Femtosecond pulse shaping using
spatial light modulators*, Rev. Sci. Instrum. **71**, 1929 (2000).

<a id="ref16"></a>[16] L. Henriet, L. Beguin, A. Signoles, T. Lahaye,
A. Browaeys, G.-O. Reymond, and C. Jurczak, *Quantum computing
with neutral atoms*, Quantum **4**, 327 (2020).

<a id="ref17"></a>[17] A. Browaeys and T. Lahaye, *Many-body physics
with individually controlled Rydberg atoms*, Nat. Phys. **16**,
132 (2020).

<a id="ref18"></a>[18] S. J. Evered, D. Bluvstein, M. Kalinowski,
S. Ebadi, T. Manovitz, H. Zhou, S. H. Li, A. A. Geim, T. T. Wang,
N. Maskara *et al.*, *High-fidelity parallel entangling gates on a
neutral-atom quantum computer*, Nature **622**, 268 (2023).

---

## License

Released under the [MIT License](LICENSE). The code may be used,
modified, and redistributed freely, provided attribution is
preserved. If used in academic work, please cite the preprint (see
[How to cite](#how-to-cite) above).
