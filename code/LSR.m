function LSR_total_distance=LSR(x1,y1,w1,x2,y2,w2,r,flag_total)
    syms x y real;
    %起始L圆心的坐标
    x3=x1-r*sin(deg2rad(w1));
    y3=y1+r*cos(deg2rad(w1));
    
    
    %终止R圆心的坐标
    x4=x2+r*sin(deg2rad(w2));
    y4=y2-r*cos(deg2rad(w2));
    if sqrt((x3-x4)^2+(y3-y4)^2)<=2*r
        LSR_total_distance=0;
        disp('LSR不可行');
    else
        % 圆1的参数
        c3_x = (x3+x4)/2;
        c3_y = (y3+y4)/2;
        r1 = sqrt((x3-x4)^2+(y3-y4)^2)/2;
        
        % 圆2的参数
        c4_x = x3;
        c4_y = y3;
        r2 = 2*r;
        
        % 利用两个圆的方程表示
        eq1 = (x - c3_x)^2 + (y - c3_y)^2 == r1^2;
        eq2 = (x - c4_x)^2 + (y - c4_y)^2 == r2^2;
        
        % 解方程，得到焦点坐标
        sol = solve([eq1, eq2], [x, y]);
        
        % 显示焦点坐标
        focal_points = [sol.x, sol.y];
        
        % 绘制焦点
        %plot(circle1_x, circle1_y, 'b', 'LineWidth', 2);
        %plot(circle2_x, circle2_y, 'r', 'LineWidth', 2);
        %scatter(focal_points(:, 1), focal_points(:, 2), 'k', 'filled');
        %axis equal;
        
        % 第一组切点
        % 第一组起始圆切点坐标
        p_it1_x1=(focal_points(1,1)+x3)/2;
        p_it1_y1=(focal_points(1,2)+y3)/2;
        %plot(p_it1_x1, p_it1_y1, '.', 'MarkerSize', 32,"Color",'b');
        p_it_2_p1_1=[(x3-p_it1_x1),(y3-p_it1_y1)];
        % 第一组终止圆切点坐标
        p_it2_x1=x4+p_it_2_p1_1(1,1);
        p_it2_y1=y4+p_it_2_p1_1(1,2);
        %plot(p_it2_x1, p_it2_y1, '.', 'MarkerSize', 32,"Color",'b');
        
        % 第二组切点
        % 第二组起始圆切点坐标
        p_it1_x2=(focal_points(2,1)+x3)/2;
        p_it1_y2=(focal_points(2,2)+y3)/2;
        %plot(p_it1_x2, p_it1_y2, '.', 'MarkerSize', 32,"Color",'#111');
        p_it_2_p1_2=[(x3-p_it1_x2),(y3-p_it1_y2)];
        % 第二组终止圆切点坐标
        p_it2_x2=x4+p_it_2_p1_2(1,1);
        p_it2_y2=y4+p_it_2_p1_2(1,2);
        %plot(p_it2_x2, p_it2_y2, '.', 'MarkerSize', 32,"Color",'#111');
        
        
        
        % 返回rad
        [arc_length,rad]=radr([x1-x3,y1-y3], [p_it1_x2-x3,p_it1_y2-y1], r, -1);
        start_vector=[(cos(deg2rad(w1))),(sin(deg2rad(w1)))];
        % 旋转矩阵
        R = [cos(rad), -sin(rad); sin(rad), cos(rad)];
        rotated_vector = R*(start_vector');
        
        % 切线向量
        qiexian_vector=[(p_it2_x2-p_it1_x2),(p_it2_y2-p_it1_y2)];
        
        % 计算向量的点积和范数
        dot_product = dot(rotated_vector, qiexian_vector);
        norm_v = norm(rotated_vector);
        norm_w = norm(qiexian_vector);
        
        % 计算夹角的余弦值
        cos_theta = dot_product / (norm_v * norm_w);
        
        % 判断余弦值的正负
        if cos_theta > 0
            flag=1;
            %disp('可行');
        else
            flag=0;
            %disp('不可行');
        end
        
        if flag
            start_qiedian_x=p_it1_x2;
            start_qiedian_y=p_it1_y2;
            end_qiedian_x=p_it2_x2;
            end_qiedian_y=p_it2_y2;
        else
            start_qiedian_x=p_it1_x1;
            start_qiedian_y=p_it1_y1;
            end_qiedian_x=p_it2_x1;
            end_qiedian_y=p_it2_y1;
        end
        
        % 第一个弧
        v1_1 = [x1 - x3, y1 - y3];
        v1_2 = [start_qiedian_x - x3, start_qiedian_y - y3];
    
        % 第二个弧
        v2_1 = [end_qiedian_x - x4, end_qiedian_y - y4];
        v2_2 = [x2 - x4, y2 - y4];
    
        [arc_length1,rad1]=radr(v1_1, v1_2, r, -1);
        [arc_length2,rad2]=radr(v2_1, v2_2, r, 1);
        LSR_total_distance=arc_length1+arc_length2+sqrt((start_qiedian_x-end_qiedian_x)^2+(start_qiedian_y-end_qiedian_y)^2);
        disp(['LSR轨迹长度为：', num2str(double(LSR_total_distance))]);
        if flag_total==1
        
            plot(start_qiedian_x, start_qiedian_y, '.', 'MarkerSize', 32,"Color",'b');hold on;
            plot(end_qiedian_x, end_qiedian_y, '.', 'MarkerSize', 32,"Color",'b');hold on;
            plot([start_qiedian_x,end_qiedian_x], [start_qiedian_y,end_qiedian_y], 'b-', 'LineWidth', 2);hold on;
            
            % 画起始点.....
            plot(x1, y1, '.', 'MarkerSize', 32,"Color",'g');
            plot(x2, y2, '.', 'MarkerSize', 32,"Color",'g');
            plot(x3, y3, '.', 'MarkerSize', 16,"Color",'r');
            plot(x4, y4, '.', 'MarkerSize', 16,"Color",'r');
            hold on;
            viscircles([x3 y3],r,'Color','black');
            viscircles([x4 y4],r,'Color','black');
            axis equal;
            
            % 计算车辆在弧线上的轨迹并绘制
            start_w=atan2(v1_1(2),v1_1(1));
            for i=(start_w):0.1:(start_w+rad1)
                x=x3+r*cos(i);
                y=y3+r*sin(i);
                carmodel(x,y,i+pi/2);
                axis equal;hold on;
                xlim([-3,9]);ylim([-2,8]);hold on;pause(0.01);
            end
        
            % 画直线
            % 切线夹角
            qiexian_w=atan2((end_qiedian_y-start_qiedian_y),(end_qiedian_x-start_qiedian_x));
            for i=start_qiedian_x:0.1*(end_qiedian_x-start_qiedian_x)/abs(end_qiedian_x-start_qiedian_x):end_qiedian_x
                axis equal;xlim([-3,9]);ylim([-2,8]);hold on;pause(0.01);
                Fx=i;
                Fy=(end_qiedian_y-start_qiedian_y)/(end_qiedian_x-start_qiedian_x)*(i-start_qiedian_x)+start_qiedian_y;
                carmodel(Fx,Fy,qiexian_w);
            end
        
            % 计算车辆在弧线上的轨迹并绘制
            end_w=atan2(v2_1(2),v2_1(1));
            for i=(end_w):-0.1:(end_w-rad2)
                x=x4+r*cos(i);
                y=y4+r*sin(i);
                carmodel(x,y,i-pi/2);
                axis equal;hold on;
                xlim([-3,9]);ylim([-2,8]);hold on;pause(0.01);
            end
        end
    end
end