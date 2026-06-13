function [q1, q2, q3, dq1, dq2, dq3, ddq1, ddq2, ddq3] = quy_dao_5_simulink(q_start, q_end, t0, tf, t)
    
    v_start = [0; 0; 0];
    v_end   = [0; 0; 0];
    a_start = [0; 0; 0];
    a_end   = [0; 0; 0];


    q_start = q_start(:);
    q_end = q_end(:);

    q_t   = zeros(3, length(t)); 
    dq_t  = zeros(3, length(t)); 
    ddq_t = zeros(3, length(t)); 
    t_calc = max(t0, min(t, tf));
    

    active_mask = (t >= t0) & (t <= tf);


    M = [1,  t0,  t0^2,   t0^3,    t0^4,     t0^5;
         0,  1,   2*t0,   3*t0^2,  4*t0^3,   5*t0^4;
         0,  0,   2,      6*t0,    12*t0^2,  20*t0^3;  
         1,  tf,  tf^2,   tf^3,    tf^4,     tf^5;
         0,  1,   2*tf,   3*tf^2,  4*tf^3,   5*tf^4;
         0,  0,   2,      6*tf,    12*tf^2,  20*tf^3];

    for i = 1:3
        b = [q_start(i); v_start(i); a_start(i); q_end(i); v_end(i); a_end(i)];

        a = M \ b; 

        q_t(i,:)   = a(1) + a(2)*t_calc + a(3)*t_calc.^2 + a(4)*t_calc.^3 + a(5)*t_calc.^4 + a(6)*t_calc.^5;
    
        dq_t(i,:)  = (a(2) + 2*a(3)*t_calc + 3*a(4)*t_calc.^2 + 4*a(5)*t_calc.^3 + 5*a(6)*t_calc.^4) .* active_mask;
        ddq_t(i,:) = (2*a(3) + 6*a(4)*t_calc + 12*a(5)*t_calc.^2 + 20*a(6)*t_calc.^3) .* active_mask;
    end
    q1 = q_t(1,:);
    q2 = q_t(2,:);
    q3 = q_t(3,:);
    
    dq1 = dq_t(1,:);
    dq2 = dq_t(2,:);
    dq3 = dq_t(3,:);
    
    ddq1 = ddq_t(1,:);
    ddq2 = ddq_t(2,:);
    ddq3 = ddq_t(3,:);
end