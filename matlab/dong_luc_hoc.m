clc; clear; close all;

disp('?ang kh?i t?o các bi?n Symbolic...');

syms q1 q2 q3 q4 q5 real;
syms dq1 dq2 dq3 dq4 dq5 real;
q = [q1; q2; q3; q4; q5];
dq = [dq1; dq2; dq3; dq4; dq5];

syms g real
syms m1 m2 m3 m4 m5 real
syms xc1 yc1 zc1 xc2 yc2 zc2 xc3 yc3 zc3 xc4 yc4 zc4 xc5 yc5 zc5 real
syms Ixx1 Iyy1 Izz1 Ixx2 Iyy2 Izz2 Ixx3 Iyy3 Izz3 Ixx4 Iyy4 Izz4 Ixx5 Iyy5 Izz5 real

gia_tri_so = [
    g, 9.81;
    
    m1, 1.316; m2, 4.203; m3, 2.101; m4, 1.609; m5, 0.684;
    
    xc1, 0.0;       yc1, -0.00836;  zc1, -0.01097;
    xc2, -0.2;      yc2, 0.0;       zc2, 0.0;
    xc3, 0.0;       yc3, -0.00565;  zc3, 0.05382;
    xc4, 0.0;       yc4, -0.13637;  zc4, -0.0191;
    xc5, -0.06118;  yc5, 0.0;       zc5, 0.00478;
    
];


I1 = [ 0.003152,  0.000000,  0.000000;
       0.000000,  0.002094,  0.000098;
       0.000000,  0.000098,  0.002766];

I2 = [ 0.005967,  0.000000,  0.000000;
       0.000000,  0.094060,  0.000000;
       0.000000,  0.000000,  0.093509];

I3 = [ 0.011647,  0.000000,  0.000000;
       0.000000,  0.011216,  0.000639;
       0.000000,  0.000639,  0.003140];

I4 = [ 0.008234,  0.000000,  0.000000;
       0.000000,  0.003809, -0.001825;
       0.000000, -0.001825,  0.006496];

I5 = [ 0.000665,  0.000000, -0.000029;
       0.000000,  0.001147,  0.000000;
      -0.000029,  0.000000,  0.001071];


Pc1_1 = [xc1; yc1; zc1; 1];
Pc2_2 = [xc2; yc2; zc2; 1];
Pc3_3 = [xc3; yc3; zc3; 1];
Pc4_4 = [xc4; yc4; zc4; 1];
Pc5_5 = [xc5; yc5; zc5; 1];


d1 = 0.08; d2 = 0.125; a2 = 0.4; d3 = 0.125; d4 = 0.4; a5 = 0.07;
DH_Table = [
    q1,          d1, 0,  pi/2;
    -q2,         d2, a2, pi;
    q3 + pi/2,   d3, 0,  pi/2;
    q4 + pi,     d4, 0,  pi/2;
    q5 + pi/2,   0,  a5, pi
];

H_all = cell(1, 5);
for i = 1:5
    th = DH_Table(i, 1); d = DH_Table(i, 2); a = DH_Table(i, 3); al = DH_Table(i, 4);
    H_all{i} = [cos(th), -sin(th)*cos(al),  sin(th)*sin(al), a*cos(th);
                sin(th),  cos(th)*cos(al), -cos(th)*sin(al), a*sin(th);
                      0,          sin(al),          cos(al),         d;
                      0,                0,                0,         1];
end

H01 = H_all{1};
H02 = H01 * H_all{2};
H03 = H02 * H_all{3};
H04 = H03 * H_all{4};
H05 = H04 * H_all{5};

% Ma tr?n quay (R) và Vector t?nh ti?n (P)
R1 = H01(1:3, 1:3); R2 = H02(1:3, 1:3); R3 = H03(1:3, 1:3); 
R4 = H04(1:3, 1:3); R5 = H05(1:3, 1:3);

r_c1_0 = (H01 * Pc1_1); r_c1_0 = r_c1_0(1:3);
r_c2_0 = (H02 * Pc2_2); r_c2_0 = r_c2_0(1:3);
r_c3_0 = (H03 * Pc3_3); r_c3_0 = r_c3_0(1:3);
r_c4_0 = (H04 * Pc4_4); r_c4_0 = r_c4_0(1:3);
r_c5_0 = (H05 * Pc5_5); r_c5_0 = r_c5_0(1:3);

