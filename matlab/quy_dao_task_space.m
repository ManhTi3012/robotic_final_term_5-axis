
clc; clear; close all;

A = [0.87; 0; 0.08];    
B = [0.2; 0.4; 0.5];    
T = 1;            
vA = 0;           
vB = 2;           

L = norm(B - A);

% s(t) = a3*t^3 + a2*t^2 + a1*t + a0
M = [1, 0,   0,      0; 
     0, 1,   0,      0; 
     1, T, T^2,    T^3; 
     0, 1, 2*T, 3*T^2];
V = [0; vA; L; vB];
a = M \ V; 
a0 = a(1); a1 = a(2); a2 = a(3); a3 = a(4);

num_points = 100;
t = linspace(0, T, num_points);
s_t = a3*t.^3 + a2*t.^2 + a1*t + a0;

x_t = A(1) + (s_t / L) * (B(1) - A(1));
y_t = A(2) + (s_t / L) * (B(2) - A(2));
z_t = A(3) + (s_t / L) * (B(3) - A(3));

figure('Name', 'QUY DAO DUONG THANG VA HUONG KHAU CUOI', 'Color', 'w', 'Position', [100, 100, 900, 700]);
plot3(x_t, y_t, z_t, 'k-', 'LineWidth', 1.5); hold on;
plot3(A(1), A(2), A(3), 'ko', 'MarkerSize', 6, 'MarkerFaceColor', 'c');
plot3(B(1), B(2), B(3), 'ko', 'MarkerSize', 6, 'MarkerFaceColor', 'm');
text(A(1), A(2), A(3)+0.1, 'A', 'FontWeight', 'bold');
text(B(1), B(2), B(3)+0.1, 'B', 'FontWeight', 'bold');


q_trajectory = zeros(5, length(t));

scale_arrow = 0.4; 
indices_to_plot = unique([1:10:num_points, num_points]);
for i = indices_to_plot
   
    x = x_t(i);
    y = y_t(i);
    z = z_t(i);
    
   
    vxi = 0;
    vyi = 0;
    vzi = -1;
    
    quiver3(x, y, z, vxi * scale_arrow, vyi * scale_arrow, vzi * scale_arrow, 0, 'r', 'LineWidth', 1.5, 'MaxHeadSize', 0.5);;
    
    [q1, q2, q3, q4, q5] = inverse_kinematic(x, y, z, vxi, vyi, vzi);
    
    q_trajectory(:, i) = [q1; q2; q3; q4; q5];
end

legend('Quy dao', 'A', 'B', ...
       'X', ...
       'Location', 'best');


grid on; axis equal;
daspect([0.1 0.1 0.1]);
xlabel('X (m)'); ylabel('Y (m)'); zlabel('Z (m)');
title('TASK SPACE');
xlim([-1 1]); ylim([-1 1]); zlim([-1 1]);
view(-35, 30); 