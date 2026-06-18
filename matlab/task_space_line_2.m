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
   
    % Không c?n ds_t, vx_t, vy_t, vz_t n?a vì ta ??o hàm q tr?c ti?p theo t
    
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
    

    for i = 1:num_points
        x = A(1) + (s_t(i) / L) * (B(1) - A(1));
        y = A(2) + (s_t(i) / L) * (B(2) - A(2));
        z = A(3) + (s_t(i) / L) * (B(3) - A(3));
        
        ratio = s_t(i) / L; 
        
        alpha = ratio * theta;
        u_t = dir_A * cos(alpha) + cross(k, dir_A) * sin(alpha);
        u_t = u_t / norm(u_t); 
        
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(x, y, z, u_t(1), u_t(2), u_t(3));
        q(:, i) = [q_1; q_2; q_3; q_4; q_5];

    end
    
    q1 = q(1, :); q2 = q(2, :); q3 = q(3, :); q4 = q(4, :); q5 = q(5, :);
    dq1 = dq(1, :); dq2 = dq(2, :); dq3 = dq(3, :); dq4 = dq(4, :); dq5 = dq(5, :);
    
    q = [q1; q2; q3; q4; q5];
    dq = [dq1; dq2; dq3; dq4; dq5];
end