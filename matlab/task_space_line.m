function [q, dq] = task_space_line(A, B, vA, vB, aA, aB, t0, tf, t, dir_A, dir_B)
    A = A(:);    
    B = B(:);    
    dir_A = dir_A(:); 
    dir_B = dir_B(:);
             
    L = norm(B - A);
    num_points = length(t);
    
    if L < 1e-6
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(A(1), A(2), A(3), dir_A(1), dir_A(2), dir_A(3));
        
        q = repmat([q_1; q_2; q_3; q_4; q_5], 1, num_points);
        
        dq = zeros(5, num_points);
        
        return; 
    end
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

    num_points = length(t);
    q = zeros(5, num_points);
    dq = zeros(5, num_points);
    
    dir_A = dir_A / norm(dir_A);
    dir_B = dir_B / norm(dir_B);

    
    cos_theta = dot(dir_A, dir_B);
    cos_theta = max(min(cos_theta, 1), -1); 
    theta = acos(cos_theta);

    if abs(theta) < 1e-6
        k = [0; 0; 1]; 
        theta = 0;
    elseif abs(theta - pi) < 1e-6
        k = cross(dir_A, [1; 0; 0]);
        if norm(k) < 1e-6, k = cross(dir_A, [0; 1; 0]); end
        k = k / norm(k);
    else
        k = cross(dir_A, dir_B);
        k = k / norm(k); 
    end
    J_dls = zeros(5, 6); 
    J = zeros(6, 5);
    v_p = zeros(6, 1);
    for i = 1:num_points
       
        x = A(1) + (s_t(i) / L) * (B(1) - A(1));
        y = A(2) + (s_t(i) / L) * (B(2) - A(2));
        z = A(3) + (s_t(i) / L) * (B(3) - A(3));

        
        ratio = s_t(i) / L; 
        d_ratio = ds_t(i) / L; 
        
        
        alpha = ratio * theta;
        u_t = dir_A * cos(alpha) + cross(k, dir_A) * sin(alpha);
        u_t = u_t / norm(u_t); 
        
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(x, y, z, u_t(1), u_t(2), u_t(3));
        q(:, i) = [q_1; q_2; q_3; q_4; q_5];
        
        w = d_ratio * theta * k;
        
        v_p = [vx_t(i); vy_t(i); vz_t(i); w(1); w(2); w(3)];
        
        J = robot_jacobian(q_1, q_2, q_3, q_4, q_5);

        dq(:, i) = J_dls * v_p;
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
    
    q1 = q(1, :); q2 = q(2, :); q3 = q(3, :); q4 = q(4, :); q5 = q(5, :);
    dq1 = dq(1, :); dq2 = dq(2, :); dq3 = dq(3, :); dq4 = dq(4, :); dq5 = dq(5, :);
    
    q = [q1; q2; q3; q4; q5];
    dq = [dq1; dq2; dq3; dq4; dq5];
end