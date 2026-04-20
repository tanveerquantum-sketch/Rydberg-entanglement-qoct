# Physical notes

Brief derivation notes supporting the MATLAB and Python demonstrations
in this repository. These are condensed from the standard
Rydberg-blockade literature (see main `README.md` for references)
and reproduced here for self-containment.

## 1. From two atoms to an effective three-level ladder

Consider two identical neutral atoms, each modeled as a two-level
system $\{|g\rangle_i, |r\rangle_i\}$ with single-atom transition
frequency $\omega_0$ and transition dipole $\mu$. The two-atom
product basis

$$
\{|gg\rangle,\; |gr\rangle,\; |rg\rangle,\; |rr\rangle\}
$$

reduces under the dipole-dipole interaction $V_{\mathrm{dd}}$ on
the doubly-excited state $|rr\rangle$. The interaction commutes
with the permutation operator, so the symmetric/antisymmetric
decomposition

$$
|s\rangle \;=\; \frac{1}{\sqrt{2}}\bigl(|gr\rangle + |rg\rangle\bigr),\qquad
|a\rangle \;=\; \frac{1}{\sqrt{2}}\bigl(|gr\rangle - |rg\rangle\bigr)
$$

decouples from the dynamics when the two atoms experience
identical driving fields. In that case the antisymmetric state
$|a\rangle$ is dark, and the symmetric subspace

$$
\{|g\rangle \equiv |gg\rangle,\;
  |s\rangle,\;
  |e\rangle \equiv |rr\rangle\}
$$

forms a closed effective three-level ladder.

## 2. Enhanced dipole coupling

The light-matter interaction in the dipole approximation is
$H_{\mathrm{int}} = -(\hat{\mu}_1 + \hat{\mu}_2)\,\varepsilon(t)$.
Acting on $|g\rangle = |gg\rangle$ with the transition operator
$\hat{\mu}_1 + \hat{\mu}_2$ produces

$$
(\hat{\mu}_1 + \hat{\mu}_2)\,|gg\rangle
\;=\; \mu\bigl(|rg\rangle + |gr\rangle\bigr)
\;=\; \sqrt{2}\,\mu\,|s\rangle,
$$

so the effective $|g\rangle\!\to\!|s\rangle$ dipole matrix element is

$$
\mu_d \;=\; \langle s | \hat{\mu}_1 + \hat{\mu}_2 | g \rangle
       \;=\; \sqrt{2}\,\mu.
$$

The same enhancement applies to the $|s\rangle\!\to\!|e\rangle$
leg. The dipole coupling matrix in the ladder basis is therefore

$$
\mathrm{MUD} \;=\; \begin{pmatrix} 0 & 1 & 0 \\ 1 & 0 & 1 \\ 0 & 1 & 0 \end{pmatrix},
\qquad
H_{\mathrm{int}}(t) \;=\; -\mu_d\,\mathrm{MUD}\,\varepsilon(t).
$$

## 3. Field-free Hamiltonian

Choosing the energy reference $E_g = -\omega_0/2$, $E_e = +\omega_0/2$,
and noting that the symmetric double excitation is shifted by
$V_{\mathrm{dd}}$ relative to the midpoint:

$$
H_0 \;=\;
\begin{pmatrix}
-\omega_0/2 & 0 & 0 \\
0 & V_{\mathrm{dd}} & 0 \\
0 & 0 & +\omega_0/2
\end{pmatrix}.
$$

With this convention, $\omega_{sg} \equiv E_s - E_g = \omega_0/2 + V_{\mathrm{dd}}$
and $\omega_{es} \equiv E_e - E_s = \omega_0/2 - V_{\mathrm{dd}}$.

## 4. Rotating-frame analytics (used in Demo 2)

In the interaction picture with respect to $H_0$, with the RWA
applied separately to each leg, define the accumulated coupling
angles

$$
\theta_{sg}(t) \;=\; \int_0^t \mu_d\,\varepsilon(t')\,e^{+i\omega_{sg}t'}\,\mathrm{d}t',
\qquad
\theta_{es}(t) \;=\; \int_0^t \mu_d\,\varepsilon(t')\,e^{+i\omega_{es}t'}\,\mathrm{d}t',
$$

and $\theta(t) = \sqrt{|\theta_{sg}|^2 + |\theta_{es}|^2}$. The
target-state population admits the closed form

$$
P_s^{\mathrm{3LA}}(t) \;=\; \bigl|\, i\,\theta_{sg}(t)\,\tfrac{\sin\theta(t)}{\theta(t)}\,\bigr|^{\,2}.
$$

The corresponding ground-state population is

$$
P_g^{\mathrm{3LA}}(t) \;=\; \left| \frac{|\theta_{es}|^2 + |\theta_{sg}|^2\cos\theta}{\theta^2}\right|^{\,2}.
$$

The "2LA" curve in Demo 2 is obtained by projecting 3LA onto the
$\{|g\rangle, |s\rangle\}$ subspace and renormalising:

$$
P_s^{\mathrm{2LA}}(t) \;=\; \frac{P_s^{\mathrm{3LA}}}{P_g^{\mathrm{3LA}} + P_s^{\mathrm{3LA}}}.
$$

This is the prediction one would obtain by assuming a perfect
blockade (i.e. $|e\rangle$ identically unoccupied).

## 5. When is the two-level approximation valid?

The relevant dimensionless parameter is $\Delta\omega/V_{\mathrm{dd}}$,
where $\Delta\omega \sim 1/\tau$ is the pulse bandwidth. When
$\Delta\omega \ll V_{\mathrm{dd}}$, the pulse is spectrally
separated from the $|s\rangle\!\to\!|e\rangle$ transition, the
doubly-excited Rydberg state remains unpopulated, and the 2-level
picture is quantitatively accurate. When $\Delta\omega \sim V_{\mathrm{dd}}$
or larger, the blockade leaks and a three-level treatment is
mandatory. Demo 2 makes this criterion quantitative at
$\tau \in \{100, 250, 400\}$ fs.
