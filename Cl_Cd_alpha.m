clear; clc; close all;

alpha = [0, 8, 12, 16, 20, 22];
Cl    = [0.4005, 1.2041, 1.5257, 1.7036, 1.5513, 1.4017];
Cd    = [0.00953, 0.01534, 0.02276, 0.03914, 0.07896, 0.11719];

% 1) Cl - Alpha Grafiği
fig1 = figure('Color', 'w', 'Position', [100 100 680 460]);
plot(alpha, Cl, '-o', 'LineWidth', 2, 'MarkerSize', 7, ...
    'Color', [0 0.447 0.741], 'MarkerFaceColor', [0 0.447 0.741]);
hold on;
% Cl_max noktasını vurgula
[cl_max, idx] = max(Cl);
plot(alpha(idx), cl_max, 'ro', 'MarkerSize', 9, 'LineWidth', 1.8);
text(alpha(idx)-3.8, cl_max+0.07, sprintf('C_{L,max} = %.3f (\\alpha = %d°)', cl_max, alpha(idx)), ...
    'FontSize', 10, 'FontWeight', 'bold', 'Color', [0.8 0 0]);
grid on;
xlim([-1 24]); ylim([0.2 1.95]);
xlabel('Hücum Açısı, \alpha [°]', 'FontSize', 11, 'FontWeight', 'bold');
ylabel('Taşıma Katsayısı, C_L', 'FontSize', 11, 'FontWeight', 'bold');
title('NACA 4415 - C_L vs \alpha (Re = 6\times10^6, SST k-\omega)', 'FontSize', 12);
exportgraphics(fig1, 'CL_alpha.png', 'Resolution', 300);

% 2) Cd - Alpha Grafiği
fig2 = figure('Color', 'w', 'Position', [800 100 680 460]);
plot(alpha, Cd, '-s', 'LineWidth', 2, 'MarkerSize', 7, ...
    'Color', [0.85 0.325 0.098], 'MarkerFaceColor', [0.85 0.325 0.098]);
grid on;
xlim([-1 24]); ylim([0 0.135]);
xlabel('Hücum Açısı, \alpha [°]', 'FontSize', 11, 'FontWeight', 'bold');
ylabel('Sürükleme Katsayısı, C_D', 'FontSize', 11, 'FontWeight', 'bold');
title('NACA 4415 - C_D vs \alpha (Re = 6\times10^6, SST k-\omega)', 'FontSize', 12);
exportgraphics(fig2, 'CD_alpha.png', 'Resolution', 300);