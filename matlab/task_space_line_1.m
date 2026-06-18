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

    % Shift absolute Simscape time into a local timeframe
    t_local = t - t0;
    is_moving = (t >= t0) && (t < tf);
    
    % Clamp evaluation using our local time frame (0 to T)
    t_eval = min(max(t_local, 0), T); 

    % 1. Calculate current position using Quintic profile
    ratio = get_quintic_ratio(t_eval, T, L);
    q = get_q_at_ratio(ratio, A, B, dir_A, dir_B);

    % 2. Calculate current joint velocities (dq)
    if is_moving
        dt = 1e-4;
        t_next = min(t_eval + dt, T); 
        
        % Get the exact mathematical next ratio to prevent numerical noise
        ratio_next = get_quintic_ratio(t_next, T, L);
        q_next = get_q_at_ratio(ratio_next, A, B, dir_A, dir_B);
        
        dq = (q_next - q) / (t_next - t_eval);
    else
        dq = zeros(5, 1);
    end
end

% --- LOCAL HELPER FUNCTIONS --- %

function ratio = get_quintic_ratio(t_local, T, L)
    % Prevent division by zero if start and end points are identical
    if L < 1e-6
        ratio = 1; 
    else
        % Normalize time (tau) to go exactly from 0.0 to 1.0
        tau = t_local / T;
        
        % The Minimum Jerk (Quintic) explicit formula
        % Guarantees velocity AND acceleration are 0 at start and end
        ratio = 10*tau^3 - 15*tau^4 + 6*tau^5;
    end
end

function q = get_q_at_ratio(ratio, A, B, dir_A, dir_B)
    % Calculate spatial position
    pos = A + ratio * (B - A);

    % Calculate spatial orientation and re-normalize
    current_dir = (1 - ratio) * dir_A + ratio * dir_B;
    current_dir = current_dir / norm(current_dir); 

    % Run Inverse Kinematics
    [q1, q2, q3, q4, q5] = inverse_kinematic(pos(1), pos(2), pos(3), current_dir(1), current_dir(2), current_dir(3));
    
    q = [q1; q2; q3; q4; q5];
end