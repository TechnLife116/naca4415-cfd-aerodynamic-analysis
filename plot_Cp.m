clear; clc; close all;

% 1) Fluent .xy dosyalarını oku
[x0,  cp0]  = readFluentXY('Cp_0.xy');
[x8,  cp8]  = readFluentXY('Cp_8.xy');
[x12, cp12] = readFluentXY('Cp_12.xy');
[x22, cp22] = readFluentXY('Cp_22.xy');

% Rapor yorumu için emme piklerini (min Cp) Command Window'a yazdır
fprintf('--- Emme Piki (Suction Peak) Özeti ---\n');
printPeak(0,  x0,  cp0);
printPeak(8,  x8,  cp8);
printPeak(12, x12, cp12);
printPeak(22, x22, cp22);

% Renkler
cBlue   = [0.000, 0.447, 0.741];
cOrange = [0.850, 0.325, 0.098];
cGreen  = [0.133, 0.545, 0.133];
cRed    = [0.800, 0.100, 0.100];

% 2) Grafik 1: Lineer Bölge Karşılaştırması (alpha = 0° vs 8°)
fig1 = figure('Color', 'w', 'Position', [100, 100, 720, 480]);
hold on;
plotCpCurve(x0, cp0, cBlue,   '-',  '\alpha = 0° (C_L = 0.4005)');
plotCpCurve(x8, cp8, cOrange, '--', '\alpha = 8° (C_L = 1.2041)');
yline(0, ':k', 'LineWidth', 0.9, 'HandleVisibility', 'off');
set(gca, 'YDir', 'reverse', 'FontSize', 10);
grid on; box on;
xlim([-0.02, 1.02]);
xlabel('Normalized Chord Position, x/c', 'FontSize', 11, 'FontWeight', 'bold');
ylabel('Pressure Coefficient, C_p', 'FontSize', 11, 'FontWeight', 'bold');
title('Surface C_p Distribution in Linear Regime (\alpha = 0° vs. 8°)', 'FontSize', 12);
legend('Location', 'northeast', 'FontSize', 10);
exportgraphics(fig1, 'Cp_linear_0_8.png', 'Resolution', 300);

% 3) Grafik 2: CL,max Öncesi vs. Sonrası Karşılaştırması (alpha = 12° vs 22°)
fig2 = figure('Color', 'w', 'Position', [850, 100, 720, 480]);
hold on;
plotCpCurve(x12, cp12, cGreen, '-',  '\alpha = 12° (Pre-Stall, C_L = 1.5257)');
plotCpCurve(x22, cp22, cRed,   '--', '\alpha = 22° (Post-Stall, C_L = 1.4017)');
yline(0, ':k', 'LineWidth', 0.9, 'HandleVisibility', 'off');
set(gca, 'YDir', 'reverse', 'FontSize', 10);
grid on; box on;
xlim([-0.02, 1.02]);
xlabel('Normalized Chord Position, x/c', 'FontSize', 11, 'FontWeight', 'bold');
ylabel('Pressure Coefficient, C_p', 'FontSize', 11, 'FontWeight', 'bold');
title('Surface C_p Distribution: Pre-Stall vs. Post-Stall (\alpha = 12° vs. 22°)', 'FontSize', 12);
legend('Location', 'northeast', 'FontSize', 10);
exportgraphics(fig2, 'Cp_stall_12_22.png', 'Resolution', 300);

% ================= Yardımcı Fonksiyonlar =================
function [x_out, cp_out] = readFluentXY(filename)
    fid = fopen(filename, 'r');
    if fid == -1
        error('Dosya bulunamadı: %s', filename);
    end
    x = [];
    cp = [];
    while true
        rawLine = fgetl(fid);
        if ~ischar(rawLine)
            break;
        end
        line = strtrim(rawLine);
        if isempty(line) || startsWith(line, '(') || startsWith(line, ')')
            continue;
        end
        vals = sscanf(line, '%f %f');
        if numel(vals) == 2
            x(end+1, 1)  = vals(1); %#ok<AGROW>
            cp(end+1, 1) = vals(2); %#ok<AGROW>
        end
    end
    fclose(fid);

    if isempty(x)
        error('%s dosyasında veri bulunamadı.', filename);
    end

    % x konumunu 0-1 aralığına (x/c) normalize et
    x = (x - min(x)) / (max(x) - min(x));

    % Paralel çözümdeki parça (partition) geçişlerini NaN ile böl
    x_out  = x;
    cp_out = cp;
    jumps = find(abs(diff(x)) > 0.08);
    if ~isempty(jumps) && numel(jumps) < 20
        for k = numel(jumps):-1:1
            idx = jumps(k);
            x_out  = [x_out(1:idx);  NaN; x_out(idx+1:end)];
            cp_out = [cp_out(1:idx); NaN; cp_out(idx+1:end)];
        end
    end
end

function plotCpCurve(x, cp, color, style, label)
    validDiff = abs(diff(x(~isnan(x))));
    if median(validDiff) > 0.03
        plot(x, cp, '.', 'Color', color, 'MarkerSize', 7, 'DisplayName', label);
    else
        plot(x, cp, style, 'Color', color, 'LineWidth', 1.8, 'DisplayName', label);
    end
end

function printPeak(alpha, x, cp)
    [cp_min, idx] = min(cp);
    fprintf('alpha = %2d deg -> Min Cp = %7.3f  (x/c = %.4f)\n', alpha, cp_min, x(idx));
end