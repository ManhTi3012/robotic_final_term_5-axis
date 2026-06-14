function [xf, yf, zf, vxf, vyf, vzf] = forward_kinematic(ang1_f, ang2_f, ang3_f, ang4_f, ang5_f)
%FORWARD_KINEMATIC Summary of this function goes here
%   Detailed explanation goes here

% Kinematic model info (m, rad)
L1 = 0.4;    % distance from link 2 pivot to link 3 pivot
L2 = 0.4;    % distance from link 3 pivot to ball joint center
R = 0.07;      % ball joint radius
Z_base = 0.08; % distance from base to link 2 pivot


ang1_math = ang1_f + pi/2;
ang2_math = -ang2_f;
ang3_math = -ang3_f;

ang3_abs = ang2_math + ang3_math;
h_dist = L1 * cos(ang2_math) + L2 * cos(ang3_abs);
z_ball = L1 * sin(ang2_math) + L2 * sin(ang3_abs) + Z_base;
x_ball = h_dist * cos(ang1_math);
y_ball = h_dist * sin(ang1_math);

ang23 = ang2_f + ang3_f;
c1 = cos(ang1_math); s1 = sin(ang1_math);
c23 = cos(ang23); s23 = sin(ang23);

R_forearm = [
    c1*c23, -s1, c1*s23;
    s1*c23,  c1, s1*s23;
     -s23,    0,   c23
];

vx_local = cos(ang5_f);
vy_local = sin(ang5_f) * sin(ang4_f);
vz_local = -sin(ang5_f) * cos(ang4_f);

V_local = [vx_local; vy_local; vz_local];

V_global = R_forearm * V_local;

vxf = V_global(1);
vyf = V_global(2);
vzf = V_global(3);

% Finally, calculate the Tool Center Point (TCP) by extending R along the heading vector
xf = x_ball + R * vxf;
yf = y_ball + R * vyf;
zf = z_ball + R * vzf;

end