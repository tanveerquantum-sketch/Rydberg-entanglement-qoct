function p = physical_parameters()
% PHYSICAL_PARAMETERS  Rb-87 Rydberg-pair parameters for the effective
% three-level ladder used throughout this repository.
%
% The two-atom symmetric subspace of Rb-87 prepared in a Rydberg-blockade
% regime reduces to an effective three-level ladder,
%
%     |g> = |gg>,  |s> = (|gr> + |rg>)/sqrt(2),  |e> = |rr>,
%
% with transition matrix elements enhanced by a factor of sqrt(2) on the
% |g>-|s> and |s>-|e> legs. Parameters below follow Guo et al.,
% Phys. Rev. A 100, 023409 (2019).
%
% Usage:
%   p = physical_parameters();
%   H0 = p.H0;  MUD = p.MUD;  omega_sg = p.omega_sg;
%
% All quantities are returned in atomic units (a.u.) unless noted.
%
% Author:       Tanveer Ahmad
%               M.S. in Physics, Central South University, China
%               Contact: tanveerahmad@qq.com
% Repository:   rydberg-entanglement-qoct  (public demonstrations)
% Preprint:     arXiv:2604.12361

% ---------------- unit conversions (SI -> a.u.) -----------------------
p.ev2au   = 0.0367490335;     % 1 eV              -> Hartree
p.cm2au   = 4.5554927e-6;     % 1 cm^-1           -> Hartree
p.femto   = 41.341276;        % 1 fs              -> a.u. of time
p.deby2au = 0.3935;           % 1 Debye           -> a.u. of dipole moment

% ---------------- physical constants for the system -------------------
% Transition frequency between |g> and |s| in the effective ladder.
p.omega0_cm = 12578.95;                      % cm^-1
p.omega0    = p.omega0_cm * p.cm2au;         % a.u.

% Single-atom transition dipole moment (Rb-87, 5S -> nP-type Rydberg).
% The collective matrix elements on |g>-|s> and |s>-|e> are enhanced
% by sqrt(2) when moving to the symmetric two-atom basis.
p.mu_single_D = 7.61;                        % Debye
p.mud         = sqrt(2) * p.mu_single_D * p.deby2au;   % a.u.

% Nearest-neighbour dipole-dipole (blockade) shift on |e> = |rr>.
p.Vdd_cm = 12.35;                            % cm^-1
p.Vdd    = p.Vdd_cm * p.cm2au;               % a.u.

% ---------------- effective-ladder Hamiltonian ------------------------
% Choosing an energy reference in which  E_g = -omega_0/2,
% E_s = V_dd,  E_e = +omega_0/2.
p.Eg = -p.omega0/2;
p.Es =  p.Vdd;
p.Ee =  p.omega0/2;

% Transition frequencies (a.u.).
p.omega_sg =  p.Es - p.Eg;
p.omega_gs = -p.omega_sg;
p.omega_es =  p.Ee - p.Es;
p.omega_se = -p.omega_es;

% Basis states and field-free Hamiltonian in the effective ladder.
p.g = [1;0;0];
p.s = [0;1;0];
p.e = [0;0;1];
p.H0 = p.Eg*(p.g*p.g') + p.Es*(p.s*p.s') + p.Ee*(p.e*p.e');

% Dipole coupling matrix for the ladder (|g>-|s| and |s|-|e> couplings,
% normalised by mu_d so that the interaction term is -mu_d * MUD * eps(t)).
p.MUD = [0 1 0;
         1 0 1;
         0 1 0];

% Target entangled state used in the demonstrations.
% In this basis, |s> = (|gr> + |rg>)/sqrt(2) is the collective
% symmetric Rydberg excitation (a Bell-like state in the
% logical {|gg>, |gr>, |rg>, |rr>} subspace).
p.target_state = p.s;
end
