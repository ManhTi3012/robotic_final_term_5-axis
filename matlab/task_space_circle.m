function [q] = task_space_circle(A, B, C, vA, vB, aA, aB, t0, tf, t, dir_A, dir_B)

    A = A(:); B = B(:); C = C(:);
    dir_A = dir_A(:) / norm(dir_A);
    dir_B = dir_B(:) / norm(dir_B);

    r = norm(A(1:2) - C(1:2));
    
    psi_0 = atan2(A(2) - C(2), A(1) - C(1));
    psi_f = atan2(B(2) - C(2), B(1) - C(1));
    
    d_psi = atan2(sin(psi_f - psi_0), cos(psi_f - psi_0));
    psi_f_calc = psi_0 + d_psi;
    
    s0 = r * psi_0;
    sf = r * psi_f_calc;
    end


    M = [1,  t0,  t0^2,   t0^3,    t0^4,     t0^5;
         0,  1,   2*t0,   3*t0^2,  4*t0^3,   5*t0^4;
         0,  0,   2,      6*t0,    12*t0^2,  20*t0^3;  
         1,  tf,  tf^2,   tf^3,    tf^4,     tf^5;
         0,  1,   2*tf,   3*tf^2,  4*tf^3,   5*tf^4;
         0,  0,   2,      6*tf,    12*tf^2,  20*tf^3];

    V = [s0; vA; aA; sf; vB; aB];
    a = M \ V; 
    
    t_calc = max(t0, min(t, tf));
    s_t = a(1) + a(2)*t_calc + a(3)*t_calc.^2 + a(4)*t_calc.^3 + a(5)*t_calc.^4 + a(6)*t_calc.^5;
    
    num_points = length(t);
    q = zeros(5, num_points);
    

    for i = 1:num_points

        ratio = (s_t(i) - s0) / (sf - s0);
        
        if is_rotating_in_place
            x = A(1);
            y = A(2);
            z = A(3);
        else
            psi_t = psi_0 + ratio * d_psi;
            x = C(1) + r * cos(psi_t);
            y = C(2) + r * sin(psi_t);
            z = A(3) + ratio * (B(3) - A(3)); 
        end
        

        dir_t = (1 - ratio) * dir_A + ratio * dir_B;
        norm_dir = norm(dir_t);
        u_t = dir_t / norm_dir; 
        
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(x, y, z, u_t(1), u_t(2), u_t(3));
        q(:, i) = [q_1; q_2; q_3; q_4; q_5];
    end
end