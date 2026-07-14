% Khai báo bi?n q1 (gi? s? q1 là m?t giá tr? c? th?, ví d?: pi/4)
syms q1 q2 q3 q4 q5

% Khai báo ma tr?n th? nh?t (4x4)
A = [cos(q1), 0, sin(q1), 0;
     sin(q1), 0, -cos(q1), 0;
     0, 1, 0, 2/25;
     0, 0, 0, 1];

% Khai báo vector th? hai (4x1)
B = [0;
     -8.36e-3;
     -10.97e-3;
     1];
T =A * B;
% Th?c hi?n phép nhân ma tr?n
ket_qua = round(T,6);

% Hi?n th? k?t qu?
disp('K?t qu? c?a phép nhân ma tr?n là:');
disp(ket_qua);