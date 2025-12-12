function [arc_length,rad]=radr(v1, v2, r, direction) % direction=1为顺时针
    % 计算夹角（弧度）
    angle_rad = atan2(v2(2), v2(1)) - atan2(v1(2), v1(1));
    
    if angle_rad<0
        flag=1; % 顺时针
    else
        flag=-1; % 逆时针
    end
    if flag == direction
        radian = abs(angle_rad);
    else
        radian = 2*pi-abs(angle_rad);
    end
    rad=radian;
    
    %disp(radian);
    arc_length = r*radian;
end