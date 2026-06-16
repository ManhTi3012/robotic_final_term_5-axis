function [q, dq] = task_space_line(A, B, vA, vB, t0, tf, t, dir_A, dir_B)
    A = A(:);    
    B = B(:);    
    dir_A = dir_A(:); 
    dir_B = dir_B(:);
             
    L = norm(B - A);
    active_mask = (t >= t0) & (t <= tf);

    M = [1,  t0,  t0^2,   t0^3;
         0,  1,   2*t0,   3*t0^2;      
         1,  tf,  tf^2,   tf^3;
         0,  1,   2*tf,   3*tf^2;
         ];
    V = [0; vA; L; vB];
    a = M \ V; 
    a0 = a(1); a1 = a(2); a2 = a(3); a3 = a(4);
    
    t_calc = max(t0, min(t, tf));
    
  
    s_t = a3*t_calc.^3 + a2*t_calc.^2 + a1*t_calc + a0;
    ds_t = 3*a3*t_calc.^2 + 2*a2*t_calc + a1;

   
    vx_t = (ds_t / L) * (B(1) - A(1));
    vy_t = (ds_t / L) * (B(2) - A(2));
    vz_t = (ds_t / L) * (B(3) - A(3));

    num_points = length(t);
    q = zeros(5, num_points);
    dq = zeros(5, num_points);
    
    for i = 1:num_points
       
        x = A(1) + (s_t(i) / L) * (B(1) - A(1));
        y = A(2) + (s_t(i) / L) * (B(2) - A(2));
        z = A(3) + (s_t(i) / L) * (B(3) - A(3));

        
        ratio = s_t(i) / L; 
        d_ratio = ds_t(i) / L; 
        
        dir_t = (1 - ratio) * dir_A + ratio * dir_B;
        norm_dir = norm(dir_t);
        u_t = dir_t / norm_dir; 
        
        
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(x, y, z, u_t(1), u_t(2), u_t(3));
        q(:, i) = [q_1; q_2; q_3; q_4; q_5];
        
       
        d_dir_t = d_ratio * (dir_B - dir_A);
        dot_product = dot(d_dir_t, u_t);
        du_t = (d_dir_t - dot_product * u_t) / norm_dir;
        w = cross(u_t, du_t);
        
        
        v_p = [vx_t(i); vy_t(i); vz_t(i); w(1); w(2); w(3)]; 
        
        
        J = robot_jacobian(q_1, q_2, q_3, q_4, q_5);
        lambda = 0.05; 

        J_dls = (J' * J + lambda^2 * eye(5)) \ J';

        dq(:, i) = J_dls * v_p;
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