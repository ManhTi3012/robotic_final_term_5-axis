function [q, dq] = task_space_line_2(A, B, vA, vB, aA, aB, t0, tf, t, dir_A, dir_B)
    A = A(:);    
    B = B(:);    
    dir_A = dir_A(:); 
    dir_B = dir_B(:);
             
    L = norm(B - A);
    num_points = length(t);
    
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
    ds_t  = a(2) + 2*a(3)*t_calc + 3*a(4)*t_calc.^2 + 4*a(5)*t_calc.^3 + 5*a(6)*t_calc.^4;
   
    vx_t = (ds_t / L) * (B(1) - A(1));
    vy_t = (ds_t / L) * (B(2) - A(2));
    vz_t = (ds_t / L) * (B(3) - A(3));
    
    q = zeros(5, num_points);
    dq = zeros(5, num_points);
    
    dir_A = dir_A / norm(dir_A);
    dir_B = dir_B / norm(dir_B);

    for i = 1:num_points

        x = A(1) + (s_t(i) / L) * (B(1) - A(1));
        y = A(2) + (s_t(i) / L) * (B(2) - A(2));
        z = A(3) + (s_t(i) / L) * (B(3) - A(3));
        
        ratio = s_t(i) / L; 
        d_ratio = ds_t(i) / L; 
        
        v_t = (1 - ratio) * dir_A + ratio * dir_B;
        dv_t = d_ratio * (dir_B - dir_A);
        
        norm_v = norm(v_t);
        u_t = v_t / norm_v; 
        du_t = (dv_t - u_t * dot(u_t, dv_t)) / norm_v;
        
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(x, y, z, u_t(1), u_t(2), u_t(3));
        q(:, i) = [q_1; q_2; q_3; q_4; q_5];
        
        v_task = [vx_t(i); vy_t(i); vz_t(i); du_t(1); du_t(2); du_t(3)]; 
        
        J = robot_jacobian(q_1, q_2, q_3, q_4, q_5);
        
        dq(:, i) = pinv(J) * v_task;
        
%         if abs(q_5) < 1e-3
%             dq(4, i) = 0;
%         end
    end
      
end