function [q, dq] = task_space_line_1(A, B, vA, vB, t0, tf, dir_A, dir_B, t)
    % Inputs:
    % A, B, dir_A, dir_B are spatial vectors
    % t0, tf are the absolute start and stop times for this segment
    % t is the CURRENT clock time from Simscape

    A = A(:); B = B(:); 
    dir_A = dir_A(:); dir_B = dir_B(:);
    L = norm(B - A);

    % Calculate total duration for this segment
    T = tf - t0;
    if T <= 0
        T = 1e-6; % Safety catch to prevent division by zero
    end

    % Shift absolute Simscape time into a local 0-to-T timeframe
    t_local = t - t0;

    % 1. Calculate polynomial coefficients using the local T
    M = [1, 0,   0,       0; 
         0, 1,   0,       0; 
         1, T, T^2,     T^3; 
         0, 1, 2*T, 3*T^2];
    V = [0; vA; L; vB];
    a = M \ V; 

    % 2. Handle Simulation Time vs. Trajectory Time
    is_moving = (t >= t0) && (t < tf);
    
    % Clamp evaluation using our local time frame (0 to T)
    t_eval = min(max(t_local, 0), T); 

    % 3. Calculate current joint positions (q)
    q = get_q_at_time(t_eval, a, A, B, L, dir_A, dir_B);

    % 4. Calculate current joint velocities (dq)
    if is_moving
        dt = 1e-4;
        t_next = min(t_eval + dt, T); 
        
        q_next = get_q_at_time(t_next, a, A, B, L, dir_A, dir_B);
        dq = (q_next - q) / (t_next - t_eval);
    else
        dq = zeros(5, 1);
    end
end

% --- LOCAL HELPER FUNCTION --- %
function q = get_q_at_time(t, a, A, B, L, dir_A, dir_B)
    a0 = a(1); a1 = a(2); a2 = a(3); a3 = a(4);
    s_t = a3*t^3 + a2*t^2 + a1*t + a0;
    
    % Prevent division by zero if start and end points are identical
    if L < 1e-6
        ratio = 1; 
    else
        ratio = s_t / L; 
    end

    pos = A + ratio * (B - A);

    current_dir = (1 - ratio) * dir_A + ratio * dir_B;
    current_dir = current_dir / norm(current_dir); 

    [q1, q2, q3, q4, q5] = inverse_kinematic(pos(1), pos(2), pos(3), current_dir(1), current_dir(2), current_dir(3));
    
    q = [q1; q2; q3; q4; q5];
end