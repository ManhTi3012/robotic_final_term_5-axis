function ve_workspace()
    % 1. Khai báo các thông s? c? ??nh c?a robot
    d1 = 0.25;
    a3 = 0.25;

    % 2. Gi?i h?n các bi?n kh?p (l?y t? bi?n gioi_han_may c?a b?n)
    q1_min = -pi;   q1_max = pi;
    q2_min = 0.15;  q2_max = 0.40;
    q3_min = -pi;   q3_max = 0;

    % 3. S? l??ng ?i?m l?y m?u (càng l?n không gian càng m?n, nh?ng v? lâu h?n)
    N = 100000;

    % 4. T?o m?ng các giá tr? kh?p ng?u nhiên trong gi?i h?n
    q1_rand = q1_min + (q1_max - q1_min) * rand(N, 1);
    q2_rand = q2_min + (q2_max - q2_min) * rand(N, 1);
    q3_rand = q3_min + (q3_max - q3_min) * rand(N, 1);

    % 5. Kh?i t?o m?ng l?u t?a ?? ?i?m cu?i (End-Effector)
    X = zeros(N, 1);
    Y = zeros(N, 1);
    Z = zeros(N, 1);

    % 6. Tính toán ??ng h?c thu?n (Forward Kinematics) cho t?ng ?i?m
    for i = 1:N
        q1 = q1_rand(i);
        q2 = q2_rand(i);
        q3 = q3_rand(i);

        % Tính các ma tr?n bi?n ??i thu?n nh?t H theo b?ng D-H
        H1 = dh_matrix(q1 - pi/2, d1, 0, -pi/2);
        H2 = dh_matrix(pi/2,      q2, 0, -pi/2);
        H3 = dh_matrix(-q3-pi ,   0,  a3, 0);

        % Ma tr?n tr?ng thái khâu cu?i T_0_3
        T_0_3 = H1 * H2 * H3;

        % L?u t?a ?? x, y, z
        X(i) = T_0_3(1, 4);
        Y(i) = T_0_3(2, 4);
        Z(i) = T_0_3(3, 4);
    end

    % 7. V? ?? th? không gian làm vi?c
    figure('Name', 'Không Gian Làm Vi?c C?a Robot', 'Color', 'w');
    scatter3(X, Y, Z, 3, Z, 'filled'); % Tô màu theo tr?c Z ?? d? quan sát
    colormap('jet');
    
    title('Không Gian Làm Vi?c (Workspace) C?a Robot 3 B?c T? Do');
    xlabel('Tr?c X (m)');
    ylabel('Tr?c Y (m)');
    zlabel('Tr?c Z (m)');
    
    grid on;
    axis equal;     % Gi? ?úng t? l? th?c t? gi?a các tr?c
    view(45, 30);   % Góc nhìn 3D
    
    figure('Name', 'Hình Chi?u Không Gian Làm Vi?c', 'Color', 'w', 'Position', [100, 100, 1200, 800]);

    
    % --- Hình chi?u m?t ph?ng XY (Top View) ---
    subplot(2, 2, 1);
    scatter(X, Y, 1, 'b', '.');
    title('M?t ph?ng XY (Nhìn t? trên xu?ng)');
    xlabel('Tr?c X (m)'); ylabel('Tr?c Y (m)');
    axis equal; grid on;

    % --- Hình chi?u m?t ph?ng XZ (Front View) ---
    subplot(2, 2, 2);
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