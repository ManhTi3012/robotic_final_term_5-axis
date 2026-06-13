function [xf, yf, zf, vxf, vyf, vzf] = forward_kinematic(ang1_f, ang2_f, ang3_f, ang4_f, ang5_f)
%FORWARD_KINEMATIC Summary of this function goes here
%   Detailed explanation goes here

% Kinematic model info (m, rad)
L1 = 0.225;    % distance from link 2 pivot to link 3 pivot
L2 = 0.4;    % distance from link 3 pivot to ball joint center
R = 1;      % ball joint radius

ang3_abs = ang2_f + ang3_f;

h_dist = L1 * cos(ang2_f) + L2 * cos(ang3_abs);
z_ball = L1 * sin(ang2_f) + L2 * sin(ang3_abs);
x_ball = h_dist * cos(ang1_f);
y_ball = h_dist * sin(ang1_f);


