function [ang1_i, ang2_i, ang3_i, ang4_i, ang5_i] = inverse_kinematic(xi, yi, zi, vxi, vyi, vzi)
%INVERSE_KINEMATIC Summary of this function goes here
%   Detailed explanation goes here

% Kinematic model info (m, rad)
L1 = 0.4;    % distance from link 2 pivot to link 3 pivot
L2 = 0.4;    % distance from link 3 pivot to ball joint center
R = 0.07;      % ball joint radius
Z_base = 0.08; % distance from base to link 2 pivot

v_mag = sqrt(vxi^2 + vyi^2 + vzi^2);
if v_mag > 1e-6
    vxi = vxi / v_mag;
    vyi = vyi / v_mag;
    vzi = vzi / v_mag;
else
    vxi = 0; 
    vyi = 0; 
    vzi = -1; 
end

persistent prev_ang4 prev_ang5; 
if isempty(prev_ang4)
    prev_ang4 = 0; 
    prev_ang5 = 0;
end
    
x_ball = xi - R * vxi;
y_ball = yi - R * vyi;
z_ball = zi - R * vzi - Z_base;

ang1_i = atan2(y_ball, x_ball) - pi/2;
h_dist = sqrt(x_ball ^ 2 + y_ball ^ 2);

n_dist = sqrt(z_ball ^ 2 + h_dist ^ 2);
ang_dist = atan2(z_ball, h_dist);

%%%%%%%%%%%%%%%%%%%%%

cos_ang3 = (L1^2 + L2^2 - n_dist^2) / (2 * L1 * L2);
cos_ang3 = max(min(cos_ang3, 1), -1);
ang3_comp = acos(cos_ang3);

cos_ang2 = (L1^2 + n_dist^2 - L2^2) / (2 * L1 * n_dist);
cos_ang2 = max(min(cos_ang2, 1), -1);
ang2_comp = acos(cos_ang2);

ang2_i = -(ang_dist + ang2_comp);
ang3_i = -(ang3_comp - pi);

%%%%%%%%%%%%%%%%%%%%%

ang23 = ang2_i + ang3_i;
c1 = cos(ang1_i + pi/2); s1 = sin(ang1_i + pi/2);
c23 = cos(ang23); s23 = sin(ang23);

R_forearm = [
    c1*c23, -s1, c1*s23;
    s1*c23,  c1, s1*s23;
     -s23,    0,   c23
];

% Transform the global tool vector into the local frame of the forearm
V_global = [vxi; vyi; vzi];

V_local = R_forearm' * V_global; % Transpose acts as inverse for rotation matrices

vx_local = V_local(1);
vy_local = V_local(2);
vz_local = V_local(3);

<<<<<<< Updated upstream
ang5_i = -atan2(sqrt(vy_local^2 + vz_local^2), vx_local);
ang4_i = atan2(-vy_local, vz_local);
=======
% Option A: No-Flip Configuration
ang5_A = atan2(sqrt(vy_local^2 + vz_local^2), vx_local);
ang4_A = atan2(vy_local, -vz_local);

% Option B: Flip Configuration
ang5_B = -atan2(sqrt(vy_local^2 + vz_local^2), vx_local);
ang4_B = atan2(-vy_local, vz_local);

% Compare to previous physical state (requires passing prev_ang4 and prev_ang5 into the function)
dist_A = abs(ang4_A - prev_ang4) + abs(ang5_A - prev_ang5);
dist_B = abs(ang4_B - prev_ang4) + abs(ang5_B - prev_ang5);

% Choose the solution that requires less physical motor movement
if dist_A < dist_B
    ang4_i = ang4_A;
    ang5_i = ang5_A;
else
    ang4_i = ang4_B;
    ang5_i = ang5_B;
end
>>>>>>> Stashed changes

% gimbal lock deadband
if abs(ang5_i) < 1e-3
    ang4_i = prev_ang4; % Hold the previous angle steady instead of snapping to 0
end
prev_ang4 = ang4_i;
prev_ang5 = ang5_i;
end