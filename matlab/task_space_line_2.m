function [q, dq] = task_space_line_2(A, B, vA, vB, t0, tf, t, dir_A, dir_B)
    % C?u hình ??u vào cho Simulink (t là s? vô h??ng 1x1)
    A = A(:); B = B(:); dir_A = dir_A(:); dir_B = dir_B(:);
    L = norm(B - A);

    % 1. Tính toán qu? ??o chu?n hóa t?i th?i ?i?m t hi?n t?i
    dt_total = tf - t0;
    t_calc = max(t0, min(t, tf));
    tau = (t_calc - t0) / dt_total;

    vA_tau = vA * dt_total;
    vB_tau = vB * dt_total;

    a0 = 0; a1 = vA_tau;
    a2 = 3*L - 2*vA_tau - vB_tau;
    a3 = -2*L + vA_tau + vB_tau;

    s_t = a3*tau^3 + a2*tau^2 + a1*tau + a0;
    ds_t = (3*a3*tau^2 + 2*a2*tau + a1) / dt_total;

    % 2. T?a ?? và v?n t?c thao tác
    x = A(1) + (s_t / L) * (B(1) - A(1));
    y = A(2) + (s_t / L) * (B(2) - A(2));
    z = A(3) + (s_t / L) * (B(3) - A(3));

    ratio = s_t / L;
    d_ratio = ds_t / L;
    
    dir_t = (1 - ratio) * dir_A + ratio * dir_B;
    norm_dir = norm(dir_t);
    u_t = dir_t / norm_dir;

    d_dir_t = d_ratio * (dir_B - dir_A);
    dot_product = dot(d_dir_t, u_t);
    du_t = (d_dir_t - dot_product * u_t) / norm_dir;
    w = cross(u_t, du_t);

    vx_t = (ds_t / L) * (B(1) - A(1));
    vy_t = (ds_t / L) * (B(2) - A(2));
    vz_t = (ds_t / L) * (B(3) - A(3));

    v_p = [vx_t; vy_t; vz_t; w(1); w(2); w(3)];

    % 3. X? lý Jacobian v?i bi?n l?u tr? (Persistent variables)
    % Các bi?n này s? "nh?" giá tr? c?a b??c th?i gian tr??c ?ó
    persistent q_prev t_prev dq_prev;

    % Kh?i t?o nghi?m IK g?c t?i t = 0 ho?c khi reset mô ph?ng
    if isempty(q_prev) || t <= t0
        [q1_ik, q2_ik, q3_ik, q4_ik, q5_ik] = inverse_kinematic(x, y, z, u_t(1), u_t(2), u_t(3));
        q_prev = [q1_ik; q2_ik; q3_ik; q4_ik; q5_ik];
        dq_prev = zeros(5, 1);
        t_prev = t0;
    end

    % Tính kho?ng th?i gian gi?a 2 b??c Simulink
    dt = t - t_prev;
    
    % N?i suy góc kh?p q hi?n t?i t? v?n t?c b??c tr??c
    if dt > 0
        q_curr = q_prev + dq_prev * dt;
    else
        q_curr = q_prev;
    end

    % Tính Jacobian d?a trên q_curr và tìm dq m?i
    J = robot_jacobian(q_curr(1), q_curr(2), q_curr(3), q_curr(4), q_curr(5));
    lambda = 0.05;
    J_dls = (J' * J + lambda^2 * eye(5)) \ J';
    dq = J_dls * v_p;

    % N?u n?m ngoài vùng [t0, tf] thì tri?t tiêu v?n t?c
    if t < t0 || t > tf
        dq = zeros(5, 1);
    end

    % C?p nh?t bi?n l?u tr? cho b??c ti?p theo
    if dt > 0
        q_prev = q_curr;
        dq_prev = dq;
        t_prev = t;
    end

    q = q_curr;
end