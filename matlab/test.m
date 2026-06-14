[x, y, z, R] = dong_hoc_thuan(0, 0, 0, 0, 0)
[xf, yf, zf, vxf, vyf, vzf] = forward_kinematic(0, -pi/2, 0, 0, 0)
% 1. ??t v? trí mong mu?n (x, y, z)
p_E_mong_muon = [0.87; 0; 0.08];

R_E_mong_muon = [1 , -0 , -0;
                 0 , 0 , -1;
                 0 , 1 , 0];


q_ket_qua = dong_hoc_nguoc(p_E_mong_muon, R_E_mong_muon);


disp(q_ket_qua);