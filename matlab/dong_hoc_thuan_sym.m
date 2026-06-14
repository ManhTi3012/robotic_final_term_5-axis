

    syms q1 d1 q2 q3 q4 q5 d1 d2 a2 d3 d4 a5  real; 
    
    
    DH_Table = [
        q1          ,d1    ,0      ,pi/2;
        -q2         ,d2    ,a2     ,pi;
        q3+pi/2     ,d3    ,d4      ,pi/2;
%         pi       ,d4    ,0      ,pi/2;
%         q5+pi/2     ,0     ,a5     ,pi
    ];
    num_links = size(DH_Table, 1);
    T_0_n = eye(4); 
    H_all = cell(1, num_links);
    R_0_i_all = cell(1, num_links);
    
    for i = 1:num_links
        theta = DH_Table(i, 1);
        d     = DH_Table(i, 2);
        a     = DH_Table(i, 3);
        alpha = DH_Table(i, 4);


        H = [ cos(theta) -sin(theta)*cos(alpha)  sin(theta)*sin(alpha) a*cos(theta);
              sin(theta)  cos(theta)*cos(alpha) -cos(theta)*sin(alpha) a*sin(theta);
                       0             sin(alpha)             cos(alpha)           d;
                       0                      0                      0           1 
            ];
        
        H_all{i} = simplify(H);
        fprintf('H_%d_%d:\n', i-1, i);
        disp(H_all{i});

        T_0_n = T_0_n * H;
        
        R_0_i_all{i} = simplify(T_0_n(1:3, 1:3));
        fprintf('MA TRAN QUAY R_0_%d:\n', i);
        disp(R_0_i_all{i});
    end

    T_0_n = simplify(T_0_n);
    
    fprintf('MA TRAN TRANG THAI KHAU CUOI (T_0_%d):\n', num_links);
    disp(T_0_n);

    x_E = T_0_n(1, 4);
    y_E = T_0_n(2, 4);
    z_E = T_0_n(3, 4);
    P_E = [x_E; y_E; z_E];

    disp('TOA DO DIEM CUOI:');
    disp(P_E);

    