
function [x_t, y_t, z_t, q_trajectory] = task_space_line( A, B, vA, vB, T)
    A = A(:);    
    B = B(:);    
             
    L = norm(B - A);

    % s(t) = a3*t^3 + a2*t^2 + a1*t + a0
    M = [1, 0,   0,      0; 
         0, 1,   0,      0; 
         1, T, T^2,    T^3; 
         0, 1, 2*T, 3*T^2];
    V = [0; vA; L; vB];
    a = M \ V; 
    a0 = a(1); a1 = a(2); a2 = a(3); a3 = a(4);

    num_points = 100;
    t = linspace(0, T, num_points);
    s_t = a3*t.^3 + a2*t.^2 + a1*t + a0;

    x_t = A(1) + (s_t / L) * (B(1) - A(1));
    y_t = A(2) + (s_t / L) * (B(2) - A(2));
    z_t = A(3) + (s_t / L) * (B(3) - A(3));

    q_trajectory = zeros(5, length(t));
 
    for i = 1:num_points

        xi = x_t(i);
        yi = y_t(i);
        zi = z_t(i);


        vxi = 0;
        vyi = 0;
        vzi = -1;

        [q1, q2, q3, q4, q5] = inverse_kinematic(x, y, z, vxi, vyi, vzi);

        q_trajectory(:, i) = [q1; q2; q3; q4; q5];
    end

