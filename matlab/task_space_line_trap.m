function [q, t_out, s_t] = task_space_line_trap(A, B, v_max, a_max, dt, dir_A, dir_B)
    % Chuy?n sang vector c?t
    A = A(:);    
    B = B(:);    
    dir_A = dir_A(:); 
    dir_B = dir_B(:);
             
    L = norm(B - A);
    
    % N?u kho?ng cách quá nh?, gi? nguyên v? trí
    if L < 1e-6
        dir_t = dir_A / norm(dir_A);
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(A(1), A(2), A(3), dir_t(1), dir_t(2), dir_t(3));
        q = [q_1; q_2; q_3; q_4; q_5];
        t_out = 0;
        s_t = 0;
        return;
    end
    
    % Ki?m tra xem qu? ??o là d?ng hình tam giác hay hình thang
    % Quãng ???ng t?i thi?u ?? ??t v_max r?i gi?m t?c v? 0 là: v_max^2 / a_max
    if L < (v_max^2 / a_max)
        % Profile hình tam giác (không ??t ???c v_max)
        v_p = sqrt(L * a_max);
        t_a = v_p / a_max;
        t_c = 0; % Không có pha v?n t?c ??u
    else
        % Profile hình thang cân
        v_p = v_max;
        t_a = v_max / a_max;
        t_c = (L - (v_max^2 / a_max)) / v_max;
    end
    
    % Vì là hình thang cân nên th?i gian gi?m t?c = th?i gian t?ng t?c
    t_d = t_a; 
    t_f = t_a + t_c + t_d;
    
    % Kh?i t?o m?ng th?i gian
    t_out = 0:dt:t_f;
    if t_out(end) < t_f
        t_out(end+1) = t_f;
    end
    
    num_points = length(t_out);
    q = zeros(5, num_points);
    s_t = zeros(1, num_points);
    
    % Tính toán tr??c quãng ???ng t?i các m?c th?i gian chuy?n ti?p
    s_ta = 0.5 * a_max * t_a^2;
    s_tc = s_ta + v_p * t_c;
    
    % Tính toán quy lu?t chuy?n ??ng s(t)
    for i = 1:num_points
        t = t_out(i);
        
        if t <= t_a
            % 1. Pha t?ng t?c: V? trí là hàm b?c 2
            s_t(i) = 0.5 * a_max * t^2;
        elseif t <= (t_a + t_c)
            % 2. Pha v?n t?c ??u: V? trí là hàm b?c 1
            tau = t - t_a;
            s_t(i) = s_ta + v_p * tau;
        else
            % 3. Pha gi?m t?c: V? trí là hàm b?c 2
            tau = t - (t_a + t_c);
            s_t(i) = s_tc + v_p * tau - 0.5 * a_max * tau^2;
        end
    end

    % Chu?n hóa vector h??ng
    dir_A = dir_A / norm(dir_A);
    dir_B = dir_B / norm(dir_B);

    % N?i suy task-space và gi?i ??ng h?c ngh?ch
    for i = 1:num_points
        ratio = s_t(i) / L; 
        
        % N?i suy tuy?n tính v? trí
        x = A(1) + ratio * (B(1) - A(1));
        y = A(2) + ratio * (B(2) - A(2));
        z = A(3) + ratio * (B(3) - A(3));

        % N?i suy vector h??ng (LERP)
        dir_t = (1 - ratio) * dir_A + ratio * dir_B;
        u_t = dir_t / norm(dir_t); 
 
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(x, y, z, u_t(1), u_t(2), u_t(3));
        q(:, i) = [q_1; q_2; q_3; q_4; q_5];
    end
end