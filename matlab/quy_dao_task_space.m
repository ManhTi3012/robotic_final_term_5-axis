clc; clear; close all;

%% 1. GIAI ?O?N 1: QU? ??O ???NG TH?NG (A -> B)
A = [1; 1; 0];    
B = [7; 7; 7];    
T1 = 4;            
vA = 0;           
vB = 5; % V?n t?c k?t thúc t?i B          

L = norm(B - A);

% ?a th?c b?c 3 cho s1(t)
M1 = [1, 0,   0,       0; 
      0, 1,   0,       0; 
      1, T1, T1^2,   T1^3; 
      0, 1,  2*T1, 3*T1^2];
V1 = [0; vA; L; vB];
a_1 = M1 \ V1; 

num_points_1 = 100;
t1 = linspace(0, T1, num_points_1);
s1_t = a_1(4)*t1.^3 + a_1(3)*t1.^2 + a_1(2)*t1 + a_1(1);

x1 = A(1) + (s1_t / L) * (B(1) - A(1));
y1 = A(2) + (s1_t / L) * (B(2) - A(2));
z1 = A(3) + (s1_t / L) * (B(3) - A(3));


%% 2. GIAI ?O?N 2: QU? ??O CUNG TRÒN (T? B ?i ti?p)
% Gi? s? cung tròn n?m ngang ? ?? cao Z = 7
R = 3;             % Bán kính cung tròn
C = [10; 7; 7];    % Tâm cung tròn 

% Xác ??nh góc ban ??u psi_0 t?i ?i?m B so v?i tâm C
% T?i B(7,7,7): x = C(x) + R*cos(psi) => 7 = 10 + 3*cos(psi) => cos(psi) = -1 => psi_0 = pi
psi_0 = pi;
% Góc k?t thúc psi_f (VD: quay 1 góc 90 ?? theo chi?u kim ??ng h?)
psi_f = pi/2; 

T2 = 3;         % Th?i gian ?i h?t ?o?n cung tròn
v_end = 0;      % V?n t?c t?i ?i?m d?ng cu?i cùng b?ng 0

% Tính bi?n tr?ng thái s2 (chính là chi?u dài cung s = R*psi theo slide)
s2_0 = R * psi_0;
s2_f = R * psi_f;

% ?a th?c b?c 3 cho s2(t) v?i ?i?u ki?n v?n t?c ??u là vB
M2 = [1, 0,   0,       0; 
      0, 1,   0,       0; 
      1, T2, T2^2,   T2^3; 
      0, 1,  2*T2, 3*T2^2];
V2 = [s2_0; -vB; s2_f; v_end]; 
a_2 = M2 \ V2;

num_points_2 = 100;
t2 = linspace(0, T2, num_points_2);
s2_t = a_2(4)*t2.^3 + a_2(3)*t2.^2 + a_2(2)*t2 + a_2(1);

% Ph??ng trình tham s? ???ng tròn
x2 = C(1) + R * cos(s2_t / R);
y2 = C(2) + R * sin(s2_t / R);
z2 = C(3) * ones(1, num_points_2); % Gi? nguyên cao ?? Z=7


%% 3. T?NG H?P VÀ V? ?? TH? MÔ PH?NG
% N?i th?i gian và qu? ??o c?a 2 giai ?o?n
t_total = [t1, t1(end) + t2(2:end)];
x_total = [x1, x2(2:end)];
y_total = [y1, y2(2:end)];
z_total = [z1, z2(2:end)];

% Ma tr?n quay (h??ng khâu cu?i)
R_mat = [ 0,  0,  1;
          0, -1,  0;
         -1,  0,  0];

figure('Name', 'QU? ??O K?T H?P: TH?NG & CUNG TRÒN', 'Color', 'w', 'Position', [100, 100, 900, 700]);

% V? qu? ??o
plot3(x1, y1, z1, 'k-', 'LineWidth', 2); hold on;
plot3(x2, y2, z2, 'b-', 'LineWidth', 2);

% V? các m?c to? ??
plot3(A(1), A(2), A(3), 'ko', 'MarkerSize', 6, 'MarkerFaceColor', 'c');
plot3(B(1), B(2), B(3), 'ko', 'MarkerSize', 6, 'MarkerFaceColor', 'm');
P_end = [x2(end); y2(end); z2(end)];
plot3(P_end(1), P_end(2), P_end(3), 'ko', 'MarkerSize', 6, 'MarkerFaceColor', 'y');
plot3(C(1), C(2), C(3), 'rx', 'MarkerSize', 8, 'LineWidth', 2);

text(A(1), A(2), A(3)+0.5, 'A', 'FontWeight', 'bold');
text(B(1), B(2), B(3)+0.5, 'B', 'FontWeight', 'bold');
text(P_end(1), P_end(2), P_end(3)+0.5, 'End', 'FontWeight', 'bold');
text(C(1), C(2), C(3)+0.5, 'Tâm C', 'FontWeight', 'bold', 'Color', 'r');

% V? vector h??ng (b? b?t m?t ?? vector ?? ?? th? thoáng h?n)
scale_arrow = 0.4; 
step = floor(length(x_total)/15);
indices_to_plot = unique([1:step:length(x_total), length(x_total)]);
for i = indices_to_plot
    p = [x_total(i); y_total(i); z_total(i)];
    quiver3(p(1), p(2), p(3), R_mat(1,1), R_mat(2,1), R_mat(3,1), scale_arrow, 'r', 'LineWidth', 1.5, 'MaxHeadSize', 0.5);
    quiver3(p(1), p(2), p(3), R_mat(1,2), R_mat(2,2), R_mat(3,2), scale_arrow, 'g', 'LineWidth', 1.5, 'MaxHeadSize', 0.5);
    quiver3(p(1), p(2), p(3), R_mat(1,3), R_mat(2,3), R_mat(3,3), scale_arrow, 'b', 'LineWidth', 1.5, 'MaxHeadSize', 0.5);
end

legend('Giai ?o?n 1 (Th?ng)', 'Giai ?o?n 2 (Cung tròn)', '?i?m A', '?i?m B', '?i?m k?t thúc', 'Tâm cung tròn', 'Location', 'best');

grid on; axis equal;
daspect([1 1 1]);
xlabel('X (m)'); ylabel('Y (m)'); zlabel('Z (m)');
title('MÔ PH?NG QU? ??O CHÂN ROBOT');
view(-35, 30);