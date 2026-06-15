
clc; clear; close all;

A = [1; 1; 0];    
B = [7; 7; 7];    
T = 4;            
vA = 0;           
vB = 5;           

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


vec_AB = (B - A) / norm(B - A);
u_x = [0; 0; -1]; 
u_y = cross(vec_AB, u_x);

if norm(u_y) < 1e-6
    u_y = [0; 1; 0]; 
else
    u_y = u_y / norm(u_y);
end
u_z = cross(u_x, u_y); 
R = [u_x, u_y, u_z];


figure('Name', 'QUY DAO DUONG THANG VA HUONG KHAU CUOI', 'Color', 'w', 'Position', [100, 100, 900, 700]);
plot3(x_t, y_t, z_t, 'k-', 'LineWidth', 1.5); hold on;
plot3(A(1), A(2), A(3), 'ko', 'MarkerSize', 6, 'MarkerFaceColor', 'c');
plot3(B(1), B(2), B(3), 'ko', 'MarkerSize', 6, 'MarkerFaceColor', 'm');
text(A(1), A(2), A(3)+0.5, 'A', 'FontWeight', 'bold');
text(B(1), B(2), B(3)+0.5, 'B', 'FontWeight', 'bold');


scale_arrow = 0.4; 
indices_to_plot = unique([1:10:num_points, num_points]);
for i = indices_to_plot
    p = [x_t(i); y_t(i); z_t(i)];
    % x red
    quiver3(p(1), p(2), p(3), R(1,1), R(2,1), R(3,1), scale_arrow, 'r', 'LineWidth', 2, 'MaxHeadSize', 0.5);
    % y green
    quiver3(p(1), p(2), p(3), R(1,2), R(2,2), R(3,2), scale_arrow, 'g', 'LineWidth', 2, 'MaxHeadSize', 0.5);
    % z blue
    quiver3(p(1), p(2), p(3), R(1,3), R(2,3), R(3,3), scale_arrow, 'b', 'LineWidth', 2, 'MaxHeadSize', 0.5);
end

legend('Quy dao', 'A', 'B', ...
       'X', 'Y', 'Z', ...
       'Location', 'best');


grid on; axis equal;
daspect([1 1 1]);
xlabel('X (m)'); ylabel('Y (m)'); zlabel('Z (m)');
title('TASK SPACE');
xlim([-1 9]); ylim([-1 9]); zlim([-1 9]);
view(-35, 30); 