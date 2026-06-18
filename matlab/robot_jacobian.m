function J_a = robot_jacobian(q1, q2, q3, q4, q5)
  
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

    P_e = T(1:3, 4, 6);
    
    J_g = zeros(6, 5);
    for i = 1:5
        
        Z_i_minus_1 = T(1:3, 3, i);
        P_i_minus_1 = T(1:3, 4, i);
        
        J_v = cross(Z_i_minus_1, (P_e - P_i_minus_1));
        J_w = Z_i_minus_1;                       
        
        if i == 2
            J_v = -J_v;
            J_w = -J_w;
        end
        
        J_g(:, i) = [J_v; J_w];
    end
    
    % Trích xu?t vector h??ng u c?a khâu cu?i (L?y tr?c X - c?t 1)
    u = T(1:3, 1, 6); 
    
    ux = u(1);
    uy = u(2);
    uz = u(3);
    
    xy_sq = ux^2 + uy^2;
    xy_norm = sqrt(xy_sq);
    
    if xy_sq > 1e-6
        M = [ -(ux*uz)/xy_sq,   -(uy*uz)/xy_sq,  1;
               uy/xy_norm,       -ux/xy_norm,     0 ];
    else
        M = zeros(2, 3);
    end
    
    J_v_all = J_g(1:3, :);
    J_w_all = J_g(4:6, :);
    
    J_a = [J_v_all; 
           M * J_w_all];
           
end