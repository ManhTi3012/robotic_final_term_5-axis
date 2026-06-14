function [q] = dong_hoc_nguoc(p_E, R_E)
     
    a5 = 0.07;
    q = [q1, q2, q3, q4, q5];
    % toa do diem trung gian B trong khau cuoi
    u_5_B = [0, 0, -a5];
    
    p_B = p_E + R_E * u_5_B;
    
    
    
    
end