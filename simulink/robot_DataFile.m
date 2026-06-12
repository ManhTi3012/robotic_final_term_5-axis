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
smiData.RigidTransform(1).translation = [0 40.000000000000036 0];  % mm
smiData.RigidTransform(1).angle = 3.4914813388431334e-15;  % rad
smiData.RigidTransform(1).axis = [-0 -1 0];
smiData.RigidTransform(1).ID = 'B[link_0-1:-:link_1-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(2).translation = [4.2858604506411921e-13 -79.999999999999886 80.000000000000568];  % mm
smiData.RigidTransform(2).angle = 2.0943951023931975;  % rad
smiData.RigidTransform(2).axis = [-0.57735026918962651 -0.57735026918962651 -0.5773502691896244];
smiData.RigidTransform(2).ID = 'F[link_0-1:-:link_1-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(3).translation = [0 -1.6653345369377348e-13 29.999000000000027];  % mm
smiData.RigidTransform(3).angle = 3.4914813388431326e-15;  % rad
smiData.RigidTransform(3).axis = [-1 0 -0];
smiData.RigidTransform(3).ID = 'B[link_1-1:-:link_2-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(4).translation = [-225 -1.3358203432289883e-12 175.00100000000003];  % mm
smiData.RigidTransform(4).angle = 3.14159265358979;  % rad
smiData.RigidTransform(4).axis = [-1 -2.4651903288156142e-31 1.5700924586837444e-16];
smiData.RigidTransform(4).ID = 'F[link_1-1:-:link_2-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(5).translation = [0 1.8735013540549517e-13 -55];  % mm
smiData.RigidTransform(5).angle = 3.4914813388431334e-15;  % rad
smiData.RigidTransform(5).axis = [1 0 0];
smiData.RigidTransform(5).ID = 'B[link_2-1:-:link_3-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(6).translation = [-3.694822225952521e-13 -119.99999999999989 0];  % mm
smiData.RigidTransform(6).angle = 2.0943951023931953;  % rad
smiData.RigidTransform(6).axis = [-0.57735026918962562 -0.57735026918962595 -0.57735026918962562];
smiData.RigidTransform(6).ID = 'F[link_2-1:-:link_3-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(7).translation = [-6.3143934525555778e-13 60 179.99999999999994];  % mm
smiData.RigidTransform(7).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(7).axis = [1 0 1.7457406694215667e-15];
smiData.RigidTransform(7).ID = 'B[link_3-1:-:link_4-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(8).translation = [1.1226575225009583e-12 -10.000000000000343 -6.2474470041706809e-12];  % mm
smiData.RigidTransform(8).angle = 2.0943951023931975;  % rad
smiData.RigidTransform(8).axis = [0.57735026918962651 -0.5773502691896244 0.57735026918962651];
smiData.RigidTransform(8).ID = 'F[link_3-1:-:link_4-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(9).translation = [-2.4286128663675299e-13 209.99999999999986 79.999999999999957];  % mm
smiData.RigidTransform(9).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(9).axis = [1 0 -1.7457406694215673e-15];
smiData.RigidTransform(9).ID = 'B[link_4-1:-:link_5-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(10).translation = [-49.999999999999957 100.00000000000074 80.000000000008384];  % mm
smiData.RigidTransform(10).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(10).axis = [-1 4.6222318665293134e-33 -1.1775693440128314e-16];
smiData.RigidTransform(10).ID = 'F[link_4-1:-:link_5-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(11).translation = [57.804360439842817 95.394657497073965 300.41684041872639];  % mm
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
smiData.Solid(1).mass = 0.91118504539562628;  % kg
smiData.Solid(1).CoM = [-3.4002998917303099e-05 39.999988151745079 -28.615744196385521];  % mm
smiData.Solid(1).MoI = [4862.3082199205246 2362.3170198051566 7025.4508007137892];  % kg*mm^2
smiData.Solid(1).PoI = [0.00026575051783490704 0.00076267050121600025 -0.00086614833649079992];  % kg*mm^2
smiData.Solid(1).color = [0.50196078431372548 0.50196078431372548 0.50196078431372548];
smiData.Solid(1).opacity = 1;
smiData.Solid(1).ID = 'link_0*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(2).mass = 1.3160030993727418;  % kg
smiData.Solid(2).CoM = [6.0098220125441923e-07 -8.355321105553406 89.026601417308669];  % mm
smiData.Solid(2).MoI = [3191.1373418172229 2119.9213031107629 2799.591558601247];  % kg*mm^2
smiData.Solid(2).PoI = [-99.25204879680409 4.4295844066982373e-05 0.00014648557679175332];  % kg*mm^2
smiData.Solid(2).color = [1 0.50196078431372548 0.50196078431372548];
smiData.Solid(2).opacity = 1;
smiData.Solid(2).ID = 'link_1*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(3).mass = 0.68384657036316021;  % kg
smiData.Solid(3).CoM = [-41.17947562274346 99.99999791075976 4.777683008301115];  % mm
smiData.Solid(3).MoI = [649.48060333158605 1120.9280614081379 1045.844406669343];  % kg*mm^2
smiData.Solid(3).PoI = [6.4111566965433962e-05 28.818016600207038 -3.0933301893862289e-05];  % kg*mm^2
smiData.Solid(3).color = [0.50196078431372548 1 1];
smiData.Solid(3).opacity = 1;
smiData.Solid(3).ID = 'link_5*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(4).mass = 2.8283635973415766;  % kg
smiData.Solid(4).CoM = [-112.50000000000001 0 8.0157826313016477e-05];  % mm
smiData.Solid(4).MoI = [4253.33307485151 27237.22273659565 26685.953759981567];  % kg*mm^2
smiData.Solid(4).PoI = [-0.00010810434243920567 0 0.0023836802218498414];  % kg*mm^2
smiData.Solid(4).color = [0.50196078431372548 1 0.50196078431372548];
smiData.Solid(4).opacity = 1;
smiData.Solid(4).ID = 'link_2*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(5).mass = 2.1013997441711076;  % kg
smiData.Solid(5).CoM = [4.2168877395950126e-06 54.347109406773619 53.820097812941611];  % mm
smiData.Solid(5).MoI = [11654.768416139836 11223.146602433819 3141.7446456371313];  % kg*mm^2
smiData.Solid(5).PoI = [-639.32327551946173 0.00071267626256453834 0.00056578600524679961];  % kg*mm^2
smiData.Solid(5).color = [0.50196078431372548 0.50196078431372548 1];
smiData.Solid(5).opacity = 1;
smiData.Solid(5).ID = 'link_3*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(6).mass = 1.6085903444416441;  % kg
smiData.Solid(6).CoM = [2.6906060411217778e-06 73.634014656615491 19.099351181607773];  % mm
smiData.Solid(6).MoI = [8278.2738653976376 3829.4796568203974 6530.9006554906482];  % kg*mm^2
smiData.Solid(6).PoI = [-1834.7430151052904 -0.00059820866723921291 -0.00016802330013926368];  % kg*mm^2
smiData.Solid(6).color = [1 1 0.50196078431372548];
smiData.Solid(6).opacity = 1;
smiData.Solid(6).ID = 'link_4*:*Default';


