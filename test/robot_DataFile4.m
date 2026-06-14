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
smiData.RigidTransform(2).translation = [6.0396132539608516e-14 -79.999999999992895 -20.000000000049155];  % mm
smiData.RigidTransform(2).angle = 2.0943951023927858;  % rad
smiData.RigidTransform(2).axis = [-0.57735026918948917 -0.57735026918948917 -0.57735026918989885];
smiData.RigidTransform(2).ID = 'F[link_0-1:-:link_1-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(3).translation = [0 -4.2577052994374753e-11 50.000000000007113];  % mm
smiData.RigidTransform(3).angle = 3.141592653589083;  % rad
smiData.RigidTransform(3).axis = [-1 -1.9707078312445451e-29 5.5511151672097731e-17];
smiData.RigidTransform(3).ID = 'B[link_1-1:-:link_2-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(4).translation = [-399.99999999999966 -1.5916157281026244e-12 55.000000000000014];  % mm
smiData.RigidTransform(4).angle = 7.8553673000164053e-15;  % rad
smiData.RigidTransform(4).axis = [0.52999894000318137 -0.84799830400508724 -1.7652510786553746e-15];
smiData.RigidTransform(4).ID = 'F[link_1-1:-:link_2-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(5).translation = [0 -1.9428902930940239e-13 54.999999999999993];  % mm
smiData.RigidTransform(5).angle = 3.4914813388431334e-15;  % rad
smiData.RigidTransform(5).axis = [1 0 0];
smiData.RigidTransform(5).ID = 'B[link_2-1:-:link_3-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(6).translation = [-2.2737367544323206e-13 -70.000000000000014 7.1054273576010019e-14];  % mm
smiData.RigidTransform(6).angle = 2.0943951023931975;  % rad
smiData.RigidTransform(6).axis = [-0.57735026918962651 -0.57735026918962451 -0.57735026918962629];
smiData.RigidTransform(6).ID = 'F[link_2-1:-:link_3-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(7).translation = [-6.3837823915946501e-13 0 179.99999999999994];  % mm
smiData.RigidTransform(7).angle = 3.4914813388431578e-15;  % rad
smiData.RigidTransform(7).axis = [-0 -1 0];
smiData.RigidTransform(7).ID = 'B[link_3-1:-:link_4-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(8).translation = [1.1305475833646014e-10 -219.99999999999989 -1.2484745379036165e-14];  % mm
smiData.RigidTransform(8).angle = 2.0943951023928986;  % rad
smiData.RigidTransform(8).axis = [-0.57735026918952692 -0.57735026918982368 -0.57735026918952681];
smiData.RigidTransform(8).ID = 'F[link_3-1:-:link_4-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(9).translation = [2.9837243786801082e-11 0 -49.999999999999986];  % mm
smiData.RigidTransform(9).angle = 5.9691728672398442e-13;  % rad
smiData.RigidTransform(9).axis = [-0 -1 0];
smiData.RigidTransform(9).ID = 'B[link_4-1:-:link_5-1]';

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(10).translation = [-69.999999999999943 2.1316282072803006e-13 49.999999999999986];  % mm
smiData.RigidTransform(10).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(10).axis = [-1 -1.3397962964083469e-33 3.6603227950674396e-17];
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
smiData.Solid(1).mass = 0.90998698473334849;  % kg
smiData.Solid(1).CoM = [-0.1064815188551556 -1.1863853971310023e-05 -28.607338883051874];  % mm
smiData.Solid(1).MoI = [4862.2355287144983 2354.4021989616249 7017.581047765153];  % kg*mm^2
smiData.Solid(1).PoI = [0.00026565977452402848 -0.6184679078374351 -0.00086499913416212171];  % kg*mm^2
smiData.Solid(1).color = [0.50196078431372548 0.50196078431372548 0.50196078431372548];
smiData.Solid(1).opacity = 1;
smiData.Solid(1).ID = 'link_0*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(2).mass = 1.3160030993727418;  % kg
smiData.Solid(2).CoM = [6.0098219406720893e-07 -8.3553211055527399 -10.973398582690226];  % mm
smiData.Solid(2).MoI = [3191.137341817222 2119.9213031109034 2799.5915586011047];  % kg*mm^2
smiData.Solid(2).PoI = [-99.252048797288992 4.4295844016675189e-05 0.00014648557687751493];  % kg*mm^2
smiData.Solid(2).color = [1 0.50196078431372548 0.50196078431372548];
smiData.Solid(2).opacity = 1;
smiData.Solid(2).ID = 'link_1*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(3).mass = 4.2028277738547928;  % kg
smiData.Solid(3).CoM = [-199.99999999999997 -7.0348671540754458e-13 0];  % mm
smiData.Solid(3).MoI = [5971.3982156433085 94123.671336199972 93572.338694247548];  % kg*mm^2
smiData.Solid(3).PoI = [-0.00019218549908157714 0 0.0018378679578112435];  % kg*mm^2
smiData.Solid(3).color = [0.50196078431372548 1 0.50196078431372548];
smiData.Solid(3).opacity = 1;
smiData.Solid(3).ID = 'link_2*:*Default';

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(4).mass = 0.68384657036316021;  % kg
smiData.Solid(4).CoM = [-61.179475622743453 -2.0892401877879249e-06 4.7776830083011097];  % mm
smiData.Solid(4).MoI = [649.48060333158605 1120.9280614081376 1045.844406669343];  % kg*mm^2
smiData.Solid(4).PoI = [6.4111566979995244e-05 28.818016600207077 -3.0933301884392887e-05];  % kg*mm^2
smiData.Solid(4).color = [0.50196078431372548 1 1];
smiData.Solid(4).opacity = 1;
smiData.Solid(4).ID = 'link_5*:*Default';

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
smiData.Solid(6).mass = 1.6085903444416443;  % kg
smiData.Solid(6).CoM = [-2.6905245002386543e-06 -136.36598534338452 -19.099351181607826];  % mm
smiData.Solid(6).MoI = [8278.2738653976303 3829.4796568203928 6530.9006554906446];  % kg*mm^2
smiData.Solid(6).PoI = [1834.743015105284 -0.00059820856799765762 0.00016802450164651002];  % kg*mm^2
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

smiData.RevoluteJoint(1).Rz.Pos = -179.99999999999983;  % deg
smiData.RevoluteJoint(1).ID = '[link_0-1:-:link_1-1]';

smiData.RevoluteJoint(2).Rz.Pos = -1.8129161684342124e-13;  % deg
smiData.RevoluteJoint(2).ID = '[link_1-1:-:link_2-1]';

smiData.RevoluteJoint(3).Rz.Pos = 3.8187853988792452e-13;  % deg
smiData.RevoluteJoint(3).ID = '[link_2-1:-:link_3-1]';

smiData.RevoluteJoint(4).Rz.Pos = 90.000000000034035;  % deg
smiData.RevoluteJoint(4).ID = '[link_3-1:-:link_4-1]';

smiData.RevoluteJoint(5).Rz.Pos = 90.00000000002926;  % deg
smiData.RevoluteJoint(5).ID = '[link_4-1:-:link_5-1]';

