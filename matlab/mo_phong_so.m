
% ==========================================
% 1. INITIALIZE INPUT PARAMETERS
% ==========================================
% Spatial coordinates (Ensure they are within the robot leg's workspace)
A = [0.2; -0.6; 0];    % Start point (x, y, z) in meters
B = [0.3; 0.6; 0];    % End point (x, y, z) in meters

dir_A = [0; 0; -1];    % End-effector orientation at point A
dir_B = [0; 0; -1];    % End-effector orientation at point B

% Kinematic parameters (7-Phase S-Curve)
v_max = 0.3;  % m/s   - Maximum constant feedrate
a_max = 0.5;   % m/s^2 - Maximum acceleration
j_max = 1;     % m/s^3 - Jerk limit to prevent mechanical vibrations
dt = 0.001;     % s     - Sampling time (10ms)

% ==========================================
% 2. CALL TRAJECTORY PLANNING FUNCTION
% ==========================================
% (Ensure task_space_line_jerk7.m and inverse_kinematic.m are in the same directory)
[q, t_out, s_t] = task_space_line_jerk7(A, B, v_max, a_max, j_max, dt, dir_A, dir_B)

% ==========================================
% 3. CALCULATE JOINT VELOCITY & ACCELERATION
% ==========================================
% Calculate joint velocities (dq/dt)
dq = diff(q, 1, 2) / dt;
t_vel = t_out(1:end-1);

% Calculate joint accelerations (d^2q/dt^2)
ddq = diff(dq, 1, 2) / dt;
t_acc = t_out(1:end-2);

% ==========================================
% 4. PLOT JOINT SPACE KINEMATICS
% ==========================================

% --- Figure 1: Joint Position Graphs q(t) ---
figure('Name', 'Joint Positions', 'Position', [350, 50, 1400, 950]);
sgtitle('Joint Positions q(t)');
for i = 1:5
    subplot(5, 1, i);
    plot(t_out, q(i, :), 'LineWidth', 1.5, 'Color', 'b');
    ylabel(['q_', num2str(i), ' (rad)']);
    grid on;
    if i == 5
        xlabel('Time t (s)');
    end
end

% --- Figure 2: Joint Velocity Graphs dq(t) ---
figure('Name', 'Joint Velocities', 'Position', [350, 50, 1400, 950]);
sgtitle('Joint Velocities dq(t)');
for i = 1:5
    subplot(5, 1, i);
    plot(t_vel, dq(i, :), 'LineWidth', 1.5, 'Color', 'r');
    ylabel(['dq_', num2str(i), ' (rad/s)']);
    grid on;
    if i == 5
        xlabel('Time t (s)');
    end
end

% --- Figure 3: Joint Acceleration Graphs ddq(t) ---
% You will see continuous acceleration profiles instead of step jumps
figure('Name', 'Joint Accelerations', 'Position', [350, 50, 1400, 950]);
sgtitle('Joint Accelerations ddq(t)');
for i = 1:5
    subplot(5, 1, i);
    plot(t_acc, ddq(i, :), 'LineWidth', 1.5, 'Color', 'm');
    ylabel(['ddq_', num2str(i), ' (rad/s^2)']);
    grid on;
    if i == 5
        xlabel('Time t (s)');
    end
end

disp('Trajectory planned and plotted successfully!');

% ==========================================
% 5. CALCULATE & PLOT TASK SPACE KINEMATICS
% ==========================================

% --- 5.1. Numerical Differentiation ---
% Translation Velocity (Task Space Feedrate)
v_task = diff(s_t) / dt;
t_v = t_out(1:end-1);

% Translation Acceleration (Task Space Acceleration)
a_task = diff(v_task) / dt;
t_a = t_out(1:end-2);

% Translation Jerk (Task Space Jerk)
j_task = diff(a_task) / dt;
t_j = t_out(1:end-3);

% --- 5.2. Plot Task Space Profiles ---
figure('Name', 'Task Space Kinematics Profile (S-Curve 7-Phase)', 'Position', [350, 50, 1400, 950]);

% 1. Position Profile
subplot(4, 1, 1);
plot(t_out, s_t, 'LineWidth', 2, 'Color', '#7E2F8E');
title('1. Task Space Position');
ylabel('Position s (m)');
grid on;

% 2. Velocity Profile
subplot(4, 1, 2);
plot(t_v, v_task, 'LineWidth', 2, 'Color', '#D95319');
title('2. Task Space Velocity (Feedrate)');
ylabel('Velocity v (m/s)');
grid on;
ylim([0, v_max * 1.2]);

% 3. Acceleration Profile
subplot(4, 1, 3);
plot(t_a, a_task, 'LineWidth', 2, 'Color', '#0072BD');
title('3. Task Space Acceleration');
ylabel('Acceleration a (m/s^2)');
grid on;
ylim([-a_max * 1.2, a_max * 1.2]);

% 4. Jerk Profile
subplot(4, 1, 4);
plot(t_j, j_task, 'LineWidth', 2, 'Color', '#EDB120');
title('4. Task Space Jerk');
xlabel('Time t (s)');
ylabel('Jerk j (m/s^3)');
grid on;

% (Dán ti?p vào dòng cu?i cùng c?a file test.m hi?n t?i)

% ==========================================
% 6. CALCULATE JOINT TORQUES (DYNAMICS)
% ==========================================
N_calc = size(ddq, 2);
q_calc = q(:, 1:N_calc);
dq_calc = dq(:, 1:N_calc);
t_tau = t_acc; 

tau = zeros(5, N_calc);

for i = 1:N_calc
    q_i = q_calc(:, i);
    dq_i = dq_calc(:, i);
    ddq_i = ddq(:, i);
    
    % Lúc này test.m s? g?i 3 hàm t? 3 file .m v?a ???c sinh ra ? B??c 2
    M_i = calc_M(q_i);
    h_i = calc_h(q_i, dq_i);
    G_i = calc_G(q_i);
    
    tau(:, i) = M_i * ddq_i + h_i + G_i;
end

% Plot bi?u ?? Torques
figure('Name', 'Joint Torques', 'Position', [350, 50, 1400, 950]);
sgtitle('Joint Torques \tau(t)');
for i = 1:5
    subplot(5, 1, i);
    plot(t_tau, tau(i, :), 'LineWidth', 1.5, 'Color', '#77AC30');
    ylabel(['\tau_', num2str(i), ' (N.m)']);
    grid on;
    if i == 5
        xlabel('Time t (s)');
    end
end