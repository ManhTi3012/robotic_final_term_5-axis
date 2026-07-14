% Simscape(TM) Multibody(TM) version: 7.0

% This is a model data file derived from a Simscape Multibody Import XML file using the smimport function.
% The data in this file sets the block parameter values in an imported Simscape Multibody model.
% For more information on this file, see the smimport function help page in the Simscape Multibody documentation.
% You can modify numerical values, but avoid any other changes to this file.
% Do not add code to this file. Do not edit the physical units shown in comments.

%%%VariableName:smiData


%============= RigidTransform =============%

%Initialize the RigidTransform structure array by filling in null values.
smiData.RigidTransform(11).translation = [0.0 0.0 0.0];
smiData.RigidTransform(11).angle = 0.0;
smiData.RigidTransform(11).axis = [0.0 0.0 0.0];
smiData.RigidTransform(11).ID = '';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(1).translation = [0 0 0];  % mm
smiData.RigidTransform(1).angle = 3.4914813388431334e-15;  % rad
smiData.RigidTransform(1).axis = [-0 -1 0];
smiData.RigidTransform(1).ID = 'B[link_0-1:-:link_1-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(2).translation = [-2.7931850710720979e-13 -80.000000000000014 -8.2422957348171622e-13];  % mm
smiData.RigidTransform(2).angle = 2.0943951023927854;  % rad
smiData.RigidTransform(2).axis = [-0.57735026918948917 -0.57735026918948917 -0.57735026918989907];
smiData.RigidTransform(2).ID = 'F[link_0-1:-:link_1-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(3).translation = [0 -7.2164496600635175e-13 70];  % mm
smiData.RigidTransform(3).angle = 3.1415926535897829;  % rad
smiData.RigidTransform(3).axis = [-1 -0 -0];
smiData.RigidTransform(3).ID = 'B[link_1-1:-:link_2-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(4).translation = [-399.99999999999977 -5.0597748213476734e-11 55.000000000055962];  % mm
smiData.RigidTransform(4).angle = 6.9610983644176615e-13;  % rad
smiData.RigidTransform(4).axis = [-0.99999999999742428 2.2696814038187048e-06 -7.8997377539154363e-19];
smiData.RigidTransform(4).ID = 'F[link_1-1:-:link_2-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(5).translation = [0 -1.8041124150158794e-13 54.999999999999993];  % mm
smiData.RigidTransform(5).angle = 3.4914813388431334e-15;  % rad
smiData.RigidTransform(5).axis = [1 0 0];
smiData.RigidTransform(5).ID = 'B[link_2-1:-:link_3-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(6).translation = [-2.0188216155121392e-13 -70 1.6673346327626565e-14];  % mm
smiData.RigidTransform(6).angle = 2.0943951023931979;  % rad
smiData.RigidTransform(6).axis = [-0.57735026918962651 -0.57735026918962451 -0.5773502691896264];
smiData.RigidTransform(6).ID = 'F[link_2-1:-:link_3-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(7).translation = [-6.2450045135165055e-13 0 180];  % mm
smiData.RigidTransform(7).angle = 3.4914813388431334e-15;  % rad
smiData.RigidTransform(7).axis = [-0 -1 0];
smiData.RigidTransform(7).ID = 'B[link_3-1:-:link_4-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(8).translation = [1.1314682524243835e-10 -220.00000000000003 4.2632564145606011e-14];  % mm
smiData.RigidTransform(8).angle = 2.0943951023928986;  % rad
smiData.RigidTransform(8).axis = [-0.57735026918952692 -0.57735026918982368 -0.57735026918952681];
smiData.RigidTransform(8).ID = 'F[link_3-1:-:link_4-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(9).translation = [2.9851121574608896e-11 0 -49.999999999999993];  % mm
smiData.RigidTransform(9).angle = 5.9690832316967414e-13;  % rad
smiData.RigidTransform(9).axis = [-0 -1 0];
smiData.RigidTransform(9).ID = 'B[link_4-1:-:link_5-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(10).translation = [-69.999999999999943 2.6290081223123707e-13 50];  % mm
smiData.RigidTransform(10).angle = 3.1415926535897927;  % rad
smiData.RigidTransform(10).axis = [1 -8.6257513955165893e-33 -4.3104287995697764e-17];
smiData.RigidTransform(10).ID = 'F[link_4-1:-:link_5-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(11).translation = [0 0 0];  % mm
smiData.RigidTransform(11).angle = 0;  % rad
smiData.RigidTransform(11).axis = [0 0 0];
smiData.RigidTransform(11).ID = 'RootGround[link_0-1]';


%============= Solid =============%
%Center of Mass (CoM) %Moments of Inertia (MoI) %Product of Inertia (PoI)

