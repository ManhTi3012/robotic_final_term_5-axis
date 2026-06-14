d1 = 0.08; d2 = 0.125; a2 = 0.4; d3 = 0.125; d4 = 0.4; a5 = 0.07;
    
q_start = [0; 0; 0; 0; 0];
q_end = [0; -pi/2; 0 ; 0 ;0];

% S?a l?i in ra 5 giá tr?
fprintf('\nXUAT PHAT (Point A): [%.4f, %.4f, %.4f, %.4f, %.4f]^T\n', q_start);
fprintf('DIEM DEN (Point B):  [%.4f, %.4f, %.4f, %.4f, %.4f]^T\n\n', q_end);

t0 = 0;             
tf = 5;            
t = linspace(t0, tf, 200); 

v_start = [0; 0; 0; 0; 0];
v_end   = [0; 0; 0; 0; 0];

a_start = [0; 0; 0; 0; 0];
a_end   = [0; 0; 0; 0; 0];

% S?a l?i ma tr?n l?u tr? cho 5 kh?p
Q   = zeros(5, length(t)); 
dQ  = zeros(5, length(t)); 
ddQ = zeros(5, length(t)); 

% Ch?y vòng l?p cho c? 5 kh?p
for i = 1:5
    % q(t) = a0 + a1*t + a2*t^2 + a3*t^3 + a4*t^4 + a5*t^5
    M = [1,  t0,  t0^2,   t0^3,    t0^4,     t0^5;
         0,  1,   2*t0,   3*t0^2,  4*t0^3,   5*t0^4;
         0,  0,   2,      6*t0,    12*t0^2,  20*t0^3;  
         1,  tf,  tf^2,   tf^3,    tf^4,     tf^5;
         0,  1,   2*tf,   3*tf^2,  4*tf^3,   5*tf^4;
         0,  0,   2,      6*tf,    12*tf^2,  20*tf^3];
    
    b = [q_start(i); v_start(i); a_start(i); q_end(i); v_end(i); a_end(i)];
    a = M \ b; 
    
    Q(i,:)   = a(1) + a(2)*t + a(3)*t.^2 + a(4)*t.^3 + a(5)*t.^4 + a(6)*t.^5;
    dQ(i,:)  = a(2) + 2*a(3)*t + 3*a(4)*t.^2 + 4*a(5)*t.^3 + 5*a(6)*t.^4;
    ddQ(i,:) = 2*a(3) + 6*a(4)*t + 12*a(5)*t.^2 + 20*a(6)*t.^3;
end

figure('Name', 'Quy dao khong gian khop (Vi tri - Van toc - Gia toc)', 'NumberTitle', 'off', 'Position', [100, 100, 1200, 800]);
joint_names = {'Khop 1 (q_1)', 'Khop 2 (q_2)', 'Khop 3 (q_3)','Khop 4 (q_4)', 'Khop 5 (q_5)'};

% V? ?? th? 5x3 cho 5 kh?p
for i = 1:5
    % Vi tri
    subplot(5, 3, (i-1)*3 + 1);
    plot(t, Q(i,:), 'b', 'LineWidth', 2);
    grid on; title(['Vi tri ', joint_names{i}, ' [rad]']);
    xlabel('t (s)'); ylabel('Vi tri');

    % van toc
    subplot(5, 3, (i-1)*3 + 2);
    plot(t, dQ(i,:), 'g', 'LineWidth', 2);
    grid on; title(['Van toc ', joint_names{i}, ' [rad/s]']);
    xlabel('t (s)'); ylabel('Van toc');
    
    % gia toc
    subplot(5, 3, (i-1)*3 + 3);
    plot(t, ddQ(i,:), 'r', 'LineWidth', 2);
    grid on; title(['Gia toc ', joint_names{i}, ' [rad/s^2]']);
    xlabel('t (s)'); ylabel('Gia toc');
end

X_eff = zeros(1, length(t));
Y_eff = zeros(1, length(t));
Z_eff = zeros(1, length(t));

for k = 1:length(t)
    q1_k = Q(1,k);
    q2_k = Q(2,k);
    q3_k = Q(3,k);
    q4_k = Q(4,k);
    q5_k = Q(5,k);
    
    H1 = func_DH(q1_k          ,d1    ,0      ,pi/2);
    H2 = func_DH( -q2_k         ,d2    ,a2     ,pi);
    H3 = func_DH(q3_k+pi/2     ,d3    ,0      ,pi/2);
    H4 = func_DH(q4_k+pi       ,d4    ,0      ,pi/2);
    H5 = func_DH(q5_k+pi/2     ,0     ,a5     ,pi);
    
    T_end = H1 * H2 * H3 * H4 * H5; 
    
    X_eff(k) = T_end(1,4);
    Y_eff(k) = T_end(2,4);
    Z_eff(k) = T_end(3,4);
end

X_eff = round(X_eff, 6);
Y_eff = round(Y_eff, 6);
Z_eff = round(Z_eff, 6);

figure('Name', 'QUY DAO CHUYEN DONG TRONG KHONG GIAN KHOP', 'NumberTitle', 'off');
plot3(X_eff, Y_eff, Z_eff, 'k', 'LineWidth', 2.5); hold on; grid on;
plot3(X_eff(1), Y_eff(1), Z_eff(1), 'bo', 'MarkerSize', 10, 'MarkerFaceColor', 'b');
plot3(X_eff(end), Y_eff(end), Z_eff(end), 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r');

xlabel('Truc X (m)'); ylabel('Truc Y (m)'); zlabel('Truc Z (m)');
title('QUY DAO CHUYEN DONG DIEM CUOI');
legend('Duong di quy dao', 'Diem xuat phat (A)', 'Diem dich (B)');
view(3); 

function H = func_DH(theta, d, a, alpha)
    H = [ cos(theta) -sin(theta)*cos(alpha)  sin(theta)*sin(alpha) a*cos(theta);
          sin(theta)  cos(theta)*cos(alpha) -cos(theta)*sin(alpha) a*sin(theta);
                   0             sin(alpha)             cos(alpha)           d;
                   0                      0                      0           1 ];
end