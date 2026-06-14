function [q_sol] = dong_hoc_nguoc(p_E, R_E)
    % T?t log c?a fminsearch
    options = optimset('Display', 'off');

    % --- B??C 1: Tìm v? trí ?i?m trung gian B ---
    % D?a vào DH thu?n: khâu 5 có a5 = 0.07 (d?c tr?c X5). 
    % Suy ra t?a ?? ?i?m B (g?c O4) trong h? O5 là [-0.07; 0; 0]
    d_n_trong_he_E = [-0.07; 0; 0]; 
    p_B = p_E + R_E * d_n_trong_he_E;
    
    % --- B??C 2: Gi?i 3 kh?p ??u (q1, q2, q3) ---
    % ?i?m ?oán ban ??u cho q1, q2, q3 (Có th? thay ??i n?u r?i vào ?i?m kì d?)
    q123_guess = [0; 0; 0];
    q123_sol = fminsearch(@(q) norm(error_pos_B(q, p_B)), q123_guess, options);
    
    q1 = q123_sol(1);
    q2 = q123_sol(2);
    q3 = q123_sol(3);
    
    % --- B??C 3: Tính ma tr?n quay 4 ??n khâu cu?i (khâu 5) ---
    R_0_3 = calc_R_0_3(q1, q2, q3);
    R_3_E = R_0_3' * R_E; 
    
    % --- B??C 4: Gi?i h? ph??ng trình tìm các bi?n kh?p (q4, q5) ---
    q45_guess = [0; 0];
    q45_sol = fminsearch(@(q) norm(error_rot_E(q, R_3_E)), q45_guess, options);
    
    q4 = q45_sol(1);
    q5 = q45_sol(2);
    
    q_sol = [q1, q2, q3, q4, q5];
end

% =========================================================================
% HÀM PH? TR? (?Ã ??NG B? 100% V?I B?NG DH T? DONG_HOC_THUAN.M)
% =========================================================================

function err = error_pos_B(q, p_B_target)
    q1 = q(1); q2 = q(2); q3 = q(3);
    d1 = 0.08; d2 = 0.125; a2 = 0.4; d3 = 0.125; d4 = 0.4;
    
    % Tính ma tr?n ??n h?t khâu 4 ?? có chi?u dài d4 (v?i q4 = 0)
    DH = [
        q1          ,d1    ,0      ,pi/2;
        -q2         ,d2    ,a2     ,pi;
        q3+pi/2     ,d3    ,0      ,pi/2;
        0+pi        ,d4    ,0      ,pi/2
    ];
    
    T = eye(4);
    for i = 1:size(DH, 1)
        th = DH(i, 1); d = DH(i, 2); a = DH(i, 3); al = DH(i, 4);
        H = [ cos(th), -sin(th)*cos(al),  sin(th)*sin(al), a*cos(th);
              sin(th),  cos(th)*cos(al), -cos(th)*sin(al), a*sin(th);
                    0,          sin(al),          cos(al),         d;
                    0,                0,                0,         1 ];
        T = T * H;
    end
    p_B_current = T(1:3, 4);
    err = p_B_current - p_B_target; 
end

function R_0_3 = calc_R_0_3(q1, q2, q3)
    d1 = 0.08; d2 = 0.125; a2 = 0.4; d3 = 0.125;
    
    DH = [
        q1          ,d1    ,0      ,pi/2;
        -q2         ,d2    ,a2     ,pi;
        q3+pi/2     ,d3    ,0      ,pi/2
    ];
    T = eye(4);
    for i = 1:size(DH, 1)
        th = DH(i, 1); d = DH(i, 2); a = DH(i, 3); al = DH(i, 4);
        H = [ cos(th), -sin(th)*cos(al),  sin(th)*sin(al), a*cos(th);
              sin(th),  cos(th)*cos(al), -cos(th)*sin(al), a*sin(th);
                    0,          sin(al),          cos(al),         d;
                    0,                0,                0,         1 ];
        T = T * H;
    end
    R_0_3 = T(1:3, 1:3);
end

function err = error_rot_E(q, R_3_E_target)
    q4 = q(1); q5 = q(2);
    d4 = 0.4; a5 = 0.07;
    
    DH = [
        q4+pi       ,d4    ,0      ,pi/2;
        q5+pi/2     ,0     ,a5     ,pi
    ];
    T = eye(4);
    for i = 1:size(DH, 1)
        th = DH(i, 1); d = DH(i, 2); a = DH(i, 3); al = DH(i, 4);
        H = [ cos(th), -sin(th)*cos(al),  sin(th)*sin(al), a*cos(th);
              sin(th),  cos(th)*cos(al), -cos(th)*sin(al), a*sin(th);
                    0,          sin(al),          cos(al),         d;
                    0,                0,                0,         1 ];
        T = T * H;
    end
    R_3_E_current = T(1:3, 1:3);
    
    err = reshape(R_3_E_current - R_3_E_target, [9, 1]); 
end