function [q] = task_space_rotate_point(P, dir_A, dir_B, vA, vB, aA, aB, t0, tf, t)

    P = P(:);    
    dir_A = dir_A(:) / norm(dir_A); 
    dir_B = dir_B(:) / norm(dir_B);
             

    alpha_A = atan2(dir_A(2), dir_A(1));
    beta_A  = atan2(dir_A(3), norm(dir_A(1:2)));
    
    alpha_B = atan2(dir_B(2), dir_B(1));
    beta_B  = atan2(dir_B(3), norm(dir_B(1:2)));
    
    d_alpha = atan2(sin(alpha_B - alpha_A), cos(alpha_B - alpha_A));
    d_beta  = beta_B - beta_A;
    
    L = sqrt(d_alpha^2 + d_beta^2);

    if L < 1e-6
        L = 1;
        d_alpha = 0;
        d_beta = 0;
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

    s_t = a(1) + a(2)*t_calc + a(3)*t_calc.^2 + a(4)*t_calc.^3 + a(5)*t_calc.^4 + a(6)*t_calc.^5;
  
    num_points = length(t);
    q = zeros(5, num_points);

    for i = 1:num_points

        ratio = s_t(i) / L; 
        
        alpha_t = alpha_A + ratio * d_alpha;
        beta_t  = beta_A + ratio * d_beta;
        

        u_t = zeros(3, 1);
        u_t(1) = cos(beta_t) * cos(alpha_t);
        u_t(2) = cos(beta_t) * sin(alpha_t);
        u_t(3) = sin(beta_t);
 
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(P(1), P(2), P(3), u_t(1), u_t(2), u_t(3));
        q(:, i) = [q_1; q_2; q_3; q_4; q_5];
    end
end