function ve_workspace_5dof()
    
    d1 = 0.08; 
    d2 = 0.125; 
    a2 = 0.4; 
    d3 = 0.125; 
    d4 = 0.4; 
    a5 = 0.07;

   
    q1_min = -0.75*pi;   q1_max = 0.75*pi;
    q2_min = -pi;   q2_max = 0;
    q3_min = -0.75*pi;   q3_max = 0.75*pi;
    q4_min = -pi;   q4_max = pi;
    q5_min = -pi;   q5_max = pi;


    N = 500000;

    q1_rand = q1_min + (q1_max - q1_min) * rand(N, 1);
    q2_rand = q2_min + (q2_max - q2_min) * rand(N, 1);
    q3_rand = q3_min + (q3_max - q3_min) * rand(N, 1);
    q4_rand = q4_min + (q4_max - q4_min) * rand(N, 1);
    q5_rand = q5_min + (q5_max - q5_min) * rand(N, 1);


    X = zeros(N, 1);
    Y = zeros(N, 1);
    Z = zeros(N, 1);

    for i = 1:N
        q1 = q1_rand(i);
        q2 = q2_rand(i);
        q3 = q3_rand(i);
        q4 = q4_rand(i);
        q5 = q5_rand(i);

        H1 = dh_matrix(q1,        d1, 0,  pi/2);
        H2 = dh_matrix(-q2,       d2, a2, pi);
        H3 = dh_matrix(q3 + pi/2, d3, 0,  pi/2);
        H4 = dh_matrix(q4 + pi,   d4, 0,  pi/2);
        H5 = dh_matrix(q5 + pi/2, 0,  a5, pi);


        T_0_5 = H1 * H2 * H3 * H4 * H5;

        X(i) = T_0_5(1, 4);
        Y(i) = T_0_5(2, 4);
        Z(i) = T_0_5(3, 4);
    end


    figure('Name', '', 'Color', 'w');
    scatter3(X, Y, Z, 3, Z, 'filled'); 
    colormap('jet');
    colorbar; 
    
    title('WORK SPACE');
    xlabel(' X (m)');
    ylabel(' Y (m)');
    zlabel(' Z (m)');
    
    grid on;
    axis equal;     
    view(45, 30);  
    
    figure('Name', '', 'Color', 'w', 'Position', [100, 100, 1200, 400]);

    
    subplot(1, 2, 1);
    scatter(X, Y, 1, 'b', '.');
    title('XY');
    xlabel(' X (m)'); ylabel(' Y (m)');
    axis equal; grid on;

   
    subplot(1, 2, 2);
    scatter(X, Z, 1, 'r', '.');
    title('XZ');
    xlabel('X (m)'); ylabel('Z (m)');
    axis equal; grid on;
    
end

function H = dh_matrix(theta, d, a, alpha)
    H = [ cos(theta), -sin(theta)*cos(alpha),  sin(theta)*sin(alpha), a*cos(theta);
          sin(theta),  cos(theta)*cos(alpha), -cos(theta)*sin(alpha), a*sin(theta);
                   0,             sin(alpha),             cos(alpha),            d;
                   0,                      0,                      0,            1 ];
end