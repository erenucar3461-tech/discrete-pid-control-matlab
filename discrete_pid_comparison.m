%% Sürekli ve Ayrýk Zamanlý (Sayýsal) PID Kontrolcü Karþýlaþtýrmasý
% Yazar: Eren Uçar
% Açýklama: Ýkinci dereceden bir DC motor hýz kontrol sisteminin sürekli zaman
% (s-domeni) ve farklý örnekleme sürelerindeki (Ts) ayrýk zaman (z-domeni)
% PID performanslarýnýn karþýlaþtýrýlmasý.

clear; clc; close all;

%% 1. Sistem Modeli (DC Motor Hýz Transfer Fonksiyonu)
s = tf('s');
K = 2;          % Motor kazancý
tau = 0.5;      % Mekanik zaman sabiti (saniye)
G_s = K / (tau*s + 1);

%% 2. Sürekli Zaman PID Kontrolcü Tasarýmý
Kp = 4.5;
Ki = 12;
Kd = 0.15;
C_s = pid(Kp, Ki, Kd);

% Kapalý çevrim sürekli sistem (Referans)
T_cont = feedback(C_s * G_s, 1);

%% 3. Ayrýklaþtýrma (Tustin / Bilinear Dönüþümü ile Farklý Örnekleme Süreleri)
Ts1 = 0.01;  % Hýzlý örnekleme (100 Hz - ideal mikrodenetleyici döngüsü)
Ts2 = 0.12;  % Yavaþ örnekleme (8.3 Hz - gecikme ve aþým etkisi)

G_z1 = c2d(G_s, Ts1, 'zoh');
C_z1 = c2d(C_s, Ts1, 'tustin');
T_disc1 = feedback(C_z1 * G_z1, 1);

G_z2 = c2d(G_s, Ts2, 'zoh');
C_z2 = c2d(C_s, Ts2, 'tustin');
T_disc2 = feedback(C_z2 * G_z2, 1);

%% 4. Basamak Yanýtý (Step Response) Karþýlaþtýrmasý
t_final = 2.5;
[y_c, t_c]   = step(T_cont, t_final);
[y_d1, t_d1] = step(T_disc1, t_final);
[y_d2, t_d2] = step(T_disc2, t_final);

figure('Color', 'w', 'Position', [100, 100, 900, 480]);
plot(t_c, y_c, 'k-', 'LineWidth', 2); hold on;
stairs(t_d1, y_d1, 'b--', 'LineWidth', 1.8);
stairs(t_d2, y_d2, 'r-', 'LineWidth', 1.8);
grid on;

title('Sürekli Zaman (s) vs Ayrýk Zaman (z) PID Basamak Yanýtý');
xlabel('Zaman (saniye)');
ylabel('Normalize Hýz Çýkýþý');
legend('Sürekli PID (s-domeni)', ...
       ['Ayrýk PID (Ts = ' num2str(Ts1) ' s)'], ...
       ['Ayrýk PID (Ts = ' num2str(Ts2) ' s - Yavaþ Örnekleme)'], ...
       'Location', 'Southeast');
ylim([0 1.5]);