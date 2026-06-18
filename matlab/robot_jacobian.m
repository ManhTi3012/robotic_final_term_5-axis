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
    
    % B??C 1: Tính Jacobian hình h?c (6x5)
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
    
    % B??C 2: Chuy?n sang Jacobian gi?i tích (5x5)
    
    % Trích xu?t vector h??ng u c?a khâu cu?i (m?c ??nh l?y tr?c Z c?a khâu 5).
    % L?U Ý: N?u trên chân robot c?a b?n, h??ng c?a bàn chân/tool n?m d?c theo 
    % tr?c X c?a khâu cu?i (do a5 = 0.07), hãy s?a dòng này thành: u = T(1:3, 1, 6);
    u = T(1:3, 3, 6); 
    
    ux = u(1);
    uy = u(2);
    uz = u(3);
    
    % Tính ma tr?n chuy?n ??i M (2x3) ánh x? t? [wx, wy, wz] sang [d_yaw, d_pitch]
    xy_sq = ux^2 + uy^2;
    xy_norm = sqrt(xy_sq);
    
    if xy_sq > 1e-6
        M = [ -(ux*uz)/xy_sq,   -(uy*uz)/xy_sq,  1;
               uy/xy_norm,       -ux/xy_norm,     0 ];
    else
        % X? lý ?i?m kì d? (singularity) khi vector u ch? th?ng ??ng (ux = 0, uy = 0)
        M = zeros(2, 3);
    end
    
    % Tách ph?n Jacobian t?nh ti?n (3x5) và ph?n Jacobian góc (3x5)
    J_v_all = J_g(1:3, :);
    J_w_all = J_g(4:6, :);
    
    % Ghép l?i thành Jacobian gi?i tích J_a (5x5)
    % [v_x; v_y; v_z; d_yaw; d_pitch] = J_a * [dq1; dq2; dq3; dq4; dq5]
    J_a = [J_v_all; 
           M * J_w_all];
           
end