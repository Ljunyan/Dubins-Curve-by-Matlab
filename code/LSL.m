function LSL_total_distance=LSL(x1,y1,w1,x2,y2,w2,r,flag)
    if x1<=x2
        flag_LSL=-1;
    else
        flag_LSL=1;
    end
    %起始R圆心的坐标
    x3=x1-r*sin(deg2rad(w1));
    y3=y1+r*cos(deg2rad(w1));
    %终止R圆心的坐标
    x4=x2-r*sin(deg2rad(w2));
    y4=y2+r*cos(deg2rad(w2));

    a=atan((y4-y3)/(x4-x3));
    %确定切点坐标
    x5=x3-flag_LSL*r*sin(a);
    y5=y3+flag_LSL*r*cos(a);
    x6=x4-flag_LSL*r*sin(a);
    y6=y4+flag_LSL*r*cos(a);


    % 第一个R的弧长
    v1_1 = [x1 - x3, y1 - y3];
    v1_2 = [x5 - x3, y5 - y3];
    % 第二个R的弧长
    v2_1 = [x6 - x4, y6 - y4];
    v2_2 = [x2 - x4, y2 - y4];

    [arc_length1,rad1]=radr(v1_1,v1_2,r,-1);

    [arc_length2,rad2]=radr(v2_1,v2_2,r,-1);

    %计算所有直线+弧长
    LSL_total_distance=arc_length1+arc_length2+sqrt((x5-x6)^2+(y5-y6)^2);
    disp(['LSL轨迹长度为：', num2str(double(LSL_total_distance))]);
    if flag==1
    
        plot(x3, y3, '.', 'MarkerSize', 16,"Color",'r');
        plot(x4, y4, '.', 'MarkerSize', 16,"Color",'r'); 
        plot(x5, y5, '.','MarkerSize', 16,"Color",'b');
        plot(x6, y6, '.','MarkerSize', 16,"Color",'b');
        viscircles([x3 y3],r,'Color','black');
        viscircles([x4 y4],r,'Color','black');
        plot([x5,x6], [y5,y6], 'b-', 'LineWidth', 2);hold on;
            
        % 画第一个弧
        start_w=atan2(v1_1(2),v1_1(1));
        for i=(start_w):0.1:(start_w+rad1)
            x=x3+r*cos(i);
            y=y3+r*sin(i);
            carmodel(x,y,i+pi/2);
            axis equal;hold on;
            xlim([-3,9]);ylim([-2,8]);hold on;pause(0.01);
        end
    
        % 画直线
        qiexian_w=atan2(y6-y5,x6-x5);
        for i=x5:0.1*(x6-x5)/abs(x6-x5):x6
            axis equal;xlim([-3,9]);ylim([-2,8]);hold on;pause(0.01);
            Fx=i;Fy=(y6-y5)/(x6-x5)*(i-x5)+y5;
            carmodel(Fx,Fy,qiexian_w);
        end
    
        % 画第二个弧
        end_w=atan2(v2_2(2),v2_2(1));
        for i=(end_w-rad2):0.1:(end_w)
            x=x4+r*cos(i);
            y=y4+r*sin(i);
            carmodel(x,y,i+pi/2);
            axis equal;hold on;
            xlim([-3,9]);ylim([-2,8]);hold on;pause(0.01);
        end
        
    end

end