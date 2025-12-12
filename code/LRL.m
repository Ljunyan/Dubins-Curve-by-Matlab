function LRL_total_distance=LRL(x1,y1,w1,x2,y2,w2,r,flag)
    %起始R圆心的坐标
    x3=x1-r*sin(deg2rad(w1));
    y3=y1+r*cos(deg2rad(w1));
    %plot(x3, y3, '.','MarkerSize', 16,"Color",'k');
    %终止R圆心的坐标
    x4=x2-r*sin(deg2rad(w2));
    y4=y2+r*cos(deg2rad(w2));
    %plot(x4, y4, '.','MarkerSize', 16,"Color",'k');
    %起点圆心与终点圆心的距离
    distance1=sqrt((x4-x3)^2+(y4-y3)^2);
    
    if distance1>=4*r
        LRL_total_distance=0;
        disp('LRL不可行');
    else
        %设起点圆心为p1，过渡圆心为p2，终点圆心为p3
        p2p1=2*r;
        p3p1=distance1;
        p3p2=2*r;
        %通过余弦定理求出p3p1p2的角度
        cosp3p1p2=(p2p1^2+p3p1^2-p3p2^2)/(2*p3p1*p2p1);
        thetap3p1p2=acos(cosp3p1p2);
        %求v1角度
        v1=atan2(y4-y3,x4-x3);
        %求LRLp2距离x轴的夹角
        theta1=v1-thetap3p1p2;
        %计算p2的坐标
        p2x=x3+2*r*cos(theta1);
        p2y=y3+2*r*sin(theta1);
        %计算两个切点的坐标
        pt1x=(x3+p2x)/2;
        pt1y=(y3+p2y)/2;
        pt2x=(x4+p2x)/2;
        pt2y=(y4+p2y)/2;
    
    
        % 第一个弧
        v1_1 = [x1 - x3, y1 - y3];
        v1_2 = [pt1x - x3, pt1y - y3];
        % 第二个弧
        v2_1 = [pt1x - p2x, pt1y - p2y];
        v2_2 = [pt2x - p2x, pt2y - p2y];
        % 第三个弧
        v3_1 = [pt2x - x4, pt2y - y4]; 
        v3_2 = [x2 - x4, y2 - y4];
    
        %画出切点坐标
        %plot(pt1x, pt1y, '.','MarkerSize', 30,"Color",'b');
        %hold on;
        %plot(pt2x, pt2y, '.','MarkerSize', 30,"Color",'b');
        %hold on;
        %viscircles([x3 y3],1,'Color','black');
        %viscircles([x4 y4],1,'Color','black');
        %viscircles([p2x p2y],1,'Color','black');
     
        %求弧长
        [arc_length1,rad1]=radr(v1_1,v1_2,r,-1);
        [arc_length2,rad2]=radr(v2_1,v2_2,r,1);
        [arc_length3,rad3]=radr(v3_1,v3_2,r,-1);
    
    
        LRL_total_distance=arc_length1+arc_length2+arc_length3;
        disp(['LRL轨迹长度为：', num2str(double(LRL_total_distance))]);
    
        if flag==1
            plot(x3, y3, '.', 'MarkerSize', 16,"Color",'r');
            plot(x4, y4, '.', 'MarkerSize', 16,"Color",'r');
            %画出切点坐标
            plot(pt1x, pt1y, '.','MarkerSize', 10,"Color",'b');
            plot(pt2x, pt2y, '.','MarkerSize', 10,"Color",'b');
            viscircles([x3 y3],r,'Color','black');
            viscircles([x4 y4],r,'Color','black');
            viscircles([p2x p2y],r,'Color','black');
    
    
            % 画第一个弧
            start_w=atan2(v1_1(2),v1_1(1));
            for i=(start_w):0.1:(start_w+rad1)
                x=x3+r*cos(i);
                y=y3+r*sin(i);
                carmodel(x,y,i+pi/2);
                axis equal;hold on;
                xlim([-3,9]);ylim([-2,8]);hold on;pause(0.01);
            end
            % 画第二个弧
            mid_w=atan2(v2_1(2),v2_1(1));
            for i=(mid_w):-0.1:(mid_w-rad2)
                x=p2x+r*cos(i);
                y=p2y+r*sin(i);
                carmodel(x,y,i-pi/2);
                axis equal;hold on;
                xlim([-1,7]);ylim([-2,8]);hold on;pause(0.01);
            end
            % 画第三个个弧
            end_w=atan2(v3_1(2),v3_1(1));
            for i=(end_w):0.1:(end_w+rad3)
                x=x4+r*cos(i);
                y=y4+r*sin(i);
                carmodel(x,y,i+pi/2);
                axis equal;hold on;
                xlim([-2,6]);ylim([2,8]);hold on;pause(0.01);
            end
        end
    end
end


