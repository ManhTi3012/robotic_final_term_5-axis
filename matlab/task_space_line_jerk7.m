function [q, t_out, s_t] = task_space_line_jerk7(A, B, v_max, a_max, j_max, dt, dir_A, dir_B)
   
    A = A(:);    
    B = B(:);    
    dir_A = dir_A(:); 
    dir_B = dir_B(:);
             
    L = norm(B - A);
    
    if L < 1e-6
        dir_t = dir_A / norm(dir_A);
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(A(1), A(2), A(3), dir_t(1), dir_t(2), dir_t(3));
        q = [q_1; q_2; q_3; q_4; q_5];
        t_out = 0;
        s_t = 0;
        return;
    end
    F = v_max;
    A_acc = a_max;
    D_dec = a_max;  
    fs = 0; fe = 0; 
    J = j_max;
    J = min(J, A_acc/dt);
    
    for iter = 1:10
        % Acceleration condition
        if (F - fs) < (A_acc^2 / J)  
            A_acc = sqrt(J * (F - fs));
        end
        
        % Deceleration condition
        if (F - fe) < (D_dec^2 / J)
            D_dec = sqrt(J * (F - fe));
        end
        
       
        
        % Travel length condition 
        alpha_term = 1/(2*A_acc) + 1/(2*D_dec);
        beta_term  = A_acc/(2*J) + D_dec/(2*J);
        gamma_term = -L; %  fs = fe = 0 
        
        T4_check = (L / F) - F * alpha_term - beta_term;
        
        if T4_check < 0
            F = (-beta_term + sqrt(beta_term^2 - 4*alpha_term*gamma_term)) / (2*alpha_term);
        else
            break; 
        end
    end


    T1 = A_acc / J;
    T3 = A_acc / J;
    
    T2 = (1/A_acc) * (F - fs - (J*T1^2)/2 - A_acc*T3 + (J*T3^2)/2);
    
    T5 = D_dec / J;
    T7 = D_dec / J;

    T6 = (1/D_dec) * (F - fe - (J*T5^2)/2 - D_dec*T7 + (J*T7^2)/2);
    
    f1 = fs + 0.5*J*T1^2;
    f2 = f1 + A_acc*T2;
    f3 = F; 
    f4 = f3;
    f5 = f4 - 0.5*J*T5^2;
    f6 = f5 - D_dec*T6;
    f7 = fe;
    
    l1 = fs*T1 + (1/6)*J*T1^3;
    l2 = f1*T2 + 0.5*A_acc*T2^2;
    l3 = f2*T3 + 0.5*A_acc*T3^2 - (1/6)*J*T3^3;
    
    l5 = f4*T5 - (1/6)*J*T5^3;
    l6 = f5*T6 - 0.5*D_dec*T6^2;
    l7 = f6*T7 - 0.5*D_dec*T7^2 + (1/6)*J*T7^3;
    
    s_acc_total = l1 + l2 + l3;
    s_dec_total = l5 + l6 + l7;
    T4 = max(0, (L - s_acc_total - s_dec_total) / F);
    l4 = f3 * T4;
    
    t1 = T1;       t2 = t1 + T2;  t3 = t2 + T3;
    t4 = t3 + T4;  t5 = t4 + T5;  t6 = t5 + T6;  tf = t6 + T7;
    
    s1 = l1;       s2 = s1 + l2;  s3 = s2 + l3;
    s4 = s3 + l4;  s5 = s4 + l5;  s6 = s5 + l6;  
    

%     t_out = 0:dt:tf;
%     if t_out(end) < tf
%         t_out(end+1) = tf;
%     end
    t_base = 0:dt:tf;
    if t_base(end) < tf
        t_out = [t_base, tf]; % Safely concatenates into a new array
    else
        t_out = t_base;
    end
%     
    num_points = length(t_out);
    q = zeros(5, num_points);
    s_t = zeros(1, num_points);
    
    for i = 1:num_points
        t = t_out(i);
        
        if t <= t1
            tau = t;
            s_t(i) = fs*tau + (1/6)*J*tau^3;
        elseif t <= t2
            tau = t - t1;
            s_t(i) = s1 + f1*tau + 0.5*A_acc*tau^2;
        elseif t <= t3
            tau = t - t2;
            s_t(i) = s2 + f2*tau + 0.5*A_acc*tau^2 - (1/6)*J*tau^3;
        elseif t <= t4
            tau = t - t3;
            s_t(i) = s3 + f3*tau;
        elseif t <= t5
            tau = t - t4;
            s_t(i) = s4 + f4*tau - (1/6)*J*tau^3;
        elseif t <= t6
            tau = t - t5;
            s_t(i) = s5 + f5*tau - 0.5*D_dec*tau^2;
        elseif t <= tf
            tau = t - t6;
            s_t(i) = s6 + f6*tau - 0.5*D_dec*tau^2 + (1/6)*J*tau^3;
        end
    end

    dir_A = dir_A / norm(dir_A);
    dir_B = dir_B / norm(dir_B);

    for i = 1:num_points
        ratio = s_t(i) / L; 
        
        x = A(1) + ratio * (B(1) - A(1));
        y = A(2) + ratio * (B(2) - A(2));
        z = A(3) + ratio * (B(3) - A(3));

        dir_t = (1 - ratio) * dir_A + ratio * dir_B;
        u_t = dir_t / norm(dir_t); 
 
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(x, y, z, u_t(1), u_t(2), u_t(3));
        q(:, i) = [q_1; q_2; q_3; q_4; q_5];
    end
end