disp('Tính toán Ma tr?n Jacobi (T?nh ti?n & Quay)...');

% Ma tr?n Jacobi t?nh ti?n
J_c1 = jacobian(r_c1_0, q);
J_c2 = jacobian(r_c2_0, q);
J_c3 = jacobian(r_c3_0, q);
J_c4 = jacobian(r_c4_0, q);
J_c5 = jacobian(r_c5_0, q);


% Ma tr?n Jacobi quay
z0 = [0; 0; 1];
z1 = H01(1:3, 3);
z2 = H02(1:3, 3);
z3 = H03(1:3, 3);
z4 = H04(1:3, 3);

Jw1 = [z0, zeros(3,4)];
Jw2 = [z0, z1, zeros(3,3)];
Jw3 = [z0, z1, z2, zeros(3,2)];
Jw4 = [z0, z1, z2, z3, zeros(3,1)];
Jw5 = [z0, z1, z2, z3, z4];

% 5. TÍNH TOÁN CÁC THÀNH PH?N ??NG L?C H?C M, C, G
disp('Thi?t l?p Ma tr?n kh?i l??ng M(q) (Quá trình này m?t kho?ng vài ch?c giây)...');

m = [m1, m2, m3, m4, m5];
I_cell  = {I1, I2, I3, I4, I5};
R_cell  = {R1, R2, R3, R4, R5};
J_c_cell = {J_c1, J_c2, J_c3, J_c4, J_c5};
Jw_cell = {Jw1, Jw2, Jw3, Jw4, Jw5};
n = 5;

M_sym = sym(zeros(n, n));
for i = 1:n
    M_tinh_tien = J_c_cell{i}.' * m(i) * J_c_cell{i};
    M_quay = Jw_cell{i}.' * (R_cell{i} * I_cell{i} * R_cell{i}.') * Jw_cell{i};
    M_sym = M_sym + M_tinh_tien + M_quay;
end
M_sym = simplify(M_sym);

disp('Thi?t l?p Vector tr?ng l?c G(q)...');
P_sym = g * (m1*r_c1_0(3) + m2*r_c2_0(3) + m3*r_c3_0(3) + m4*r_c4_0(3) + m5*r_c5_0(3));
G_sym = jacobian(P_sym, q).';
G_sym = simplify(G_sym);

disp('Thi?t l?p Ma tr?n Coriolis C(q, dq) (?ang x? lý Christoffel symbols)...');
C_sym = sym(zeros(n, n));
for k = 1:n
    for j = 1:n
        for i = 1:n
            c_ijk = 0.5 * (diff(M_sym(k,j), q(i)) + diff(M_sym(k,i), q(j)) - diff(M_sym(i,j), q(k)));
            C_sym(k,j) = C_sym(k,j) + c_ijk * dq(i);
        end
    end
end
C_sym = simplify(C_sym);

% 6. THAY S? VÀO BI?U TH?C SYMBOLIC
disp('?ang thay giá tr? s? vào bi?u th?c...');
vars = gia_tri_so(:, 1);
vals = gia_tri_so(:, 2);

M_num = subs(M_sym, vars, vals);
G_num = subs(G_sym, vars, vals);
C_num = subs(C_sym, vars, vals);

% Xóa các s? 0 x?p x? nh? ?? hàm code s?ch h?n
M_num = vpa(M_num, 5); 
G_num = vpa(G_num, 5);
C_num = vpa(C_num, 5);

% Chuy?n bi?u th?c toán h?c thành hàm MATLAB (?? ch?y nhanh trong vòng l?p)
disp('T?o hàm MATLAB t? ??ng calc_M, calc_C, calc_G...');
calc_M = matlabFunction(M_num, 'Vars', {q});
calc_G = matlabFunction(G_num, 'Vars', {q});
calc_C = matlabFunction(C_num, 'Vars', {q, dq});

disp(M_num);
disp(G_num);
disp(C_num);