[x, y, z, R] = dong_hoc_thuan(0, 0, 0, 0, 0)
% [xf, yf, zf, vxf, vyf, vzf] = forward_kinematic(0, -pi/2, 0, 0, 0)
% 1. ??t v? trí mong mu?n (x, y, z)
% p_E_mong_muon = [0.87; 0; 0.08];
% 
% R_E_mong_muon = [1 , -0 , -0;
%                  0 , 0 , -1;
%                  0 , 1 , 0];
% 
% 
% q_ket_qua = dong_hoc_nguoc(p_E_mong_muon, R_E_mong_muon);
% 
% 
% disp(q_ket_qua);
% ==========================================
% FILE: test.m
% M?c ?ích: Ki?m tra qu? ??o và v? ?? th? q, dq, ddq
% ==========================================
clc; clear; close all;

% 1. Thi?t l?p các thông s? ??u vào
A = [0.3; 0.1; 0.2];     % T?a ?? ?i?m b?t ??u (x, y, z) - Thay ??i cho phù h?p workspace
B = [0.3; 0.1; 0.6];    % T?a ?? ?i?m k?t thúc (x, y, z)
vA = 0; vB = 0;          % V?n t?c t?i t0 và tf
aA = 0; aB = 0;          % Gia t?c t?i t0 và tf

t0 = 0;                  % Th?i gian b?t ??u (s)
tf = 5;                  % Th?i gian k?t thúc (s)
dt = 0.01;               % B??c th?i gian
t = t0:dt:tf;            % Vector th?i gian

dir_A = [0; 0; -1];      % H??ng c?a end-effector t?i A (ví d?: h??ng xu?ng tr?c z)
dir_B = [0; 0; -1];      % H??ng c?a end-effector t?i B

% 2. G?i hàm tính toán qu? ??o
disp('?ang tính toán qu? ??o trong không gian công tác...');
[q, dq] = task_space_line_2(A, B, vA, vB, aA, aB, t0, tf, t, dir_A, dir_B);

% 3. V? ?? th?
disp('?ang v? ?? th?...');

% Màu s?c cho 5 kh?p ?? d? phân bi?t
colors = lines(5);
joint_labels = {'Kh?p 1', 'Kh?p 2', 'Kh?p 3', 'Kh?p 4', 'Kh?p 5'};

figure('Name', 'Thông s? các kh?p Robot', 'Position', [100, 100, 900, 700]);

% --- ?? th? V? trí kh?p (q) ---
subplot(3, 1, 1);
hold on; grid on;
for i = 1:5
    plot(t, q(i, :), 'LineWidth', 1.5, 'Color', colors(i,:));
end
title('V? trí các kh?p (q)');
ylabel('Góc (rad)');
legend(joint_labels, 'Location', 'best');

% --- ?? th? V?n t?c kh?p (dq) ---
subplot(3, 1, 2);
hold on; grid on;
for i = 1:5
    plot(t, dq(i, :), 'LineWidth', 1.5, 'Color', colors(i,:));
end
title('V?n t?c các kh?p (dq)');
ylabel('V?n t?c (rad/s)');

% --- ?? th? Gia t?c kh?p (ddq) ---
subplot(3, 1, 3);
hold on; grid on;
for i = 1:5
    plot(t, ddq(i, :), 'LineWidth', 1.5, 'Color', colors(i,:));
end
title('Gia t?c các kh?p (ddq)');
xlabel('Th?i gian t (s)');
ylabel('Gia t?c (rad/s^2)');

disp('Hoàn t?t!');