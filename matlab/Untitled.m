syms q1 q2 q3 q4 q5
    
    d1 = 0.08; d2 = 0.125; a2 = 0.4; d3 = 0.125; d4 = 0.4; a5 = 0.07;
    
    DH_Table = [
        q1          ,d1    ,0      ,pi/2;
        q2         ,d2    ,a2     ,pi;
        q3+pi/2     ,d3    ,0      ,pi/2;
        q4+pi       ,d4    ,0      ,pi/2;
        q5+pi/2     ,0     ,a5     ,pi
    ];

    T_0_n = eye(4); 
    
    for i = 1:size(DH_Table, 1)
        theta = DH_Table(i, 1); 
        d = DH_Table(i, 2);
        a = DH_Table(i, 3); 
        alpha = DH_Table(i, 4);

        H = [ cos(theta), -sin(theta)*cos(alpha),  sin(theta)*sin(alpha), a*cos(theta);
              sin(theta),  cos(theta)*cos(alpha), -cos(theta)*sin(alpha), a*sin(theta);
                       0,             sin(alpha),             cos(alpha),            d;
                       0,                      0,                      0,            1 ];
                       
        % --- ?o?n thêm vào ?? in t?ng ma tr?n H ---
        fprintf('Ma tr?n H%d:\n', i);
        disp(H);
        % ------------------------------------------

        T_0_n = T_0_n * H;
        
    end
    disp(T_0_n)
    
    
    x_E = round(T_0_n(1, 4), 6);
    y_E = round(T_0_n(2, 4), 6);
    z_E = round(T_0_n(3, 4), 6);
    R_0_n = T_0_n(1:3, 1:3);
    
    % Gán k?t qu? cho bi?n ??u ra X (tu? thu?c vào m?c ?ích c?a b?n)
    X = [x_E, y_E, z_E]; 
    
