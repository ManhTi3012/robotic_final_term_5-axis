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
smiData.RigidTransform(4).translation = [-400.00000000000006 -1.5347723092418164e-12 54.999999999999744];  % mm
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
smiData.RigidTransform(6).translation = [-2.7000623958883807e-13 -69.999999999999972 -4.9737991503207013e-14];  % mm
smiData.RigidTransform(6).angle = 2.0943951023931975;  % rad
smiData.RigidTransform(6).axis = [-0.57735026918962651 -0.57735026918962451 -0.57735026918962629];
smiData.RigidTransform(6).ID = 'F[link_2-1:-:link_3-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(7).translation = [-6.2450045135165055e-13 0 180.00000000000011];  % mm
smiData.RigidTransform(7).angle = 3.463725763227478e-15;  % rad
smiData.RigidTransform(7).axis = [-0 -1 0];
smiData.RigidTransform(7).ID = 'B[link_3-1:-:link_4-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(8).translation = [-1.9132920051612816e-10 219.99999999999966 -9.2076226925400594e-15];  % mm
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
smiData.RigidTransform(10).translation = [-70.000000000000057 2.5579538487363607e-13 50];  % mm
smiData.RigidTransform(10).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(10).axis = [-1 5.521613276660736e-34 -7.8105776115333996e-18];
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
smiData.Solid(1).mass = 1.3160030993727421;  % kg
smiData.Solid(1).CoM = [-6.0099262806883317e-07 8.3553211055538483 9.0266014173086511];  % mm
smiData.Solid(1).MoI = [3191.137341817222 2119.921303110762 2799.5915586012466];  % kg*mm^2
smiData.Solid(1).PoI = [99.252048796804004 -4.4295968045647815e-05 0.00014648691570115887];  % kg*mm^2
smiData.Solid(1).color = [1 0.50196078431372548 0.50196078431372548];
smiData.Solid(1).opacity = 1;
smiData.Solid(1).ID = 'link_1*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(2).mass = 4.2028277738547928;  % kg
smiData.Solid(2).CoM = [-200 -7.0348671538832415e-13 0];  % mm
smiData.Solid(2).MoI = [5971.3982156433085 94123.671336199972 93572.338694247548];  % kg*mm^2
smiData.Solid(2).PoI = [-0.00019218549908157673 0 0.0018378679578112433];  % kg*mm^2
smiData.Solid(2).color = [0.50196078431372548 1 0.50196078431372548];
smiData.Solid(2).opacity = 1;
smiData.Solid(2).ID = 'link_2*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(3).mass = 0.90998698473334849;  % kg
smiData.Solid(3).CoM = [-0.10648151885515558 -1.1863853970761892e-05 -28.607338883051874];  % mm
smiData.Solid(3).MoI = [4862.2355287144983 2354.4021989616249 7017.581047765153];  % kg*mm^2
smiData.Solid(3).PoI = [0.00026565977452371601 -0.61846790783743522 -0.00086499913416217256];  % kg*mm^2
smiData.Solid(3).color = [0.50196078431372548 0.50196078431372548 0.50196078431372548];
smiData.Solid(3).opacity = 1;
smiData.Solid(3).ID = 'link_0*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(4).mass = 1.6085903444416443;  % kg
smiData.Solid(4).CoM = [-2.6907130901445768e-06 136.36598534338452 19.099351181607812];  % mm
smiData.Solid(4).MoI = [8278.2738653976267 3829.4796568203919 6530.9006554906427];  % kg*mm^2
smiData.Solid(4).PoI = [1834.7430151052831 0.00059820601645793538 -0.00016801833149928807];  % kg*mm^2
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

smiData.RevoluteJoint(5).Rz.Pos = 89.99999999995002;  % deg
smiData.RevoluteJoint(5).ID = '[link_4-1:-:link_5-1]';

