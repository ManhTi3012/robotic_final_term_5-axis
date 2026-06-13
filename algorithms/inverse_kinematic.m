function [ang1_i, ang2_i, ang3_i, ang4_i, ang5_i] = inverse_kinematic(xi, yi, zi, vxi, vyi, vzi)
%INVERSE_KINEMATIC Summary of this function goes here
%   Detailed explanation goes here

% Kinematic model info (m, rad)
L1 = 0.225;    % distance from link 2 pivot to link 3 pivot
L2 = 0.42;    % distance from link 3 pivot to ball joint center
R = 0.07;      % ball joint radius



x_ball = xi - R * vxi;
y_ball = yi - R * vyi;
z_ball = zi - R * vzi;

ang1_i = atan2(y_ball, x_ball) + pi/2;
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

ang2_i = ang_dist + ang2_comp;
ang3_i = ang3_comp - pi;

%%%%%%%%%%%%%%%%%%%%%

ang23 = ang2_i + ang3_i;

c1 = cos(ang1_i - pi/2); s1 = sin(ang1_i - pi/2);
c23 = cos(-ang23); s23 = sin(-ang23);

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

% In the local frame, the Pitch angle (ang5) creates the X component.
% sin(ang5) is the magnitude of the vector projected on the YZ plane.
ang5_i = -atan2(sqrt(vy_local^2 + vz_local^2), vx_local);

% The Roll angle (ang4) dictates the balance between Y and Z components.
% vy_local = sin(ang4)*sin(ang5)
% vz_local = -cos(ang4)*sin(ang5)
ang4_i = atan2(vy_local, -vz_local);

% Singularity handling (Gimbal Lock)
% If the tool points straight ahead (ang5 is ~0), roll is undefined.
if abs(ang5_i) < 1e-5
    ang4_i = 0;
end

end