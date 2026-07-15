
A = [0.2; -0.6; 0];    
B = [0.3; 0.6; 0];    

dir_A = [0; 0; -1];    
dir_B = [0; 0; -1];    

v_max = 0.3;  
a_max = 0.5;  
j_max = 1;     
dt = 0.001;    

[q, t_out, s_t] = task_space_line_jerk7(A, B, v_max, a_max, j_max, dt, dir_A, dir_B)

dq = diff(q, 1, 2) / dt;
t_vel = t_out(1:end-1);

ddq = diff(dq, 1, 2) / dt;
t_acc = t_out(1:end-2);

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

v_task = diff(s_t) / dt;
t_v = t_out(1:end-1);

a_task = diff(v_task) / dt;
t_a = t_out(1:end-2);

j_task = diff(a_task) / dt;
t_j = t_out(1:end-3);

figure('Name', 'Task Space Kinematics Profile (S-Curve 7-Phase)', 'Position', [350, 50, 1400, 950]);

subplot(4, 1, 1);
plot(t_out, s_t, 'LineWidth', 2, 'Color', '#7E2F8E');
title('1. Task Space Position');
ylabel('Position s (m)');
grid on;

subplot(4, 1, 2);
plot(t_v, v_task, 'LineWidth', 2, 'Color', '#D95319');
title('2. Task Space Velocity (Feedrate)');
ylabel('Velocity v (m/s)');
grid on;
ylim([0, v_max * 1.2]);

subplot(4, 1, 3);
plot(t_a, a_task, 'LineWidth', 2, 'Color', '#0072BD');
title('3. Task Space Acceleration');
ylabel('Acceleration a (m/s^2)');
grid on;
ylim([-a_max * 1.2, a_max * 1.2]);

subplot(4, 1, 4);
plot(t_j, j_task, 'LineWidth', 2, 'Color', '#EDB120');
title('4. Task Space Jerk');
xlabel('Time t (s)');
ylabel('Jerk j (m/s^3)');
grid on;

N_calc = size(ddq, 2);
q_calc = q(:, 1:N_calc);
dq_calc = dq(:, 1:N_calc);
t_tau = t_acc; 

tau = zeros(5, N_calc);

for i = 1:N_calc
    q_i = q_calc(:, i);
    dq_i = dq_calc(:, i);
    ddq_i = ddq(:, i);

    M_i = calc_M(q_i);
    h_i = calc_h(q_i, dq_i);
    G_i = calc_G(q_i);
    
    tau(:, i) = M_i * ddq_i + h_i + G_i;
end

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