function [q1, q2, q3, q4, q5, dq1, dq2, dq3, dq4, dq5] = task_space_line(A, B, vA, vB, t0, tf, t, dir_A, dir_B)
    A = A(:);    
    B = B(:);    
    dir_A = dir_A(:); 
    dir_B = dir_B(:);
             
    L = norm(B - A);
    active_mask = (t >= t0) & (t <= tf);

    % s(t) = a3*t^3 + a2*t^2 + a1*t + a0
    M = [1,  t0,  t0^2,   t0^3;
         0,  1,   2*t0,   3*t0^2;      
         1,  tf,  tf^2,   tf^3;
         0,  1,   2*tf,   3*tf^2;
         ];
    V = [0; vA; L; vB];
    a = M \ V; 
    a0 = a(1); a1 = a(2); a2 = a(3); a3 = a(4);
    
    % Gi?i h?n th?i gian tính toán trong kho?ng [t0, tf]
    t_calc = max(t0, min(t, tf));
    s_t = a3*t_calc.^3 + a2*t_calc.^2 + a1*t_calc + a0;

    % B? .* active_mask ?? gi? nguyên v? trí khâu cu?i t?i B khi t > tf
    x_t = A(1) + (s_t / L) * (B(1) - A(1));
    y_t = A(2) + (s_t / L) * (B(2) - A(2));
    z_t = A(3) + (s_t / L) * (B(3) - A(3));

    num_points = length(t);
    q = zeros(5, num_points);
    dq = zeros(5, num_points);
    
    for i = 1:num_points
        x = x_t(i);
        y = y_t(i);
        z = z_t(i);

        % Khi t > tf, s_t(i) = L, ratio = 1, t? ??ng gi? h??ng c?a ?i?m B
        ratio = s_t(i) / L; 
        current_dir = (1 - ratio) * dir_A + ratio * dir_B;
        current_dir = current_dir / norm(current_dir); 
        
        vxi = current_dir(1);
        vyi = current_dir(2);
        vzi = current_dir(3);
        
        [q_1, q_2, q_3, q_4, q_5] = inverse_kinematic(x, y, z, vxi, vyi, vzi);

        q(:, i) = [q_1; q_2; q_3; q_4; q_5];
    end
    
    if num_points > 1
        dt = (tf - t0) / (num_points - 1);
        for j = 1:5
            dq(j, :) = gradient(q(j, :), dt);
        end
    else
        dq = zeros(5, 1); 
    end
    
    % Ép v?n t?c góc v? 0 m?t cách an toàn n?u th?i gian n?m ngoài [t0, tf]
    for j = 1:5
        dq(j, :) = dq(j, :) .* active_mask;
    end
    
    q1 = q(1, :);
    q2 = q(2, :);
    q3 = q(3, :);
    q4 = q(4, :);
    q5 = q(5, :);
    
    dq1 = dq(1, :);
    dq2 = dq(2, :);
    dq3 = dq(3, :);
    dq4 = dq(4, :);
    dq5 = dq(5, :);
end