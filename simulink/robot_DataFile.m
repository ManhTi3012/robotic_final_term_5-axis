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
smiData.RigidTransform(2).translation = [-9.9980468348803697e-11 80.000000000000369 1.4210854715202004e-14];  % mm
smiData.RigidTransform(2).angle = 2.0943951023939191;  % rad
smiData.RigidTransform(2).axis = [0.57735026918986698 -0.57735026918914556 0.57735026918986487];
smiData.RigidTransform(2).ID = 'F[link_0-1:-:link_1-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(3).translation = [0 1.8041124150158794e-13 70.000000000000028];  % mm
smiData.RigidTransform(3).angle = 3.1415926535897896;  % rad
smiData.RigidTransform(3).axis = [-1 -0 -0];
smiData.RigidTransform(3).ID = 'B[link_1-1:-:link_2-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(4).translation = [-224.99999999999983 -9.0949470177292824e-13 54.999999999999844];  % mm
smiData.RigidTransform(4).angle = 3.5596458096434965e-15;  % rad
smiData.RigidTransform(4).axis = [0.99805257848284934 0.0623782861558057 1.1080609524292705e-16];
smiData.RigidTransform(4).ID = 'F[link_1-1:-:link_2-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(5).translation = [0 -1.9428902930940239e-13 54.999999999999979];  % mm
smiData.RigidTransform(5).angle = 3.4914813388431341e-15;  % rad
smiData.RigidTransform(5).axis = [1 0 0];
smiData.RigidTransform(5).ID = 'B[link_2-1:-:link_3-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(6).translation = [-2.8421709430404007e-13 -70.000000000000085 -1.1368683772161603e-13];  % mm
smiData.RigidTransform(6).angle = 2.094395102393197;  % rad
smiData.RigidTransform(6).axis = [-0.5773502691896264 -0.57735026918962462 -0.5773502691896264];
smiData.RigidTransform(6).ID = 'F[link_2-1:-:link_3-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(7).translation = [-6.2450045135165055e-13 0 180.00000000000006];  % mm
smiData.RigidTransform(7).angle = 3.4914813388431097e-15;  % rad
smiData.RigidTransform(7).axis = [-0 -1 0];
smiData.RigidTransform(7).ID = 'B[link_3-1:-:link_4-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(8).translation = [0.028008868792081726 219.46555893979223 15.325392482669088];  % mm
smiData.RigidTransform(8).angle = 2.1350331279447685;  % rad
smiData.RigidTransform(8).axis = [0.59028064144200232 -0.59035597967784514 0.5504984846458979];
smiData.RigidTransform(8).ID = 'F[link_3-1:-:link_4-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(9).translation = [-3.6698943487989966 3.4741151811055193 -49.743968470328788];  % mm
smiData.RigidTransform(9).angle = 0.10127476871890023;  % rad
smiData.RigidTransform(9).axis = [0.68818070042072099 0.72509844789808264 0.025289610994190442];
smiData.RigidTransform(9).ID = 'B[link_4-1:-:link_5-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(10).translation = [-69.999999999999858 9.9475983006414026e-14 -50.000000000000043];  % mm
smiData.RigidTransform(10).angle = 6.8631695284819783e-15;  % rad
smiData.RigidTransform(10).axis = [0.9998705244222782 -0.016091438453987049 -5.5211985504013785e-17];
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
smiData.Solid(1).mass = 2.8283635973415766;  % kg
smiData.Solid(1).CoM = [-112.50000000000001 0 8.0157826313016477e-05];  % mm
smiData.Solid(1).MoI = [4253.33307485151 27237.22273659565 26685.953759981567];  % kg*mm^2
smiData.Solid(1).PoI = [-0.00010810434243920567 0 0.0023836802218498414];  % kg*mm^2
smiData.Solid(1).color = [0.50196078431372548 1 0.50196078431372548];
smiData.Solid(1).opacity = 1;
smiData.Solid(1).ID = 'link_2*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(2).mass = 1.3160030993727418;  % kg
smiData.Solid(2).CoM = [-6.0099262806883327e-07 8.3553211055538501 9.0266014173086511];  % mm
smiData.Solid(2).MoI = [3191.137341817222 2119.921303110762 2799.5915586012466];  % kg*mm^2
smiData.Solid(2).PoI = [99.25204879680399 -4.4295968045647808e-05 0.00014648691570115884];  % kg*mm^2
smiData.Solid(2).color = [1 0.50196078431372548 0.50196078431372548];
smiData.Solid(2).opacity = 1;
smiData.Solid(2).ID = 'link_1*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(3).mass = 2.1013997441711072;  % kg
smiData.Solid(3).CoM = [4.2168877396721654e-06 -5.6528905932263696 53.820097812941604];  % mm
smiData.Solid(3).MoI = [11654.768416139836 11223.146602433819 3141.7446456371313];  % kg*mm^2
smiData.Solid(3).PoI = [-639.32327551946173 0.00071267626265496557 0.00056578600526865572];  % kg*mm^2
smiData.Solid(3).color = [0.50196078431372548 0.50196078431372548 1];
smiData.Solid(3).opacity = 1;
smiData.Solid(3).ID = 'link_3*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(4).mass = 0.90998698473334849;  % kg
smiData.Solid(4).CoM = [-0.1064815188551556 -1.186385397076371e-05 -28.607338883051874];  % mm
smiData.Solid(4).MoI = [4862.2355287144983 2354.4021989616249 7017.581047765153];  % kg*mm^2
smiData.Solid(4).PoI = [0.00026565977452369151 -0.61846790783743422 -0.00086499913416206891];  % kg*mm^2
smiData.Solid(4).color = [0.50196078431372548 0.50196078431372548 0.50196078431372548];
smiData.Solid(4).opacity = 1;
smiData.Solid(4).ID = 'link_0*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(5).mass = 1.6085905058200611;  % kg
smiData.Solid(5).CoM = [-1.384488616610656 137.36178882151398 -9.5021766048644398];  % mm
smiData.Solid(5).MoI = [8268.8264940496083 4096.9768920584138 6272.8508255540582];  % kg*mm^2
smiData.Solid(5).PoI = [-2000.3975707248078 -137.24903866656186 -125.97643800693335];  % kg*mm^2
smiData.Solid(5).color = [1 1 0.50196078431372548];
smiData.Solid(5).opacity = 1;
smiData.Solid(5).ID = 'link_4*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(6).mass = 0.68384657036316021;  % kg
smiData.Solid(6).CoM = [-61.179475622743453 2.0892402228634263e-06 -4.7776830083011079];  % mm
smiData.Solid(6).MoI = [649.48060333158594 1120.9280614081374 1045.8444066693428];  % kg*mm^2
smiData.Solid(6).PoI = [6.411156751166697e-05 -28.818016600207088 3.0933302103269501e-05];  % kg*mm^2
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

smiData.RevoluteJoint(1).Rz.Pos = -1.8469138986904731e-13;  % deg
smiData.RevoluteJoint(1).ID = '[link_0-1:-:link_1-1]';

smiData.RevoluteJoint(2).Rz.Pos = -7.1778758051268645e-11;  % deg
smiData.RevoluteJoint(2).ID = '[link_1-1:-:link_2-1]';

smiData.RevoluteJoint(3).Rz.Pos = 3.6269481492773031e-13;  % deg
smiData.RevoluteJoint(3).ID = '[link_2-1:-:link_3-1]';

smiData.RevoluteJoint(4).Rz.Pos = 90.000254998959434;  % deg
smiData.RevoluteJoint(4).ID = '[link_3-1:-:link_4-1]';

smiData.RevoluteJoint(5).Rz.Pos = -90.007314228280748;  % deg
smiData.RevoluteJoint(5).ID = '[link_4-1:-:link_5-1]';

