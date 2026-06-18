function [q, dq] = task_space_line_2(A, B, vA, vB, aA, aB, t0, tf, t, dir_A, dir_B)
    A = A(:); B = B(:);    
    dir_A = dir_A(:) / norm(dir_A(:));
    dir_B = dir_B(:) / norm(dir_B(:));
             
    L = norm(B - A);
    num_points = length(t);
    active_mask = (t >= t0) & (t <= tf);

    if L < 1e-6
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(A(1), A(2), A(3), dir_A(1), dir_A(2), dir_A(3));
        q = repmat([q_1; q_2; q_3; q_4; q_5], 1, num_points);
        dq = zeros(5, num_points);
        return; 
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

    vx_t = (ds_t / L) * (B(1) - A(1));
    vy_t = (ds_t / L) * (B(2) - A(2));
    vz_t = (ds_t / L) * (B(3) - A(3));

    phi_i = [atan2(dir_A(2), dir_A(1)); acos(dir_A(3))];
    phi_f = [atan2(dir_B(2), dir_B(1)); acos(dir_B(3))];
    
    delta_phi = phi_f - phi_i;
    delta_phi(1) = atan2(sin(delta_phi(1)), cos(delta_phi(1))); % T?i ?u ???ng quay Yaw

    norm_phi = norm(delta_phi); 

    q = zeros(5, num_points);
    dq = zeros(5, num_points);
    J_dls = zeros(5, 6); 

    for i = 1:num_points
        x = A(1) + (s_t(i) / L) * (B(1) - A(1));
        y = A(2) + (s_t(i) / L) * (B(2) - A(2));
        z = A(3) + (s_t(i) / L) * (B(3) - A(3));

        s_phi_t = (s_t(i) / L) * norm_phi; 
        ds_phi_t = (ds_t(i) / L) * norm_phi;
        
        if norm_phi > 1e-6
            % phi_e = phi_i + [s(t) / ||phi_f - phi_i||] * (phi_f - phi_i)
            phi_e = phi_i + (s_phi_t / norm_phi) * delta_phi;
            
            % d_phi_e = 0 + [ds(t) / ||phi_f - phi_i||] * (phi_f - phi_i)
            d_phi_e = (ds_phi_t / norm_phi) * delta_phi; 
        else
            phi_e = phi_i;
            d_phi_e = [0; 0];
        end
        
        yaw = phi_e(1);
        pitch = phi_e(2);
        d_yaw = d_phi_e(1);
        d_pitch = d_phi_e(2);

        u_t = [cos(yaw)*sin(pitch); sin(yaw)*sin(pitch); cos(pitch)];
        
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(x, y, z, u_t(1), u_t(2), u_t(3));
        q(:, i) = [q_1; q_2; q_3; q_4; q_5];
        

        w = [ -d_pitch * sin(yaw);
               d_pitch * cos(yaw);
               d_yaw ];
        

        v_p = [vx_t(i); vy_t(i); vz_t(i); w(1); w(2); w(3)]; 

        J = robot_jacobian(q_1, q_2, q_3, q_4, q_5);
        lambda = 0.05;
        J_dls = (J' * J + lambda^2 * eye(5)) \ J';
        dq(:, i) = J_dls * v_p;
        
        if abs(q_5) < 1e-3
            dq(4, i) = 0;
        end
    end
    
    mask_row = active_mask(:)'; 
    for j = 1:5
        dq(j, :) = dq(j, :) .* mask_row;
    end
end