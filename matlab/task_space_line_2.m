function [q, dq] = task_space_line_2(A, B, vA, vB, aA, aB, t0, tf, t, dir_A, dir_B)
    A = A(:);    
    B = B(:);    
    dir_A = dir_A(:); 
    dir_B = dir_B(:);
             
    L = norm(B - A);
    active_mask = (t >= t0) & (t <= tf);

    % Tính b??c th?i gian dt ph?c v? tích phân s? h?c
    if length(t) > 1
        dt = t(2) - t(1);
    else
        dt = 0.01; % Giá tr? m?c ??nh n?u vector th?i gian quá ng?n
    end

    M = [1,  t0,  t0^2,   t0^3,    t0^4,     t0^5;
         0,  1,   2*t0,   3*t0^2,  4*t0^3,   5*t0^4;
         0,  0,   2,      6*t0,    12*t0^2,  20*t0^3;  
         1,  tf,  tf^2,   tf^3,    tf^4,     tf^5;
         0,  1,   2*tf,   3*tf^2,  4*tf^3,   5*tf^4;
         0,  0,   2,      6*tf,    12*tf^2,  20*tf^3];

    V = [0; vA; aA; L; vB; aB];
    a = M \ V; 
    
    t_calc = max(t0, min(t, tf));
    
    s_t   = a(1) + a(2)*t_calc + a(3)*t_calc.^2 + a(4)*t_calc.^3 + a(5)*t_calc.^4 + a(6)*t_calc.^5;
    ds_t  = (a(2) + 2*a(3)*t_calc + 3*a(4)*t_calc.^2 + 4*a(5)*t_calc.^3 + 5*a(6)*t_calc.^4) .* active_mask;
    dds_t = (2*a(3) + 6*a(4)*t_calc + 12*a(5)*t_calc.^2 + 20*a(6)*t_calc.^3) .* active_mask;
   
    vx_t = (ds_t / L) * (B(1) - A(1));
    vy_t = (ds_t / L) * (B(2) - A(2));
    vz_t = (ds_t / L) * (B(3) - A(3));

    num_points = length(t);
    q = zeros(5, num_points);
    dq = zeros(5, num_points);
    ddq = zeros(5, num_points);
    
    for i = 1:num_points
        
        % Tính toán các thông s? ??ng h?c không gian t?i b??c i
        x = A(1) + (s_t(i) / L) * (B(1) - A(1));
        y = A(2) + (s_t(i) / L) * (B(2) - A(2));
        z = A(3) + (s_t(i) / L) * (B(3) - A(3));

        ratio = s_t(i) / L; 
        d_ratio = ds_t(i) / L; 
        
        dir_t = (1 - ratio) * dir_A + ratio * dir_B;
        norm_dir = norm(dir_t);
        u_t = dir_t / norm_dir; 
        
        % -----------------------------------------------------------------
        % THAY ??I C?T LÕI: Xác ??nh góc kh?p q(:, i)
        % -----------------------------------------------------------------
        if i == 1
            % ?i?m ??u tiên: B?t bu?c dùng ??ng h?c ngh?ch ?? l?y tr?ng thái g?c
            [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(x, y, z, u_t(1), u_t(2), u_t(3));
            q(:, i) = [q_1; q_2; q_3; q_4; q_5];
        else
            % T? ?i?m th? 2: Tích phân Euler t? góc kh?p và v?n t?c kh?p c?a b??c tr??c
            q(:, i) = q(:, i-1) + dq(:, i-1) * dt;
        end
        
        % Trích xu?t giá tr? kh?p hi?n t?i ?? tính toán ma tr?n Jacobian
        q_1 = q(1, i); q_2 = q(2, i); q_3 = q(3, i); q_4 = q(4, i); q_5 = q(5, i);
        % -----------------------------------------------------------------
        
        % Tính v?n t?c góc c?a end-effector
        d_dir_t = d_ratio * (dir_B - dir_A);
        dot_product = dot(d_dir_t, u_t);
        du_t = (d_dir_t - dot_product * u_t) / norm_dir;
        w = cross(u_t, du_t);
        
        % T?o vector v?n t?c không gian 6x1
        v_p = [vx_t(i); vy_t(i); vz_t(i); w(1); w(2); w(3)]; 
        
        % Tính Jacobian d?a trên c?u hình q v?a c?p nh?t
        J = robot_jacobian(q_1, q_2, q_3, q_4, q_5);
        lambda = 0.05; 

        % Gi?i DLS ngh?ch ??o Jacobian ?? tìm dq
        J_dls = (J' * J + lambda^2 * eye(5)) \ J';
        dq(:, i) = J_dls * v_p;
    end
    
    % Tính gia t?c kh?p ddq b?ng ??o hàm s? h?c c?a dq theo th?i gian t
    if num_points > 1
        for j = 1:5
            ddq(j, :) = gradient(dq(j, :), t);
        end
    end
   
    % Áp d?ng active_mask ?? ép dq và ddq b?ng 0 khi ngoài kho?ng t0 -> tf
    mask_row = active_mask(:)'; 
    for j = 1:5
        dq(j, :) = dq(j, :) .* mask_row;
        ddq(j, :) = ddq(j, :) .* mask_row;
    end
end