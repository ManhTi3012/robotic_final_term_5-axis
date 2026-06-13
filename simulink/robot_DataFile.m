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
smiData.RigidTransform(2).translation = [-1.000017846308765e-10 80.000000000000441 1.4210854715202004e-14];  % mm
smiData.RigidTransform(2).angle = 2.0943951023939196;  % rad
smiData.RigidTransform(2).axis = [0.57735026918986698 -0.57735026918914534 0.57735026918986498];
smiData.RigidTransform(2).ID = 'F[link_0-1:-:link_1-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(3).translation = [0 1.8041124150158794e-13 70.000000000000057];  % mm
smiData.RigidTransform(3).angle = 3.1415926535897896;  % rad
smiData.RigidTransform(3).axis = [-1 -9.6908074312283633e-32 5.5511151232099899e-17];
smiData.RigidTransform(3).ID = 'B[link_1-1:-:link_2-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(4).translation = [-225 -9.6633812063373625e-13 54.999999999999773];  % mm
smiData.RigidTransform(4).angle = 3.2368285245694686e-15;  % rad
smiData.RigidTransform(4).axis = [0.99469179382648676 0.10289915108612861 1.6564945978778314e-16];
smiData.RigidTransform(4).ID = 'F[link_1-1:-:link_2-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(5).translation = [0 -1.9428902930940239e-13 54.999999999999993];  % mm
smiData.RigidTransform(5).angle = 3.4914813388431345e-15;  % rad
smiData.RigidTransform(5).axis = [1 0 0];
smiData.RigidTransform(5).ID = 'B[link_2-1:-:link_3-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(6).translation = [-2.8421709430404007e-13 -70.000000000000014 -2.8421709430404007e-14];  % mm
smiData.RigidTransform(6).angle = 2.0943951023931975;  % rad
smiData.RigidTransform(6).axis = [-0.57735026918962651 -0.57735026918962451 -0.57735026918962629];
smiData.RigidTransform(6).ID = 'F[link_2-1:-:link_3-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(7).translation = [-6.2450045135165055e-13 0 180];  % mm
smiData.RigidTransform(7).angle = 3.463725763227478e-15;  % rad
smiData.RigidTransform(7).axis = [-0 -1 0];
smiData.RigidTransform(7).ID = 'B[link_3-1:-:link_4-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(8).translation = [-2.0874601832531051e-10 240 8.99907334713151e-15];  % mm
smiData.RigidTransform(8).angle = 2.0943951023936975;  % rad
smiData.RigidTransform(8).axis = [0.57735026918979293 -0.57735026918929133 0.57735026918979293];
smiData.RigidTransform(8).ID = 'F[link_3-1:-:link_4-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(9).translation = [3.0198066269804258e-11 0 49.999999999999993];  % mm
smiData.RigidTransform(9).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(9).axis = [1 0 -3.019962752093292e-13];
smiData.RigidTransform(9).ID = 'B[link_4-1:-:link_5-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(10).translation = [-70.000000000000085 2.2737367544323206e-13 50.000000000000014];  % mm
smiData.RigidTransform(10).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(10).axis = [-1 -9.8858262784250075e-34 3.1441733855524538e-17];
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
smiData.Solid(1).mass = 1.3160030993727418;  % kg
smiData.Solid(1).CoM = [-6.0099262806883327e-07 8.3553211055538501 9.0266014173086511];  % mm
smiData.Solid(1).MoI = [3191.137341817222 2119.921303110762 2799.5915586012466];  % kg*mm^2
smiData.Solid(1).PoI = [99.252048796804004 -4.4295968045647808e-05 0.00014648691570115887];  % kg*mm^2
smiData.Solid(1).color = [1 0.50196078431372548 0.50196078431372548];
smiData.Solid(1).opacity = 1;
smiData.Solid(1).ID = 'link_1*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(2).mass = 2.8283635973415766;  % kg
smiData.Solid(2).CoM = [-112.50000000000001 0 8.0157826313016477e-05];  % mm
smiData.Solid(2).MoI = [4253.33307485151 27237.22273659565 26685.953759981567];  % kg*mm^2
smiData.Solid(2).PoI = [-0.00010810434243920567 0 0.0023836802218498414];  % kg*mm^2
smiData.Solid(2).color = [0.50196078431372548 1 0.50196078431372548];
smiData.Solid(2).opacity = 1;
smiData.Solid(2).ID = 'link_2*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(3).mass = 0.9099869847333486;  % kg
smiData.Solid(3).CoM = [-0.10648151885515576 -1.186385397089006e-05 -28.60733888305187];  % mm
smiData.Solid(3).MoI = [4862.2355287144992 2354.4021989616249 7017.5810477651539];  % kg*mm^2
smiData.Solid(3).PoI = [0.00026565977452095872 -0.6184679078374381 -0.00086499913416216237];  % kg*mm^2
smiData.Solid(3).color = [0.50196078431372548 0.50196078431372548 0.50196078431372548];
smiData.Solid(3).opacity = 1;
smiData.Solid(3).ID = 'link_0*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(4).mass = 1.6445190970699819;  % kg
smiData.Solid(4).CoM = [-2.7474213777959985e-06 152.06848033691421 20.211431065598934];  % mm
smiData.Solid(4).MoI = [9690.3838818511758 3946.1879783390532 7875.2163436455139];  % kg*mm^2
smiData.Solid(4).PoI = [2171.5328257445872 0.00070327846482935361 -0.00021071731530888978];  % kg*mm^2
smiData.Solid(4).color = [1 1 0.50196078431372548];
smiData.Solid(4).opacity = 1;
smiData.Solid(4).ID = 'link_4*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(5).mass = 2.1013997441711072;  % kg
smiData.Solid(5).CoM = [4.2168877396721654e-06 -5.6528905932263696 53.820097812941604];  % mm
smiData.Solid(5).MoI = [11654.768416139836 11223.146602433819 3141.7446456371313];  % kg*mm^2
smiData.Solid(5).PoI = [-639.32327551946173 0.00071267626265496557 0.00056578600526865572];  % kg*mm^2
smiData.Solid(5).color = [0.50196078431372548 0.50196078431372548 1];
smiData.Solid(5).opacity = 1;
smiData.Solid(5).ID = 'link_3*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(6).mass = 0.68384657036316021;  % kg
smiData.Solid(6).CoM = [-61.179475622743453 -2.0892401877879249e-06 4.7776830083011097];  % mm
smiData.Solid(6).MoI = [649.48060333158605 1120.9280614081374 1045.8444066693428];  % kg*mm^2
smiData.Solid(6).PoI = [6.4111566979995231e-05 28.818016600207077 -3.0933301884392894e-05];  % kg*mm^2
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

smiData.RevoluteJoint(1).Rz.Pos = -1.7856484904305482e-13;  % deg
smiData.RevoluteJoint(1).ID = '[link_0-1:-:link_1-1]';

smiData.RevoluteJoint(2).Rz.Pos = -7.1807383043401821e-11;  % deg
smiData.RevoluteJoint(2).ID = '[link_1-1:-:link_2-1]';

smiData.RevoluteJoint(3).Rz.Pos = 4.0866105356651936e-13;  % deg
smiData.RevoluteJoint(3).ID = '[link_2-1:-:link_3-1]';

smiData.RevoluteJoint(4).Rz.Pos = -89.999999999965567;  % deg
smiData.RevoluteJoint(4).ID = '[link_3-1:-:link_4-1]';

smiData.RevoluteJoint(5).Rz.Pos = 89.999999999949992;  % deg
smiData.RevoluteJoint(5).ID = '[link_4-1:-:link_5-1]';

