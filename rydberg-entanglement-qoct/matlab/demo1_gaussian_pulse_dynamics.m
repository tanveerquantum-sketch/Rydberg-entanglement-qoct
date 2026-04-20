%% demo1_gaussian_pulse_dynamics.m
%
%   Demo 1 — Gaussian pulse population dynamics in the effective
%            three-level Rydberg ladder of two Rb-87 atoms.
%
%   What this script does
%   ---------------------
%   Solves the time-dependent Schroedinger equation for the effective
%   three-level ladder |g>, |s>, |e> driven by a single Gaussian pulse
%   with carrier frequency omega_{sg} and FWHM-scaled duration tau.
%   The propagation uses exact matrix exponentiation of the full
%   time-dependent Hamiltonian at each time step (no rotating-wave
%   approximation).
%
%   Output figure
%   -------------
%   1. The driving pulse epsilon(t).
%   2. The populations P_g(t), P_s(t), P_e(t) during the pulse.
%
%   Physical model
%   --------------
%   H(t) = H_0 - mu_d * MUD * epsilon(t),
%
%   with H_0, MUD and all material parameters defined in
%   physical_parameters.m. The initial state is |g> = |gg>. The
%   target state is the symmetric collective excitation
%   |s> = (|gr> + |rg>)/sqrt(2) — a Bell-like state in the two-atom
%   logical subspace under Rydberg blockade.
%
%   References
%   ----------
%   [1] Guo, Shu, Dong et al., Phys. Rev. A 100, 023409 (2019).
%   [2] Saffman, Walker, Moelmer, Rev. Mod. Phys. 82, 2313 (2010).
%   [3] Jaksch et al., Phys. Rev. Lett. 85, 2208 (2000).
%
%   Author:       Tanveer Ahmad
%                 M.S. in Physics, Central South University, China
%                 Contact: tanveerahmad@qq.com
%   Repository:   rydberg-entanglement-qoct  (public demonstrations)
%   Preprint:     arXiv:2604.12361
% -----------------------------------------------------------------

clear; clc; close all;

%% 1. Load physical parameters
p = physical_parameters();

%% 2. Time grid and pulse definition
tau = 100 * p.femto;        % pulse duration, 100 fs in a.u.
Nt  = 1e4;                  % number of time steps
t   = linspace(-4*tau, 4*tau, Nt);
dt  = t(2) - t(1);

% Gaussian envelope carrier-pulse with area = pi on the |g>-|s> leg.
epsilon       = sqrt(pi/2)./(p.mud*tau) .* exp(-t.^2./(2*tau.^2)) .* cos(p.omega_sg .* t);
epsilon(1)    = 0;
epsilon(end)  = 0;

%% 3. Time propagation via matrix exponentiation
%    |psi(t_{j+1})> = expm(-i * H(t_{j+1}) * dt) * |psi(t_j)>
psi      = zeros(3, Nt);
psi(:,1) = p.g;
P        = zeros(3, Nt);
P(1,1)   = 1;

for j = 2:Nt
    Hj         = p.H0 - p.mud * p.MUD * epsilon(j);
    U_step     = expm(-1i * Hj * dt);
    psi(:,j)   = U_step * psi(:,j-1);
    P(1,j)     = abs(psi(1,j))^2;   % P_g
    P(2,j)     = abs(psi(2,j))^2;   % P_s
    P(3,j)     = abs(psi(3,j))^2;   % P_e
end

F_final = P(2, end);
fprintf('Final target-state population P_s(t_f) = %.6f\n', F_final);

%% 4. Plotting
fig = figure('Color', 'w', 'Position', [100 100 900 600]);

subplot(2,1,1);
plot(t/p.femto, epsilon, 'LineWidth', 1.4, 'Color', [0.1 0.3 0.7]);
xlabel('$t$ (fs)', 'Interpreter', 'latex', 'FontSize', 12);
ylabel('$\varepsilon(t)$ (a.u.)', 'Interpreter', 'latex', 'FontSize', 12);
title('Gaussian driving pulse', 'FontSize', 13);
grid on; box on;
set(gca, 'FontSize', 11);

subplot(2,1,2);
plot(t/p.femto, P(1,:), 'k-',  'LineWidth', 1.8); hold on;
plot(t/p.femto, P(2,:), 'b-',  'LineWidth', 1.8);
plot(t/p.femto, P(3,:), 'r-',  'LineWidth', 1.8);
hold off;
xlabel('$t$ (fs)', 'Interpreter', 'latex', 'FontSize', 12);
ylabel('Population', 'Interpreter', 'latex', 'FontSize', 12);
legend({'$P_g(t)$', '$P_s(t)$', '$P_e(t)$'}, ...
       'Interpreter', 'latex', 'Location', 'best', 'FontSize', 11);
title(sprintf('Population dynamics, \\tau = %d fs', round(tau/p.femto)), ...
      'FontSize', 13);
grid on; box on;
ylim([-0.05 1.05]);
set(gca, 'FontSize', 11);

% Save a publication-quality PNG into ../figures/
outdir = fullfile(fileparts(mfilename('fullpath')), '..', 'figures');
if ~exist(outdir, 'dir'); mkdir(outdir); end
print(fig, fullfile(outdir, 'demo1_gaussian_pulse_dynamics.png'), ...
      '-dpng', '-r300');
