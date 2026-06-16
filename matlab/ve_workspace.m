function ve_workspace_5dof()
    % 1. Khai báo các thông s? c? ??nh c?a robot (t? dong_hoc_thuan)
    d1 = 0.08; 
    d2 = 0.125; 
    a2 = 0.4; 
    d3 = 0.125; 
    d4 = 0.4; 
    a5 = 0.07;

    % 2. Gi?i h?n các bi?n kh?p (Thay ??i theo gi?i h?n th?c t? c?a robot)
    q1_min = -0.75*pi;   q1_max = 0.75*pi;
    q2_min = -pi;   q2_max = 0;
    q3_min = -0.75*pi;   q3_max = 0.75*pi;
    q4_min = -pi;   q4_max = pi;
    q5_min = -pi;   q5_max = pi;

    % 3. S? l??ng ?i?m l?y m?u 
    % (V?i 5 b?c t? do, ?? 50000 ho?c 100000 ?i?m tùy thu?c vào c?u hình máy tính c?a b?n)
    N = 500000;

    % 4. T?o m?ng các giá tr? kh?p ng?u nhiên trong gi?i h?n
    q1_rand = q1_min + (q1_max - q1_min) * rand(N, 1);
    q2_rand = q2_min + (q2_max - q2_min) * rand(N, 1);
    q3_rand = q3_min + (q3_max - q3_min) * rand(N, 1);
    q4_rand = q4_min + (q4_max - q4_min) * rand(N, 1);
    q5_rand = q5_min + (q5_max - q5_min) * rand(N, 1);

    % 5. Kh?i t?o m?ng l?u t?a ?? ?i?m cu?i (End-Effector)
    X = zeros(N, 1);
    Y = zeros(N, 1);
    Z = zeros(N, 1);

    % 6. Tính toán ??ng h?c thu?n (Forward Kinematics) cho t?ng ?i?m
    for i = 1:N
        q1 = q1_rand(i);
        q2 = q2_rand(i);
        q3 = q3_rand(i);
        q4 = q4_rand(i);
        q5 = q5_rand(i);

        % Tính các ma tr?n bi?n ??i thu?n nh?t H theo b?ng D-H c?a b?n
        H1 = dh_matrix(q1,        d1, 0,  pi/2);
        H2 = dh_matrix(-q2,       d2, a2, pi);
        H3 = dh_matrix(q3 + pi/2, d3, 0,  pi/2);
        H4 = dh_matrix(q4 + pi,   d4, 0,  pi/2);
        H5 = dh_matrix(q5 + pi/2, 0,  a5, pi);

        % Ma tr?n tr?ng thái khâu cu?i T_0_5
        T_0_5 = H1 * H2 * H3 * H4 * H5;

        % L?u t?a ?? x, y, z
        X(i) = T_0_5(1, 4);
        Y(i) = T_0_5(2, 4);
        Z(i) = T_0_5(3, 4);
    end

    % 7. V? ?? th? không gian làm vi?c
    figure('Name', 'Không Gian Làm Vi?c C?a Robot 5 B?c T? Do', 'Color', 'w');
    scatter3(X, Y, Z, 3, Z, 'filled'); % Tô màu theo tr?c Z ?? d? quan sát
    colormap('jet');
    colorbar; % Thêm thanh màu ?? xem chi?u cao Z
    
    title('Không Gian Làm Vi?c (Workspace) C?a Robot 5 B?c T? Do');
    xlabel('Tr?c X (m)');
    ylabel('Tr?c Y (m)');
    zlabel('Tr?c Z (m)');
    
    grid on;
    axis equal;     % Gi? ?úng t? l? th?c t? gi?a các tr?c
    view(45, 30);   % Góc nhìn 3D
    
    figure('Name', 'Hình Chi?u Không Gian Làm Vi?c', 'Color', 'w', 'Position', [100, 100, 1200, 400]);

    % --- Hình chi?u m?t ph?ng XY (Top View) ---
    subplot(1, 2, 1);
    scatter(X, Y, 1, 'b', '.');
    title('M?t ph?ng XY (Nhìn t? trên xu?ng)');
    xlabel('Tr?c X (m)'); ylabel('Tr?c Y (m)');
    axis equal; grid on;

    % --- Hình chi?u m?t ph?ng XZ (Front View) ---
    subplot(1, 2, 2);
    scatter(X, Z, 1, 'r', '.');
    title('M?t ph?ng XZ (Nhìn t? m?t tr??c)');
    xlabel('Tr?c X (m)'); ylabel('Tr?c Z (m)');
    axis equal; grid on;
    
end

% Hàm tính ma tr?n bi?n ??i thu?n nh?t Denavit-Hartenberg
function H = dh_matrix(theta, d, a, alpha)
    H = [ cos(theta), -sin(theta)*cos(alpha),  sin(theta)*sin(alpha), a*cos(theta);
          sin(theta),  cos(theta)*cos(alpha), -cos(theta)*sin(alpha), a*sin(theta);
                   0,             sin(alpha),             cos(alpha),            d;
                   0,                      0,                      0,            1 ];
end