clear
clc

%% Robot Dimensions (values don't matter for rotation)
d1 = 0;
d2 = 0;
d3 = 0;
d4 = 0;
a2 = 0.42;
a5 = 0.07;

%% Test Joint Angles
q1 = 0;
q2 = 0;
q3 = 0;

%% Standard DH Matrix
DH = @(theta,d,a,alpha) [ ...
    cos(theta), -sin(theta)*cos(alpha),  sin(theta)*sin(alpha), a*cos(theta);
    sin(theta),  cos(theta)*cos(alpha), -cos(theta)*sin(alpha), a*sin(theta);
    0,           sin(alpha),             cos(alpha),            d;
    0,           0,                      0,                     1];

%% Forward Kinematics to Joint 3
A1 = DH( q1, d1, 0 , -pi/2);
A2 = DH(-q2, d2, a2,  pi);
A3 = DH( q3, d3, 0 ,  pi/2);

T03 = A1*A2*A3;
R03_DH = T03(1:3,1:3);

disp('===========================')
disp('R03 from DH')
disp(R03_DH)

%% Your Current Rotation Matrix

ang2_i = q2;
ang3_i = q3;

ang23 = ang2_i + ang3_i;

c1 = cos(q1);
s1 = sin(q1);

c23 = cos(ang23);
s23 = sin(ang23);

R_forearm = [
    c1*c23, -s1, c1*s23;
    s1*c23,  c1, s1*s23;
    -s23,      0,   c23
];

disp('===========================')
disp('Your R_forearm')
disp(R_forearm)

disp('===========================')
disp('Difference')
disp(R03_DH - R_forearm)

disp('===========================')
disp('Frame axes from DH')

disp('X axis:')
disp(R03_DH(:,1))

disp('Y axis:')
disp(R03_DH(:,2))

disp('Z axis:')
disp(R03_DH(:,3))