%============= Joint =============%
%X Revolute Primitive (Rx) %Y Revolute Primitive (Ry) %Z Revolute Primitive (Rz)
%X Prismatic Primitive (Px) %Y Prismatic Primitive (Py) %Z Prismatic Primitive (Pz) %Spherical Primitive (S)
%Constant Velocity Primitive (CV) %Lead Screw Primitive (LS)
%Position Target (Pos)

%Initialize the RevoluteJoint structure array by filling in null values.
smiData.RevoluteJoint(5).Rz.Pos = 0.0;
smiData.RevoluteJoint(5).ID = '';

smiData.RevoluteJoint(1).Rz.Pos = -90;  % deg
smiData.RevoluteJoint(1).ID = '[link_0-1:-:link_1-1]';

smiData.RevoluteJoint(2).Rz.Pos = 89.999999999999787;  % deg
smiData.RevoluteJoint(2).ID = '[link_1-1:-:link_2-1]';

smiData.RevoluteJoint(3).Rz.Pos = -2.1097413007245645e-14;  % deg
smiData.RevoluteJoint(3).ID = '[link_2-1:-:link_3-1]';

smiData.RevoluteJoint(4).Rz.Pos = 90;  % deg
smiData.RevoluteJoint(4).ID = '[link_3-1:-:link_4-1]';

smiData.RevoluteJoint(5).Rz.Pos = -90.000000000000412;  % deg
smiData.RevoluteJoint(5).ID = '[link_4-1:-:link_5-1]';

