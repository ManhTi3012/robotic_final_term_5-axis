function J = robot_jacobian(q1, q2, q3, q4, q5)
    % Kh?i t?o thông s? d?a trên file dong_hoc_thuan.m
    d1 = 0.08; d2 = 0.125; a2 = 0.4; d3 = 0.125; d4 = 0.4; a5 = 0.07;
    
    DH_Table = [
        q1          ,d1    ,0      ,pi/2;
        -q2         ,d2    ,a2     ,pi;
        q3+pi/2     ,d3    ,0      ,pi/2;
        q4+pi       ,d4    ,0      ,pi/2;
        q5+pi/2     ,0     ,a5     ,pi
    ];


    T = zeros(4, 4, 6);
    T(:, :, 1) = eye(4); 
    
    T_curr = eye(4);
    for i = 1:5
        theta = DH_Table(i, 1); 
        d = DH_Table(i, 2);
        a = DH_Table(i, 3); 
        alpha = DH_Table(i, 4);

        H = [ cos(theta), -sin(theta)*cos(alpha),  sin(theta)*sin(alpha), a*cos(theta);
              sin(theta),  cos(theta)*cos(alpha), -cos(theta)*sin(alpha), a*sin(theta);
                       0,             sin(alpha),             cos(alpha),           d;
                       0,                      0,                      0,           1 ];
        T_curr = T_curr * H;
        T(:, :, i+1) = T_curr; 
    end
    % V? trí c?a khâu tác ??ng cu?i (End-effector)
    P_e = T(1:3, 4, 6);
    
    J = zeros(6, 5);
    for i = 1:5
        
        Z_i_minus_1 = T(1:3, 3, i);
        
        % V? trí g?c t?a ?? c?a kh?p th? i
        P_i_minus_1 = T(1:3, 4, i);
        
        % Tính các c?t c?a ma tr?n Jacobian cho kh?p quay (Revolute joint)
        J_v = cross(Z_i_minus_1, (P_e - P_i_minus_1)); % Ph?n t?nh ti?n
        J_w = Z_i_minus_1;                           % Ph?n góc
        
        % Chú ý: Vì q2 trong b?ng DH b? nhân v?i -1, ta c?n ??o chi?u c?t 2
        if i == 2
            J_v = -J_v;
            J_w = -J_w;
        end
        
        J(:, i) = [J_v; J_w];
    end
end