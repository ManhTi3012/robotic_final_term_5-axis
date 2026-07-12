function [q, t_out, s_t] = task_space_line_jerk7_1(A_pt, B_pt, v_max, a_max, j_max, fs, fe, dt, dir_A, dir_B)
    % Reference: Erkorkmaz & Altintas (2001) - Section 3: Jerk limited feedrate profiling
    
    A_pt = A_pt(:);    
    B_pt = B_pt(:);    
    dir_A = dir_A(:); 
    dir_B = dir_B(:);
             
    L = norm(B_pt - A_pt);
    
    if L < 1e-6
        dir_t = dir_A / norm(dir_A);
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(A_pt(1), A_pt(2), A_pt(3), dir_t(1), dir_t(2), dir_t(3));
        q = [q_1; q_2; q_3; q_4; q_5];
        t_out = 0;
        s_t = 0;
        return;
    end
    
    % Initial bounds
    F = v_max; 
    A = a_max; 
    D = a_max; 
    J = j_max;
    
    % Kh?i t?o tr??c ?? trình biên d?ch Coder không báo l?i execution paths
    J1 = J; J3 = J; J5 = J; J7 = J;
    
    restart_init = true;
    iter_count = 0;
    
    % =========================================================================
    % SECTION 3.2: INITIALIZATION (Eq 36 - Eq 44)
    % =========================================================================
    while restart_init && iter_count < 3
        restart_init = false;
        iter_count = iter_count + 1;
        
        % 3.2.1 Jerk condition (Eq 36, 37)
        J_limit = min(A/dt, D/dt);
        if J > J_limit
            J = J_limit;
        end
        
        % V?n gi? dòng này ?? c?p nh?t l?i n?u J b? gi?i h?n
        J1 = J; J3 = J; J5 = J; J7 = J;
        
        % 3.2.2 Acceleration condition (Eq 38, 39)
        T2 = (F - fs)/A - A/J1;
        if T2 < 0
            A = sqrt(J1 * (F - fs));
            T2 = 0;
        end
        
        % 3.2.3 Deceleration condition (Eq 40, 41)
        T6 = (F - fe)/D - D/J5;
        if T6 < 0
            D = sqrt(J5 * (F - fe));
            T6 = 0;
        end
        
        % 3.2.4 Travel length condition (Eq 42, 43, 44)
        alpha = 1/(2*A) + 1/(2*D);
        beta_term = A/(2*J1) + D/(2*J5);
        gamma = (A*fs)/(2*J1) + (D*fe)/(2*J5) - (fs^2)/(2*A) - (fe^2)/(2*D) - L;
        
        % T4 check
        T4 = (1/F) * (L - (alpha*F^2 + beta_term*F + (gamma + L)));
        
        if T4 < 0
            delta = beta_term^2 - 4*alpha*gamma;
            if delta < 0
                % Complex roots fallback
                fs = 0; fe = 0;
                F = v_max; A = a_max; D = a_max; J = j_max;
                restart_init = true;
            else
                % Re-invoke initialization with new max feedrate
                F = (-beta_term + sqrt(delta)) / (2*alpha);
                T4 = 0;
                A = a_max; D = a_max; J = j_max;
                restart_init = true;
            end
        end
    end
    
    % Compute exact phase times
    T1 = A/J1; 
    T3 = A/J3;
    T2 = max(0, (F - fs)/A - 0.5*T1 - 0.5*T3);
    
    T5 = D/J5; 
    T7 = D/J7;
    T6 = max(0, (F - fe)/D - 0.5*T5 - 0.5*T7);
    
    % Compute feedrates (Eq 28)
    f0 = fs;
    f1 = f0 + 0.5*J1*T1^2;
    f2 = f1 + A*T2;
    f3 = F;
    f4 = F;
    f5 = f4 - 0.5*J5*T5^2;
    f6 = f5 - D*T6;
    f7 = fe;
    
    % Compute displacements (Eq 29)
    s0 = 0;
    s1 = s0 + f0*T1 + (1/6)*J1*T1^3;
    s2 = s1 + f1*T2 + 0.5*A*T2^2;
    s3 = s2 + f2*T3 + 0.5*A*T3^2 - (1/6)*J3*T3^3;
    
    % Recompute T4 rigorously to absorb float errors
    s_dec_total = f4*T5 - (1/6)*J5*T5^3 + f5*T6 - 0.5*D*T6^2 + f6*T7 - 0.5*D*T7^2 + (1/6)*J7*T7^3;
    T4 = max(0, (L - s3 - s_dec_total) / F);
    
    s4 = s3 + f3*T4;
    s5 = s4 + f4*T5 - (1/6)*J5*T5^3;
    s6 = s5 + f5*T6 - 0.5*D*T6^2;
    
    % Absolute time boundaries
    t1 = T1;
    t2 = t1 + T2;
    t3 = t2 + T3;
    t4 = t3 + T4;
    t5 = t4 + T5;
    t6 = t5 + T6;
    tf = t6 + T7;
    
    % Generate continuous time array
    t_base = 0:dt:tf;
    if t_base(end) < tf
        t_out = [t_base, tf]; 
    else
        t_out = t_base;
    end
    
    num_points = length(t_out);
    q = zeros(5, num_points);
    s_t = zeros(1, num_points);
    
    % =========================================================================
    % SECTION 3.3: CONTINUOUSLY EXECUTED PART (Eq 54)
    % =========================================================================
    for i = 1:num_points
        t = t_out(i);
        
        if t <= t1
            tau = t;
            s_t(i) = f0*tau + (1/6)*J1*tau^3;
        elseif t <= t2
            tau = t - t1;
            s_t(i) = s1 + f1*tau + 0.5*A*tau^2;
        elseif t <= t3
            tau = t - t2;
            s_t(i) = s2 + f2*tau + 0.5*A*tau^2 - (1/6)*J3*tau^3;
        elseif t <= t4
            tau = t - t3;
            s_t(i) = s3 + f3*tau;
        elseif t <= t5
            tau = t - t4;
            s_t(i) = s4 + f4*tau - (1/6)*J5*tau^3;
        elseif t <= t6
            tau = t - t5;
            s_t(i) = s5 + f5*tau - 0.5*D*tau^2;
        elseif t <= tf
            tau = t - t6;
            s_t(i) = s6 + f6*tau - 0.5*D*tau^2 + (1/6)*J7*tau^3;
        else
            s_t(i) = L;
        end
    end
    
    % =========================================================================
    % INVERSE KINEMATICS MAPPING
    % =========================================================================
    dir_A = dir_A / norm(dir_A);
    dir_B = dir_B / norm(dir_B);
    
    for i = 1:num_points
        ratio = s_t(i) / L; 
        if ratio > 1, ratio = 1; end
        if ratio < 0, ratio = 0; end
        
        x = A_pt(1) + ratio * (B_pt(1) - A_pt(1));
        y = A_pt(2) + ratio * (B_pt(2) - A_pt(2));
        z = A_pt(3) + ratio * (B_pt(3) - A_pt(3));
        
        dir_t = (1 - ratio) * dir_A + ratio * dir_B;
        u_t = dir_t / norm(dir_t); 
 
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(x, y, z, u_t(1), u_t(2), u_t(3));
        q(:, i) = [q_1; q_2; q_3; q_4; q_5];
    end
end