function [q, dq] = task_space_line_2(A, B, vA, vB, aA, aB, t0, tf, t, dir_A, dir_B)
    A = A(:);    
    B = B(:);    
    dir_A = dir_A(:); 
    dir_B = dir_B(:);
             
    L = norm(B - A);
    num_points = length(t);
    
    active_mask = (t >= t0) & (t <= tf);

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
   
    vx_t = (ds_t / L) * (B(1) - A(1));
    vy_t = (ds_t / L) * (B(2) - A(2));
    vz_t = (ds_t / L) * (B(3) - A(3));
    
    q = zeros(5, num_points);
    dq = zeros(5, num_points);
    
    dir_A = dir_A / norm(dir_A);
    dir_B = dir_B / norm(dir_B);
    
    yaw_A = atan2(dir_A(2), dir_A(1));
    pitch_A = asin(dir_A(3));
    phi_i = [yaw_A; pitch_A]; 
    
    yaw_B = atan2(dir_B(2), dir_B(1));
    pitch_B = asin(dir_B(3));
    
    delta_yaw = yaw_B - yaw_A;
    if delta_yaw > pi
        delta_yaw = delta_yaw - 2*pi;
    elseif delta_yaw < -pi
        delta_yaw = delta_yaw + 2*pi;
    end
    delta_pitch = pitch_B - pitch_A;
    
    delta_phi = [delta_yaw; delta_pitch];

    for i = 1:num_points
        
        x = A(1) + (s_t(i) / L) * (B(1) - A(1));
        y = A(2) + (s_t(i) / L) * (B(2) - A(2));
        z = A(3) + (s_t(i) / L) * (B(3) - A(3));
        
        ratio = s_t(i) / L; 
        d_ratio = ds_t(i) / L; 
        
        phi_e = phi_i + ratio * delta_phi;
        d_phi_e = d_ratio * delta_phi;
        
        yaw_t = phi_e(1);
        pitch_t = phi_e(2);
        d_yaw_t = d_phi_e(1);
        d_pitch_t = d_phi_e(2);
        
        ux = cos(pitch_t) * cos(yaw_t);
        uy = cos(pitch_t) * sin(yaw_t);
        uz = sin(pitch_t);
        
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(x, y, z, ux, uy, uz);
        q(:, i) = [q_1; q_2; q_3; q_4; q_5];
        
        v_p = [vx_t(i); vy_t(i); vz_t(i); d_yaw_t; d_pitch_t]; 
        
        J = robot_jacobian(q_1, q_2, q_3, q_4, q_5);
        
        % Dùng ngh?ch ??o tr?c ti?p ?? ??t ?? chính xác t?i ?a
        dq(:, i) = J \ v_p;
        
        % Kh? l?i v?n t?c kh?p 4 khi kh?p 5 g?n nh? ph?ng
        if abs(q_5) < 1e-3
            dq(4, i) = 0;
        end
    end
      
    mask_row = active_mask(:)'; 
    for j = 1:5
        dq(j, :) = dq(j, :) .* mask_row;
    end
    
    q1 = q(1, :); q2 = q(2, :); q3 = q(3, :); q4 = q(4, :); q5 = q(5, :);
    dq1 = dq(1, :); dq2 = dq(2, :); dq3 = dq(3, :); dq4 = dq(4, :); dq5 = dq(5, :);
    
    q = [q1; q2; q3; q4; q5];
    dq = [dq1; dq2; dq3; dq4; dq5];
end