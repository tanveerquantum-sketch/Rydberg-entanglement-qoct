%% demo2_analytical_vs_numerical.m
%
%   Demo 2 — Validity range of reduced models for Rydberg-blockade
%            entanglement dynamics.
%
%   What this script does
%   ---------------------
%   Compares three models for the population P_s(t) driven by a
%   Gaussian pi-pulse at three pulse durations tau in {100, 250, 400} fs:
%
%     * 3LN — Full three-level numerical solution (ground truth).
%             TDSE solved by exact matrix exponentiation with no
%             rotating-wave approximation.
%
%     * 3LA — Three-level analytical solution in the rotating frame.
%             Uses the accumulated coupling angles
%               theta_sg(t) = int_0^t mu_d * eps(t') * exp( i omega_sg t') dt'
%               theta_es(t) = int_0^t mu_d * eps(t') * exp( i omega_es t') dt'
%             and the closed-form RWA result
%               P_s^{3LA}(t) = | i theta_sg(t) * sin(theta(t))/theta(t) |^2
%             where theta = sqrt(|theta_sg|^2 + |theta_es|^2).
%
%     * 2LA — Pure two-level analytical result, obtained by projecting
%             the 3LA result onto the {|g>,|s>} subspace and
%             renormalising. This is what one would predict by treating
%             the Rydberg blockade as perfectly complete (|e> unoccupied).
%
%   Output
%   ------
%   A single figure with three rows (one per tau), each row showing
%   the three models plotted against time. The comparison identifies
%   the pulse-duration regime in which a two-level description is
%   trustworthy, and the regime in which it is quantitatively wrong.
%
%   Physical interpretation
%   -----------------------
%   The relevant dimensionless parameter is the ratio of pulse
%   bandwidth Delta_omega ~ 1/tau to the blockade shift V_dd. When
%   Delta_omega >= V_dd (short pulses) the pulse spectrally overlaps
%   the doubly-excited Rydberg state |e> = |rr>, the blockade leaks,
%   and the 2-level description fails. When Delta_omega << V_dd (long
%   pulses) the blockade is effective, |e> is spectrally protected,
%   and 2LA, 3LA and 3LN all agree.
%
%   References
%   ----------
%   [1]  Guo, Shu, Dong et al.,  Phys. Rev. A 100, 023409 (2019).
%   [3]  Saffman, Walker, Moelmer, Rev. Mod. Phys. 82, 2313 (2010).
%   [17] Browaeys and Lahaye, Nat. Phys. 16, 132 (2020).
%
%   Author:       Tanveer Ahmad
%                 M.S. in Physics, Central South University, China
%                 Contact: tanveerahmad@qq.com
%   Repository:   rydberg-entanglement-qoct  (public demonstrations)
%   Preprint:     arXiv:2604.12361
% -----------------------------------------------------------------

clear; clc; close all;

p = physical_parameters();

tau_list_fs = [100, 250, 400];
Nt          = 1e4;

fig = figure('Color','w','Position',[80 60 1100 780]);

for row = 1:3
    tau = tau_list_fs(row) * p.femto;
    t   = linspace(-4*tau, 4*tau, Nt);
    dt  = t(2) - t(1);

    % Gaussian pi-pulse on |g>-|s> leg
    epsilon      = sqrt(pi/2)./(p.mud*tau) .* exp(-t.^2./(2*tau.^2)) .* cos(p.omega_sg.*t);
    epsilon(1)   = 0;
    epsilon(end) = 0;

    % ---------- 3LN: full numerics ----------
    psi         = zeros(3, Nt);
    psi(:,1)    = p.g;
    P_3LN       = zeros(1, Nt);
    P_3LN(1)    = 0;
    for j = 2:Nt
        Hj        = p.H0 - p.mud * p.MUD * epsilon(j);
        psi(:,j)  = expm(-1i * Hj * dt) * psi(:,j-1);
        P_3LN(j)  = abs(psi(2,j))^2;
    end

    % ---------- 3LA and 2LA: analytical ----------
    integrand_sg = p.mud .* epsilon .* exp(1i .* p.omega_sg .* t);
    integrand_es = p.mud .* epsilon .* exp(1i .* p.omega_es .* t);
    theta_sg     = cumsum(integrand_sg) * dt;
    theta_es     = cumsum(integrand_es) * dt;
    theta_sg(1)  = 0; theta_es(1) = 0;
    theta        = sqrt(abs(theta_es).^2 + abs(theta_sg).^2);

    % sin(theta)/theta with safe limit at theta -> 0
    sinc_like    = ones(size(theta));
    mask         = theta > 1e-15;
    sinc_like(mask) = sin(theta(mask)) ./ theta(mask);

    P_3LA        = abs(1i .* theta_sg .* sinc_like).^2;

    % P_g in the 3LA model (closed form)
    P_g_num      = abs(theta_es).^2 + abs(theta_sg).^2 .* cos(theta);
    P_g_3LA      = ones(size(theta));
    P_g_3LA(mask) = abs(P_g_num(mask) ./ theta(mask).^2).^2;

    denom        = P_3LA + P_g_3LA;
    P_2LA        = zeros(size(P_3LA));
    mk           = denom > 1e-15;
    P_2LA(mk)    = P_3LA(mk) ./ denom(mk);

    % ---------- plot ----------
    subplot(3, 1, row);
    plot(t/p.femto, P_3LN, 'b-',  'LineWidth', 1.9); hold on;
    plot(t/p.femto, P_3LA, 'r--', 'LineWidth', 1.7);
    plot(t/p.femto, P_2LA, 'k:',  'LineWidth', 1.7);
    hold off;
    grid on; box on;
    ylim([-0.05 1.08]);
    xlim([t(1)/p.femto t(end)/p.femto]);
    xlabel('$t$ (fs)', 'Interpreter', 'latex', 'FontSize', 12);
    ylabel('$P_s(t)$', 'Interpreter', 'latex', 'FontSize', 12);
    title(sprintf('$\\tau = %d$ fs   |   $P_s^{3LN}(t_f) = %.3f$,  $P_s^{3LA}(t_f) = %.3f$,  $P_s^{2LA}(t_f) = %.3f$', ...
                  tau_list_fs(row), P_3LN(end), P_3LA(end), P_2LA(end)), ...
          'Interpreter', 'latex', 'FontSize', 12);
    if row == 1
        legend({'3LN  (numerical, 3-level)', '3LA  (analytical, 3-level)', '2LA  (analytical, 2-level)'}, ...
               'Location', 'southeast', 'FontSize', 10);
    end
    set(gca, 'FontSize', 11);
end

sgtitle('Validity of reduced models vs.\ full 3-level dynamics', ...
        'Interpreter', 'latex', 'FontSize', 14);

% Save a publication-quality PNG
outdir = fullfile(fileparts(mfilename('fullpath')), '..', 'figures');
if ~exist(outdir, 'dir'); mkdir(outdir); end
print(fig, fullfile(outdir, 'demo2_analytical_vs_numerical.png'), '-dpng', '-r300');
