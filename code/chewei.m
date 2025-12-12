function chewei(x,y,a,d)
    %(x,y)为车辆后轴中心，a为车辆航向，d为加长
    lw=0.8;lf=0.2;lr=0.2;lb=0.5;%Lw为前后轴距，Lf为车辆前悬距离，Lr为车辆后悬距离，Lb为车宽
    % 需要对其加宽加长
    lf=lf+d;lr=lr+d;lb=lb+d;
    % 角度转换成弧度
    a = deg2rad(a);

    % 计算四个点的坐标
    front_left = [x + (lw + lf) * cos(a) - 0.5 * lb * sin(a), y + (lw + lf) * sin(a) + 0.5 * lb * cos(a)];
    front_right = [x + (lw + lf) * cos(a) + 0.5 * lb * sin(a), y + (lw + lf) * sin(a) - 0.5 * lb * cos(a)];
    rear_left = [x - lr * cos(a) - 0.5 * lb * sin(a), y - lr * sin(a) + 0.5 * lb * cos(a)];
    rear_right = [x - lr * cos(a) + 0.5 * lb * sin(a), y - lr * sin(a) - 0.5 * lb * cos(a)];

    % Draw the rectangle
    plot([front_left(1), front_right(1), rear_right(1), rear_left(1), front_left(1)], ...
         [front_left(2), front_right(2), rear_right(2), rear_left(2), front_left(2)], 'g-');
    hold on;

    % Set axis equal for a consistent aspect ratio
    axis equal;
    
    % Add labels or other customizations if needed
    grid on;
end