%Initialize the Solid structure array by filling in null values.
smiData.Solid(6).mass = 0.0;
smiData.Solid(6).CoM = [0.0 0.0 0.0];
smiData.Solid(6).MoI = [0.0 0.0 0.0];
smiData.Solid(6).PoI = [0.0 0.0 0.0];
smiData.Solid(6).color = [0.0 0.0 0.0];
smiData.Solid(6).opacity = 0.0;
smiData.Solid(6).ID = '';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(1).mass = 1.6685703473030569;  % kg
smiData.Solid(1).CoM = [-4.6813911223470228e-05 -7.9738237214344103 8.6483764920251277e-05];  % mm
smiData.Solid(1).MoI = [4557.8791711395543 3456.623146183344 3675.145696795088];  % kg*mm^2
smiData.Solid(1).PoI = [-0.0081324860995749763 -0.030439231062632254 -0.004541703851753085];  % kg*mm^2
smiData.Solid(1).color = [1 0.50196078431372548 0.50196078431372548];
smiData.Solid(1).opacity = 1;
smiData.Solid(1).ID = 'link_1*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(2).mass = 4.2000000000000002;  % kg
smiData.Solid(2).CoM = [-199.99999999999997 -7.0348671540754458e-13 0];  % mm
smiData.Solid(2).MoI = [5967.3805007476867 94060.342436886669 93509.380746139985];  % kg*mm^2
smiData.Solid(2).PoI = [-0.00019205619158700076 0 0.0018366313915660144];  % kg*mm^2
smiData.Solid(2).color = [0.50196078431372548 1 0.50196078431372548];
smiData.Solid(2).opacity = 1;
smiData.Solid(2).ID = 'link_2*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(3).mass = 0.99113151426471402;  % kg
smiData.Solid(3).CoM = [-0.097774161434594734 -1.4499702905262881e-05 -28.03343500816008];  % mm
smiData.Solid(3).MoI = [3734.1143870885044 3726.2859841586442 7232.2232396381523];  % kg*mm^2
smiData.Solid(3).PoI = [0.0003453873426850585 -0.67383085792297948 -0.001266848270586681];  % kg*mm^2
smiData.Solid(3).color = [0.50196078431372548 0.50196078431372548 0.50196078431372548];
smiData.Solid(3).opacity = 1;
smiData.Solid(3).ID = 'link_0*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(4).mass = 1.6000000000000001;  % kg
smiData.Solid(4).CoM = [-1.6978988889952953e-06 -122.91801254470666 0];  % mm
smiData.Solid(4).MoI = [11117.293724946152 5297.0309633404631 7866.3897648927723];  % kg*mm^2
smiData.Solid(4).PoI = [0 -0.00052254866947295782 0.00017852552187067424];  % kg*mm^2
smiData.Solid(4).color = [1 1 0.50196078431372548];
smiData.Solid(4).opacity = 1;
smiData.Solid(4).ID = 'link_4*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(5).mass = 2.1000000000000001;  % kg
smiData.Solid(5).CoM = [-8.6865403906929013e-07 2.6689793733997844e-05 48.7943430181979];  % mm
smiData.Solid(5).MoI = [11857.410077750019 10953.594095202858 3679.858780484114];  % kg*mm^2
smiData.Solid(5).PoI = [0.0058441384620357226 0.00035778344421056067 0.0010416602280009153];  % kg*mm^2
smiData.Solid(5).color = [0.50196078431372548 0.50196078431372548 1];
smiData.Solid(5).opacity = 1;
smiData.Solid(5).ID = 'link_3*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(6).mass = 0.70000000000000007;  % kg
smiData.Solid(6).CoM = [-61.179475622743453 -2.0892401877879249e-06 4.7776830083011097];  % mm
smiData.Solid(6).MoI = [664.8222598976746 1147.4059781699341 1070.5487406038455];  % kg*mm^2
smiData.Solid(6).PoI = [6.5625973472622576e-05 29.498739182726599 -3.1663990517018929e-05];  % kg*mm^2
smiData.Solid(6).color = [0.50196078431372548 1 1];
smiData.Solid(6).opacity = 1;
smiData.Solid(6).ID = 'link_5*:*Default';


%============= Joint =============%
%X Revolute Primitive (Rx) %Y Revolute Primitive (Ry) %Z Revolute Primitive (Rz)
%X Prismatic Primitive (Px) %Y Prismatic Primitive (Py) %Z Prismatic Primitive (Pz) %Spherical Primitive (S)
%Constant Velocity Primitive (CV) %Lead Screw Primitive (LS)
%Position Target (Pos)

%Initialize the RevoluteJoint structure array by filling in null values.
smiData.RevoluteJoint(5).Rz.Pos = 0.0;
smiData.RevoluteJoint(5).ID = '';

smiData.RevoluteJoint(1).Rz.Pos = -90.000000000000199;  % deg
smiData.RevoluteJoint(1).ID = '[link_0-1:-:link_1-1]';

smiData.RevoluteJoint(2).Rz.Pos = -1.975221902185744e-13;  % deg
smiData.RevoluteJoint(2).ID = '[link_1-1:-:link_2-1]';

smiData.RevoluteJoint(3).Rz.Pos = 3.9449136569777498e-13;  % deg
smiData.RevoluteJoint(3).ID = '[link_2-1:-:link_3-1]';

smiData.RevoluteJoint(4).Rz.Pos = 90.000000000033992;  % deg
smiData.RevoluteJoint(4).ID = '[link_3-1:-:link_4-1]';

smiData.RevoluteJoint(5).Rz.Pos = 90.00000000002926;  % deg
smiData.RevoluteJoint(5).ID = '[link_4-1:-:link_5-1]';

